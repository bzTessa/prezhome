import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'services/cook_alarm.dart';
import 'services/cook_session.dart';
import 'services/hands_free.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'utils/cook_step_hints.dart';
import 'utils/cook_voice.dart';
import 'utils/recipe_steps.dart';
import 'utils/sentence_case.dart';
import 'widgets/cat_glow.dart';
import 'widgets/cook_look.dart';
import 'l10n/l10n.dart';

/// Un paso del modo cocina. [note] dice para qué receta es o si va mientras
/// otra cosa se hace (en tandas); [timers] son los minutos de cada
/// temporizador que ofrece.
class CookStep {
  const CookStep(this.text, {this.note, this.timers = const []});

  /// Paso de una receta suelta: los temporizadores salen del propio texto.
  CookStep.fromText(String text) : this(text, timers: stepTimers(text));

  final String text;
  final String? note;
  final List<int> timers;
}

/// Modo cocina: un paso por pantalla con letra grande, para seguir la receta
/// (o una tanda de varias) con las manos ocupadas. Si hay ingredientes, una
/// primera pantalla los deja a mano; luego cada paso lleva un icono de lo que
/// se hace, sus ingredientes con la cantidad y lo importante del texto
/// resaltado. Se pasa de paso deslizando, con los botones grandes o, en manos
/// libres, con la voz. Puede haber varios temporizadores a la vez (el horno y
/// la olla), siempre visibles arriba.
class CookModeScreen extends StatefulWidget {
  const CookModeScreen({
    super.key,
    required this.title,
    required this.steps,
    required this.ingredients,
    this.initialStep = 0,
    this.canLog = true,
    this.photoFor,
  });

  final String title;
  final List<CookStep> steps;

  /// Ingredientes ya formateados ("200 g arroz").
  final List<String> ingredients;
  final int initialStep;

  /// Al terminar se ofrece apuntarlo y descontar de casa. En una tanda no: el
  /// plan ya lo lleva.
  final bool canLog;

  /// Foto de un ingrediente por su nombre; sin ella, su dibujo.
  final Future<String?> Function(String name)? photoFor;

  @override
  State<CookModeScreen> createState() => _CookModeScreenState();
}

class _CookModeScreenState extends State<CookModeScreen>
    with WidgetsBindingObserver {
  /// Páginas antes del primer paso: la de tener los ingredientes a mano.
  late final int _prep = widget.ingredients.isEmpty ? 0 : 1;
  late final PageController _pages = PageController(initialPage: _page);
  late int _page = widget.initialStep > 0
      ? (widget.initialStep + _prep).clamp(0, _total + _prep - 1)
      : 0;

  /// Ingredientes que ya se tienen a mano (pantalla de antes de empezar).
  final Set<int> _ready = {};

  /// Ingredientes ya echados en cada paso ("paso:ingrediente"). Aparte de
  /// [_ready]: tener la sal en la encimera no es haberla echado.
  final Set<String> _used = {};

  final List<CookTimer> _timers = [];

  /// Los que ya sonaron: el botón principal pasa a «Siguiente».
  final Set<String> _rung = {};

  /// Minutos elegidos con − y + antes de empezar, por "paso:cuál".
  final Map<String, int> _chosen = {};

  Timer? _ticker;

  late final HandsFree _voice = HandsFree(onCommand: _onVoice);
  bool _voiceOn = false;

  int get _total => widget.steps.length;

  /// Para el «¡A comer!» del final: cuánto se ha tardado.
  DateTime _startedAt = DateTime.now();

  /// Estilo cálido: se ha tocado «Terminar» y se ve la pantalla final.
  bool _finished = false;

  late final String _sessionKey = CookSession.keyOf(widget.title, [
    for (final s in widget.steps) s.text,
  ]);

  /// Guarda por dónde se va, para seguir si se sale o se cierra la app.
  void _save() {
    if (_finished) return;
    CookSession(
      page: _page,
      ready: _ready,
      used: _used,
      timers: _timers,
      startedAt: _startedAt,
    ).save(_sessionKey);
  }

  Future<void> _restore() async {
    if (widget.initialStep > 0) return;
    final s = await CookSession.load(_sessionKey);
    if (s == null || !mounted || _page != 0 || _finished) return;
    setState(() {
      _ready.addAll(s.ready.where((i) => i < widget.ingredients.length));
      _used.addAll(s.used);
      // Los que acabaron con la app cerrada ya avisaron.
      _timers.addAll(
        s.timers.where((t) => t.left > Duration.zero && t.step < _total),
      );
      _startedAt = s.startedAt;
    });
    if (_timers.isNotEmpty) _startTicker();
    final page = s.page.clamp(0, _total + _prep - 1);
    if (page > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _pages.hasClients) _pages.jumpToPage(page);
      });
    }
  }

  void _finish() {
    HapticFeedback.heavyImpact();
    _endSession();
    if (_voiceOn) _voice.stop();
    setState(() {
      _finished = true;
      _voiceOn = false;
    });
  }

  /// Se ha terminado: nada que seguir ni que sonar.
  void _endSession() {
    for (final t in _timers) {
      CookAlarm.cancel(t.id);
    }
    _timers.clear();
    CookSession.clear(_sessionKey);
  }

  /// Paso que se ve; -1 en la página de ingredientes.
  int get _step => _page - _prep;
  bool get _isLast => _page >= _total + _prep - 1;

  /// Ingredientes que nombra cada paso, calculados una vez.
  late final List<List<int>> _stepIngredients = [
    for (final s in widget.steps) ingredientsInStep(s.text, widget.ingredients),
  ];

  /// Paso en el que se echa por primera vez cada ingrediente: ahí va la
  /// cantidad. Repetirla después haría echarla dos veces.
  late final Map<int, int> _firstUse = {
    for (var s = _total - 1; s >= 0; s--)
      for (final i in _stepIngredients[s]) i: s,
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _restore();
    _loadPhotos();
    // Que la pantalla no se apague mientras se cocina.
    WakelockPlus.enable().catchError((_) {});
  }

  bool _askedExact = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_askedExact) return;
    // Vuelve de dar el permiso: los que están en marcha, a la hora justa.
    _askedExact = false;
    for (final t in _timers) {
      _schedule(t);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    if (_voiceOn) _voice.stop();
    WakelockPlus.disable().catchError((_) {});
    _pages.dispose();
    super.dispose();
  }

  void _go(int page) {
    if (page < 0 || page >= _total + _prep) return;
    // Un salto largo (desde la lista de pasos) va directo, sin pasar por
    // los de en medio.
    if ((page - _page).abs() > 1) return _pages.jumpToPage(page);
    _pages.animateToPage(
      page,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void _onPageChanged(int p) {
    setState(() => _page = p);
    _save();
    HapticFeedback.selectionClick();
    if (_voiceOn) _voice.say(_spoken(p));
  }

  /// Lo que se lee en voz alta de la página [page].
  String _spoken(int page) {
    final i = page - _prep;
    if (i < 0) return widget.ingredients.join('. ');
    final s = widget.steps[i];
    return [
      context.l.voiceStep(i + 1),
      if (s.note != null) '${s.note}.',
      s.text,
    ].join(' ');
  }

  // --- Temporizadores ---------------------------------------------------------

  static String _slotKey(int step, int slot) => '$step:$slot';

  CookTimer? _timerAt(int step, int slot) =>
      _timers.where((t) => t.step == step && t.slot == slot).firstOrNull;

  /// De qué es: "Lentejas · Paso 3", o la receta de la tanda.
  String _timerName(int step) =>
      widget.steps[step].note ??
      '${widget.title} · ${context.l.cmStep(step + 1)}';

  Future<void> _schedule(CookTimer t) async {
    await CookAlarm.schedule(
      id: t.id,
      title: context.l.cmTimeUp,
      body: _timerName(t.step),
      end: t.end,
    );
    // Parado mientras se programaba (o salía el permiso): que no suene.
    if (!_timers.contains(t)) await CookAlarm.cancel(t.id);
  }

  void _startTicker() =>
      _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());

  Future<void> _startTimer(int step, int slot, int minutes) async {
    HapticFeedback.mediumImpact();
    final total = Duration(minutes: minutes);
    final timer = CookTimer(
      step: step,
      slot: slot,
      id: CookAlarm.newId(),
      end: DateTime.now().add(total),
      total: total,
    );
    setState(() => _timers.add(timer));
    _startTicker();
    _save();
    await _schedule(timer);
    if (!mounted || _lateHintShown || await CookAlarm.exact()) return;
    if (!mounted) return;
    _lateHintShown = true;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l.cmLateAlarm),
        persist: false,
        action: SnackBarAction(
          label: context.l.cmAllow,
          onPressed: () {
            _askedExact = true;
            CookAlarm.askExact();
          },
        ),
      ),
    );
  }

  /// El aviso de que puede sonar tarde, una vez por uso de la app.
  static bool _lateHintShown = false;

  void _addMinute(CookTimer t) {
    HapticFeedback.selectionClick();
    setState(() {
      t.end = t.end.add(const Duration(minutes: 1));
      t.total += const Duration(minutes: 1);
    });
    _save();
    _schedule(t);
  }

  void _stopTimer(CookTimer t) {
    _drop(t);
    CookAlarm.cancel(t.id);
  }

  void _drop(CookTimer t) {
    setState(() => _timers.remove(t));
    if (_timers.isEmpty) {
      _ticker?.cancel();
      _ticker = null;
    }
    _save();
  }

  void _tick() {
    if (!mounted) return;
    final done = _timers.where((t) => t.left == Duration.zero).toList();
    setState(() {});
    for (final t in done) {
      _drop(t);
      _timerDone(t);
    }
  }

  void _timerDone(CookTimer t) {
    final step = t.step;
    setState(() => _rung.add(_slotKey(step, t.slot)));
    final what = _timerName(step);
    HapticFeedback.heavyImpact();
    CookAlarm.ring(id: t.id, title: context.l.cmTimeUp, body: what);
    if (_voiceOn) _voice.say(context.l.voiceTime(what));
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        // Con la letra y el color del modo cocina, no los del resto de la app.
        backgroundColor: CookColors.sheet,
        title: Text(
          context.l.cmTimeUp,
          style: cookText(26, weight: FontWeight.w800),
        ),
        content: Text(
          '$what\n\n${widget.steps[step].text}',
          style: cookText(17, weight: FontWeight.w500, height: 1.3),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _startTimer(step, t.slot, 1);
            },
            child: Text('+${context.l.minutesShort(1)}'),
          ),
          if (step != _step)
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                _go(step + _prep);
              },
              child: Text(context.l.cmSeeStep),
            ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(context.l.ok),
          ),
        ],
      ),
    ).whenComplete(() => CookAlarm.cancel(t.id));
  }

  String _fmt(Duration d) {
    // Redondeo hacia arriba: al empezar se ve 30:00, no 29:59.
    final secs = (d.inMilliseconds / 1000).ceil();
    final m = (secs ~/ 60 % 60).toString().padLeft(2, '0');
    final s = (secs % 60).toString().padLeft(2, '0');
    return secs >= 3600 ? '${secs ~/ 3600}:$m:$s' : '$m:$s';
  }

  // --- Manos libres -----------------------------------------------------------

  Future<void> _toggleVoice() async {
    HapticFeedback.lightImpact();
    if (_voiceOn) {
      await _voice.stop();
      setState(() => _voiceOn = false);
      return;
    }
    final ok = await _voice.start();
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l.cmMicPermission), persist: false),
      );
      return;
    }
    setState(() => _voiceOn = true);
    _voice.say(_spoken(_page));
  }

  void _onVoice(CookCommand command, String heard) {
    if (!mounted) return;
    switch (command) {
      case CookCommand.next:
        _isLast ? _voice.say(context.l.voiceLastStep) : _go(_page + 1);
      case CookCommand.previous:
        _page == 0 ? _voice.say(_spoken(0)) : _go(_page - 1);
      case CookCommand.repeat:
        _voice.say(_spoken(_page));
      case CookCommand.startTimer:
        // "Pon 10 minutos" manda; si no se dice cuánto, el del paso que aún
        // no esté en marcha.
        final step = _step < 0 ? 0 : _step;
        final said = stepTimerMinutes(heard);
        final times = widget.steps[step].timers;
        final slot = said == null
            ? [
                for (var k = 0; k < times.length; k++)
                  if (_timerAt(step, k) == null) k,
              ].firstOrNull
            : -1 - DateTime.now().millisecondsSinceEpoch;
        if (slot == null || (said == null && _step < 0)) {
          _voice.say(context.l.voiceNoTime);
        } else {
          final minutes = said ?? _chosen[_slotKey(step, slot)] ?? times[slot];
          _startTimer(step, slot, minutes);
          _voice.say(context.l.voiceTimer(minutes));
        }
      case CookCommand.stopTimer:
        final timer =
            _timers.where((t) => t.step == _step).firstOrNull ??
            _timers.firstOrNull;
        if (timer != null) _stopTimer(timer);
        _voice.say(
          timer == null ? context.l.voiceNoTimers : context.l.voiceStopped,
        );
      case CookCommand.howMuch:
        // "¿Cuánta sal?" dice la cantidad; "¿cuánto queda?", el tiempo. Si no
        // es ni lo uno ni lo otro, era una conversación: callada.
        final lines = [
          for (final i in ingredientsInStep(heard, widget.ingredients))
            widget.ingredients[i],
        ];
        if (lines.isNotEmpty) {
          _voice.say(lines.join('. '));
        } else if (_timers.isNotEmpty) {
          final next = _timers.reduce((a, b) => a.end.isBefore(b.end) ? a : b);
          _voice.say(context.l.voiceLeft((next.left.inSeconds / 60).ceil()));
        }
      case CookCommand.ingredients:
        _voice.say(
          widget.ingredients.isEmpty
              ? context.l.voiceNoIngredients
              : widget.ingredients.join('. '),
        );
    }
  }

  // --- Interfaz ---------------------------------------------------------------

  Future<void> _showIngredients() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: CookColors.sheet,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.7,
            ),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.l.ingredients,
                        style: cookText(26, weight: FontWeight.w800),
                      ),
                    ),
                    Text(
                      context.l.cmIngredientsReady(
                        _ready.length,
                        widget.ingredients.length,
                      ),
                      style: cookText(15, color: CookColors.done),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < widget.ingredients.length; i++)
                  CheckboxListTile(
                    value: _ready.contains(i),
                    onChanged: (v) {
                      setSheet(() {});
                      setState(() {
                        v == true ? _ready.add(i) : _ready.remove(i);
                      });
                      _save();
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    activeColor: CookColors.done,
                    title: Text(
                      widget.ingredients[i],
                      style:
                          cookText(
                            18,
                            weight: FontWeight.w500,
                            color: _ready.contains(i)
                                ? CookColors.soft
                                : CookColors.ink,
                          ).copyWith(
                            decoration: _ready.contains(i)
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _toggleIngredient(int i) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!_ready.remove(i)) _ready.add(i);
    });
    _save();
  }

  String _drawing(int i) {
    final text = widget.steps[i].text;
    final action = stepAction(text);
    // El último paso sin acción clara: el plato listo.
    return i == _total - 1 && action == StepAction.other
        ? 'assets/images/coc_acabado.png'
        : stepActionImage(action, text);
  }

  bool _waiting(int step) => _timers.any((t) => t.step == step);

  Color _sceneColor() {
    if (_step < 0) return CookColors.prep;
    if (_waiting(_step)) return CookColors.wait;
    return CookColors.scene(stepAction(widget.steps[_step].text));
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _doneView();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.dark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: CookColors.sheet,
        body: AnimatedContainer(
          duration: _motion(240),
          color: _sceneColor(),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                _topBar(),
                if (_voiceOn)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                    child: Text(
                      context.l.cmVoiceHint,
                      textAlign: TextAlign.center,
                      style: cookText(15, weight: FontWeight.w500),
                    ),
                  ),
                _otherTimers(),
                Expanded(
                  child: PageView.builder(
                    controller: _pages,
                    physics: const CookStepPhysics(),
                    itemCount: _total + _prep,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (_, p) =>
                        p < _prep ? _prepPage() : _stepPage(p - _prep),
                  ),
                ),
                _bottomBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Duration _motion(int ms) => AppMotion.reduceMotionOf(context)
      ? Duration.zero
      : Duration(milliseconds: ms);

  /// Salir, por dónde se va (tocarlo abre todos los pasos), ingredientes y
  /// manos libres.
  Widget _topBar() {
    final label = _step < 0
        ? context.l.cmBeforeStart
        : context.l.cmStepOf(_step + 1, _total);
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close_rounded, size: 28),
            color: CookColors.ink,
            tooltip: context.l.cmExit,
            onPressed: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: Semantics(
              button: true,
              label: '$label. ${context.l.cmAllSteps}',
              excludeSemantics: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _showAllSteps,
                child: SizedBox(
                  height: 48,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textScaler: MediaQuery.textScalerOf(
                          context,
                        ).clamp(maxScaleFactor: 1.5),
                        style: cookText(14, height: 1.2),
                      ),
                      const SizedBox(height: 4),
                      _bar((_step + 1).clamp(0, _total) / _total, 14),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          if (widget.ingredients.isNotEmpty)
            IconButton(
              onPressed: _showIngredients,
              tooltip: context.l.ingredients,
              color: CookColors.ink,
              icon: const Icon(Icons.checklist_rounded, size: 26),
            ),
          IconButton(
            onPressed: _toggleVoice,
            tooltip: _voiceOn
                ? context.l.cmHandsFreeOff
                : context.l.cmHandsFree,
            icon: Icon(
              _voiceOn ? Icons.mic_rounded : Icons.mic_none_rounded,
              size: 26,
            ),
            style: IconButton.styleFrom(
              backgroundColor: _voiceOn ? CookColors.ink : null,
              foregroundColor: _voiceOn ? CookColors.sheet : CookColors.ink,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(double value, double height, {Color? track}) => ClipRRect(
    borderRadius: AppRadius.pillRadius,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: _motion(320),
      curve: Curves.easeOutCubic,
      builder: (_, v, _) => LinearProgressIndicator(
        value: v,
        minHeight: height,
        color: CookColors.mustard,
        backgroundColor: track ?? CookColors.sheet.withValues(alpha: 0.75),
      ),
    ),
  );

  /// Todos los pasos en una hoja: los hechos con su marca, el actual
  /// resaltado y un reloj en los que tienen temporizador en marcha.
  Future<void> _showAllSteps() async {
    HapticFeedback.selectionClick();
    final page = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: CookColors.sheet,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.8,
          ),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              Text(
                context.l.cmAllSteps,
                style: cookText(26, weight: FontWeight.w800),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_prep > 0) _overviewRow(ctx, 0, context.l.cmPrepTitle),
              for (var i = 0; i < _total; i++)
                _overviewRow(ctx, i + _prep, widget.steps[i].text),
            ],
          ),
        ),
      ),
    );
    if (page != null) _go(page);
  }

  Widget _overviewRow(BuildContext ctx, int page, String text) {
    final current = page == _page;
    final done = page < _page;
    final step = page - _prep;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Material(
        color: current ? CookColors.wait : Colors.transparent,
        borderRadius: AppRadius.mdRadius,
        child: InkWell(
          borderRadius: AppRadius.mdRadius,
          onTap: () => Navigator.of(ctx).pop(page),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: done
                          ? CookColors.doneBg
                          : current
                          ? CookColors.action
                          : CookColors.line,
                    ),
                    child: done
                        ? Icon(
                            Icons.check_rounded,
                            size: 20,
                            color: CookColors.done,
                          )
                        : step < 0
                        ? Icon(
                            Icons.checklist_rounded,
                            size: 20,
                            color: current ? CookColors.sheet : CookColors.ink,
                          )
                        : Text(
                            '${step + 1}',
                            style: cookText(
                              16,
                              weight: FontWeight.w800,
                              color: current
                                  ? CookColors.sheet
                                  : CookColors.ink,
                            ),
                          ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: cookText(
                        17,
                        height: 1.2,
                        weight: current ? FontWeight.w800 : FontWeight.w500,
                        color: done ? CookColors.soft : CookColors.ink,
                      ),
                    ),
                  ),
                  if (step >= 0 && _timers.any((t) => t.step == step))
                    Padding(
                      padding: const EdgeInsets.only(left: AppSpacing.sm),
                      child: Icon(
                        Icons.timer_rounded,
                        color: CookColors.mustard,
                      ),
                    )
                  else if (step >= 0)
                    Image.asset(
                      _drawing(step),
                      width: 40,
                      height: 40,
                      cacheWidth: 120,
                      excludeFromSemantics: true,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Los temporizadores en marcha de OTROS pasos (el del paso que se ve ya
  /// está en grande), el que acaba antes arriba; tocar uno lleva a su paso.
  Widget _otherTimers() {
    final others = _timers.where((t) => t.step != _step).toList()
      ..sort((a, b) => a.end.compareTo(b.end));
    return Column(
      children: [
        for (final t in others)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Material(
              color: CookColors.sheet,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => _go(t.step + _prep),
                child: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/coc_temporizador.png',
                        width: 34,
                        height: 34,
                        cacheWidth: 102,
                        excludeFromSemantics: true,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        _fmt(t.left),
                        style: cookText(22, weight: FontWeight.w800),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          widget.steps[t.step].note ??
                              context.l.cmStep(t.step + 1),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: cookText(
                            16,
                            weight: FontWeight.w500,
                            color: CookColors.soft,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => _stopTimer(t),
                        style: TextButton.styleFrom(
                          foregroundColor: CookColors.ink,
                          textStyle: cookText(16),
                        ),
                        child: Text(context.l.cmStop),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// El dibujo sobre el color del paso, apoyado en la hoja con lo que
  /// hay que hacer. Con textos largos o letra grande, la hoja sube y se
  /// desplaza.
  Widget _scenePage({
    required Widget drawing,
    required List<Widget> children,
    double scene = 196,
  }) {
    return LayoutBuilder(
      builder: (context, box) {
        final h = box.maxHeight < 520 ? scene * 0.6 : scene;
        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Stack(
              children: [
                Positioned.fill(
                  top: h - 14,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: CookColors.sheet,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, h + 14, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: h,
                  child: ExcludeSemantics(child: Center(child: drawing)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _asset(String path) => Image.asset(
    path,
    fit: BoxFit.contain,
    height: double.infinity,
    gaplessPlayback: true,
  );

  /// El gato removiendo la olla mientras corre el tiempo; quieto si se pide
  /// menos movimiento.
  Widget _cookingCat() => CatGlow(
    child: _asset(
      AppMotion.reduceMotionOf(context)
          ? 'assets/images/coc_gato_olla_fija.webp'
          : 'assets/images/coc_gato_olla.webp',
    ),
  );

  /// Antes del primer paso: los ingredientes para tenerlos a mano.
  Widget _prepPage() {
    return _scenePage(
      drawing: _asset('assets/images/coc_empezar.png'),
      children: [
        Text(
          context.l.cmPrepTitle,
          style: cookText(28, weight: FontWeight.w800, height: 1.12),
        ),
        const SizedBox(height: 6),
        Text(
          context.l.cmIngredientsReady(
            _ready.length,
            widget.ingredients.length,
          ),
          style: cookText(17, color: CookColors.soft),
        ),
        const SizedBox(height: 16),
        _tiles([
          for (var i = 0; i < widget.ingredients.length; i++)
            _tile(
              i,
              done: _ready.contains(i),
              onTap: () => _toggleIngredient(i),
            ),
        ]),
      ],
    );
  }

  /// Dos por fila; con más de cuatro, tres (dos si la letra es grande).
  Widget _tiles(List<Widget> tiles) {
    final big = MediaQuery.textScalerOf(context).scale(10) > 12.5;
    final n = tiles.length > 4 && !big ? 3 : 2;
    return Column(
      children: [
        for (var r = 0; r < tiles.length; r += n)
          Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var c = 0; c < n; c++) ...[
                    if (c > 0) const SizedBox(width: 10),
                    Expanded(
                      child: r + c < tiles.length
                          ? tiles[r + c]
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _tile(
    int i, {
    required bool done,
    required VoidCallback onTap,
    bool amount = true,
  }) {
    final line = widget.ingredients[i];
    final name = ingredientName(line);
    // "2 cucharadas de aceite": la cantidad es "2 cucharadas".
    final qty = line
        .substring(0, line.length - name.length)
        .trim()
        .replaceFirst(RegExp(r'\s+(de|del|of)$', caseSensitive: false), '');
    return CookIngredientTile(
      name: name.isEmpty ? line : name.sentenceCase,
      amount: amount ? qty : '',
      photo: _photos[_photoName(i)],
      done: done,
      onTap: onTap,
    );
  }

  String _photoName(int i) => ingredientName(
    widget.ingredients[i],
  ).replaceAll(RegExp(r'\s*\(.*?\)'), '').trim();

  /// Foto de cada ingrediente, según van llegando.
  final Map<String, String> _photos = {};

  Future<void> _loadPhotos() async {
    final find = widget.photoFor;
    if (find == null) return;
    final names = {
      for (var i = 0; i < widget.ingredients.length; i++) _photoName(i),
    };
    for (final name in names) {
      try {
        final url = await find(name);
        if (!mounted) return;
        if (url != null) setState(() => _photos[name] = url);
      } catch (_) {
        // Sin red se queda el dibujo.
      }
    }
  }

  Widget _stepPage(int i) {
    final step = widget.steps[i];
    final needs = _stepIngredients[i];
    final waiting = _waiting(i);
    final long = step.text.length;
    return _scenePage(
      // Si el paso lleva poco debajo, el dibujo aprovecha el sitio.
      scene: long > 150 && !waiting
          ? 150
          : needs.isEmpty && !waiting && long < 80
          ? 290
          : 196,
      drawing: waiting ? _cookingCat() : _asset(_drawing(i)),
      children: [
        if (step.note != null) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in step.note!.split(' · '))
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: CookColors.line,
                    borderRadius: AppRadius.pillRadius,
                  ),
                  child: Text(tag, style: cookText(15)),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
        _stepText(
          step.text,
          // Mientras se espera manda el reloj.
          size: waiting || long > 150
              ? 22
              : long > 80
              ? 26
              : 30,
        ),
        for (final slot in _slots(i)) ...[
          const SizedBox(height: 18),
          _timerCard(i, slot),
        ],
        if (needs.isNotEmpty) ...[
          const SizedBox(height: 20),
          _tiles([
            for (final n in needs)
              _tile(
                n,
                amount: _firstUse[n] == i,
                done: _used.contains('$i:$n'),
                onTap: () {
                  setState(() {
                    if (!_used.remove('$i:$n')) _used.add('$i:$n');
                  });
                  _save();
                },
              ),
          ]),
        ],
        // Mientras algo se hace solo, lo que se puede ir adelantando.
        if (waiting && i < _total - 1) ...[
          const SizedBox(height: 18),
          _nextPreview(i + 1),
        ],
      ],
    );
  }

  /// Al terminar: el gato con el plato, cuánto ha llevado y apuntarlo.
  Widget _doneView() {
    final minutes = DateTime.now()
        .difference(_startedAt)
        .inMinutes
        .clamp(1, 999);
    return Scaffold(
      backgroundColor: CookColors.prep,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                icon: const Icon(Icons.close_rounded, size: 28),
                color: CookColors.ink,
                tooltip: context.l.cmExit,
                onPressed: () => Navigator.of(context).pop(false),
              ),
            ),
            Expanded(
              child: _scenePage(
                scene: 300,
                drawing: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: _motion(520),
                  curve: Curves.easeOutBack,
                  builder: (_, v, child) => Transform.scale(
                    scale: 0.7 + 0.3 * v,
                    alignment: Alignment.bottomCenter,
                    child: child,
                  ),
                  child: CatGlow(child: _asset('assets/images/coc_fin.png')),
                ),
                children: [
                  Text(
                    context.l.cmDoneTitle,
                    textAlign: TextAlign.center,
                    style: cookText(44, weight: FontWeight.w800, height: 1.1),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: cookText(20, height: 1.2),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l.cmDoneSub(_total, minutes),
                    textAlign: TextAlign.center,
                    style: cookText(
                      17,
                      weight: FontWeight.w500,
                      color: CookColors.soft,
                    ),
                  ),
                ],
              ),
            ),
            _footer([
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CookButton(
                      main: true,
                      label: widget.canLog
                          ? context.l.cmDoneSave
                          : context.l.ready,
                      onPressed: () => Navigator.of(context).pop(true),
                    ),
                    if (widget.canLog) ...[
                      const SizedBox(height: 10),
                      CookButton(
                        label: context.l.cmDoneLater,
                        onPressed: () => Navigator.of(context).pop(false),
                      ),
                    ],
                  ],
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  /// El texto del paso, con las cantidades, tiempos y temperaturas marcados.
  Widget _stepText(String raw, {required double size}) {
    // Número y unidad juntos: "200 °C" o "50 min" no se parten.
    final text = raw.replaceAllMapped(
      RegExp(r'(\d) (?=[°ºa-zA-Z%])'),
      (m) => '${m[1]}\u00A0',
    );
    final spans = <InlineSpan>[];
    var at = 0;
    for (final m in stepMarks(text, const [])) {
      if (m.start > at) spans.add(TextSpan(text: text.substring(at, m.start)));
      spans.add(
        TextSpan(
          text: text.substring(m.start, m.end),
          style: TextStyle(
            backgroundColor: CookColors.mustard.withValues(
              alpha: AppColors.dark ? 0.28 : 0.4,
            ),
          ),
        ),
      );
      at = m.end;
    }
    if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
    return Text.rich(
      TextSpan(children: spans),
      style: cookText(size, weight: FontWeight.w800, height: 1.2),
    );
  }

  /// Los temporizadores del paso: los que dice el texto y los pedidos por voz.
  List<int> _slots(int step) => [
    for (var k = 0; k < widget.steps[step].timers.length; k++) k,
    for (final t in _timers)
      if (t.step == step && t.slot < 0) t.slot,
  ];

  int _minutes(int step, int slot) =>
      _chosen[_slotKey(step, slot)] ?? widget.steps[step].timers[slot];

  /// El primero del paso sin empezar: el que pone el botón principal.
  int? _nextSlot(int step) => [
    for (var k = 0; k < widget.steps[step].timers.length; k++)
      if (_timerAt(step, k) == null && !_rung.contains(_slotKey(step, k))) k,
  ].firstOrNull;

  /// Parado, los minutos con − y +; en marcha, la cuenta atrás en grande.
  Widget _timerCard(int i, int slot) {
    final timer = _timerAt(i, slot);
    if (timer == null) {
      final minutes = _minutes(i, slot);
      final jump = minutes >= 60 ? 5 : 1;
      void choose(int delta) {
        HapticFeedback.selectionClick();
        setState(
          () =>
              _chosen[_slotKey(i, slot)] = (minutes + delta).clamp(1, 24 * 60),
        );
      }

      return Row(
        children: [
          CookButton(
            icon: Icons.remove_rounded,
            tooltip: context.l.cmLess,
            height: 54,
            onPressed: minutes > jump ? () => choose(-jump) : null,
          ),
          Expanded(
            child: Text(
              context.l.minutesShort(minutes),
              textAlign: TextAlign.center,
              style: cookText(32, weight: FontWeight.w800),
            ),
          ),
          CookButton(
            icon: Icons.add_rounded,
            tooltip: context.l.cmMore,
            height: 54,
            onPressed: () => choose(jump),
          ),
          // Con uno solo ya está el botón principal de abajo.
          if (_slots(i).length > 1) ...[
            const SizedBox(width: 10),
            CookButton(
              icon: Icons.play_arrow_rounded,
              tooltip: context.l.start,
              height: 54,
              onPressed: () => _startTimer(i, slot, minutes),
            ),
          ],
        ],
      );
    }
    final alone = _timers.where((t) => t.step == i).length == 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  _fmt(timer.left),
                  style: cookText(
                    alone ? 92 : 56,
                    weight: FontWeight.w800,
                    height: 1.05,
                  ).copyWith(letterSpacing: alone ? -3 : -1),
                ),
              ),
            ),
            const SizedBox(width: 12),
            CookButton(
              icon: Icons.stop_rounded,
              tooltip: context.l.cmStop,
              height: 54,
              onPressed: () => _stopTimer(timer),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _bar(
          1 - timer.left.inSeconds / timer.total.inSeconds,
          20,
          track: CookColors.line,
        ),
      ],
    );
  }

  /// Lo que viene después; tocarlo avanza.
  Widget _nextPreview(int next) {
    return Material(
      color: CookColors.line.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => _go(next + _prep),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Image.asset(
                  _drawing(next),
                  width: 56,
                  height: 56,
                  cacheWidth: 168,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l.cmThen,
                      style: cookText(14, color: CookColors.soft),
                    ),
                    Text(
                      widget.steps[next].text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: cookText(17, height: 1.2),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: CookColors.soft),
            ],
          ),
        ),
      ),
    );
  }

  Widget _footer(List<Widget> children) => ColoredBox(
    color: CookColors.sheet,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
        child: Row(children: children),
      ),
    ),
  );

  /// Un solo botón principal: poner el tiempo del paso si lo lleva y, si no,
  /// seguir. Siempre se puede pasar al siguiente.
  Widget _bottomBar() {
    final slot = _step < 0 ? null : _nextSlot(_step);
    final running = _step < 0
        ? null
        : _timers.where((t) => t.step == _step).firstOrNull;
    final next = _isLast ? _finish : () => _go(_page + 1);
    final nextLabel = _isLast
        ? context.l.cmFinish
        : _step < 0
        ? context.l.cmLetsGo
        : context.l.cmNextShort;
    const gap = SizedBox(width: 10);
    return _footer([
      if (_page > 0) ...[
        CookButton(
          icon: Icons.arrow_back_rounded,
          tooltip: context.l.back,
          onPressed: () => _go(_page - 1),
        ),
        gap,
      ],
      if (running != null) ...[
        SizedBox(
          width: 100,
          child: CookButton(
            label: '+${context.l.minutesShort(1)}',
            onPressed: () => _addMinute(running),
          ),
        ),
        gap,
      ],
      Expanded(
        child: slot != null && running == null
            ? CookButton(
                main: true,
                label: context.l.cmSetTimer(_minutes(_step, slot)),
                onPressed: () =>
                    _startTimer(_step, slot, _minutes(_step, slot)),
              )
            : CookButton(main: true, label: nextLabel, onPressed: next),
      ),
      if (slot != null && running == null) ...[
        gap,
        CookButton(
          icon: _isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
          tooltip: nextLabel,
          onPressed: next,
        ),
      ],
    ]);
  }
}

/// Paso a paso con gestos de iOS: el destino se decide proyectando el
/// impulso del dedo ([AppMotion.projectMomentum]), como mucho un paso por
/// gesto, y los extremos estiran con rubber-banding.
class CookStepPhysics extends PageScrollPhysics {
  const CookStepPhysics({ScrollPhysics? parent})
    : super(parent: parent ?? const BouncingScrollPhysics());

  @override
  CookStepPhysics applyTo(ScrollPhysics? ancestor) =>
      CookStepPhysics(parent: buildParent(ancestor));

  /// Página de destino desde [pixels] lanzado a [velocity], en páginas de
  /// [width]: la vecina hacia donde apunta la proyección.
  static double targetPage(double pixels, double velocity, double width) {
    final from = pixels / width;
    final projected = (pixels + AppMotion.projectMomentum(velocity)) / width;
    return projected.roundToDouble().clamp(
      from.floorToDouble(),
      from.ceilToDouble(),
    );
  }

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    if (position.outOfRange || position.viewportDimension == 0) {
      return super.createBallisticSimulation(position, velocity);
    }
    final w = position.viewportDimension;
    final target = (targetPage(position.pixels, velocity, w) * w).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if ((target - position.pixels).abs() < toleranceFor(position).distance) {
      return null;
    }
    return ScrollSpringSimulation(
      AppMotion.fluidDefault,
      position.pixels,
      target,
      velocity,
      tolerance: toleranceFor(position),
    );
  }
}
