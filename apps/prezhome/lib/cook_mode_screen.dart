import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'services/hands_free.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'utils/cook_step_hints.dart';
import 'utils/cook_voice.dart';
import 'utils/recipe_steps.dart';
import 'widgets/cat_glow.dart';
import 'widgets/miau_character.dart';
import 'l10n/l10n.dart';

/// Un paso del modo cocina. [note] dice para qué receta es o si va mientras
/// otra cosa se hace (en tandas); [minutes] ofrece un temporizador.
class CookStep {
  const CookStep(this.text, {this.note, this.minutes});

  /// Paso de una receta suelta: el temporizador sale del propio texto.
  CookStep.fromText(String text) : this(text, minutes: stepTimerMinutes(text));

  final String text;
  final String? note;
  final int? minutes;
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
  });

  final String title;
  final List<CookStep> steps;

  /// Ingredientes ya formateados ("200 g arroz").
  final List<String> ingredients;
  final int initialStep;

  @override
  State<CookModeScreen> createState() => _CookModeScreenState();
}

class _CookModeScreenState extends State<CookModeScreen> {
  /// Páginas antes del primer paso: la de tener los ingredientes a mano.
  late final int _prep = widget.ingredients.isEmpty ? 0 : 1;
  late final PageController _pages = PageController(initialPage: _page);
  late int _page = widget.initialStep > 0 ? widget.initialStep + _prep : 0;
  final Set<int> _checkedIngredients = {};

  /// Fin de cada temporizador en marcha, por paso. Con la hora de fin (y no
  /// restando segundos) no se desfasa aunque la app pase a segundo plano.
  final Map<int, DateTime> _timerEnds = {};
  Timer? _ticker;

  late final HandsFree _voice = HandsFree(onCommand: _onVoice);
  bool _voiceOn = false;

  int get _total => widget.steps.length;

  /// Para el «¡A comer!» del final: cuánto se ha tardado.
  final DateTime _startedAt = DateTime.now();

  /// Estilo cálido: se ha tocado «Terminar» y se ve la pantalla final.
  bool _finished = false;

  void _finish() {
    HapticFeedback.heavyImpact();
    if (_voiceOn) _voice.stop();
    setState(() {
      _finished = true;
      _voiceOn = false;
    });
  }

  /// Paso que se ve; -1 en la página de ingredientes.
  int get _step => _page - _prep;
  bool get _isLast => _page >= _total + _prep - 1;

  /// Ingredientes que nombra cada paso, calculados una vez.
  late final List<List<int>> _stepIngredients = [
    for (final s in widget.steps) ingredientsInStep(s.text, widget.ingredients),
  ];

  @override
  void initState() {
    super.initState();
    // Que la pantalla no se apague mientras se cocina.
    WakelockPlus.enable().catchError((_) {});
  }

  @override
  void dispose() {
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

  Duration _left(int step) {
    final left = _timerEnds[step]!.difference(DateTime.now());
    return left.isNegative ? Duration.zero : left;
  }

  void _startTimer(int step) {
    final minutes = widget.steps[step].minutes;
    if (minutes == null) return;
    HapticFeedback.mediumImpact();
    setState(
      () => _timerEnds[step] = DateTime.now().add(Duration(minutes: minutes)),
    );
    _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _stopTimer(int step) {
    setState(() => _timerEnds.remove(step));
    if (_timerEnds.isEmpty) {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  void _tick() {
    if (!mounted) return;
    final done = [
      for (final s in _timerEnds.keys)
        if (_left(s) == Duration.zero) s,
    ];
    setState(() {});
    for (final s in done) {
      _stopTimer(s);
      _timerDone(s);
    }
  }

  void _timerDone(int step) {
    final what = widget.steps[step].note ?? context.l.cmStep(step + 1);
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.alert);
    if (_voiceOn) _voice.say(context.l.voiceTime(what));
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l.cmTime),
        content: Text(what),
        actions: [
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
    );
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

  void _onVoice(CookCommand command) {
    if (!mounted) return;
    switch (command) {
      case CookCommand.next:
        _isLast ? _voice.say(context.l.voiceLastStep) : _go(_page + 1);
      case CookCommand.previous:
        _page == 0 ? _voice.say(_spoken(0)) : _go(_page - 1);
      case CookCommand.repeat:
        _voice.say(_spoken(_page));
      case CookCommand.startTimer:
        final minutes = _step < 0 ? null : widget.steps[_step].minutes;
        if (minutes == null) {
          _voice.say(context.l.voiceNoTime);
        } else {
          _startTimer(_step);
          _voice.say(context.l.voiceTimer(minutes));
        }
      case CookCommand.stopTimer:
        final step = _timerEnds.containsKey(_step)
            ? _step
            : (_timerEnds.isEmpty ? null : _timerEnds.keys.first);
        if (step != null) _stopTimer(step);
        _voice.say(
          step == null ? context.l.voiceNoTimers : context.l.voiceStopped,
        );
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
      backgroundColor: AppColors.cream,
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
                        style: AppTextStyles.headline,
                      ),
                    ),
                    Text(
                      context.l.cmIngredientsReady(
                        _checkedIngredients.length,
                        widget.ingredients.length,
                      ),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.sage,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < widget.ingredients.length; i++)
                  CheckboxListTile(
                    value: _checkedIngredients.contains(i),
                    onChanged: (v) {
                      setSheet(() {});
                      setState(() {
                        v == true
                            ? _checkedIngredients.add(i)
                            : _checkedIngredients.remove(i);
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    activeColor: AppColors.sage,
                    title: Text(
                      widget.ingredients[i],
                      style: TextStyle(
                        fontSize: 18,
                        decoration: _checkedIngredients.contains(i)
                            ? TextDecoration.lineThrough
                            : null,
                        color: _checkedIngredients.contains(i)
                            ? AppColors.inkMuted
                            : AppColors.ink,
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
      if (!_checkedIngredients.remove(i)) _checkedIngredients.add(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _doneView();
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          tooltip: context.l.cmExit,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        actions: [
          if (widget.ingredients.isNotEmpty)
            TextButton.icon(
              onPressed: _showIngredients,
              icon: const Icon(Icons.checklist_rounded, size: 20),
              label: Text(context.l.ingredients),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.ink,
                backgroundColor: AppColors.card,
                shape: StadiumBorder(side: BorderSide(color: AppColors.line)),
              ),
            ),
          IconButton(
            onPressed: _toggleVoice,
            tooltip: _voiceOn
                ? context.l.cmHandsFreeOff
                : context.l.cmHandsFree,
            icon: Icon(_voiceOn ? Icons.mic_rounded : Icons.mic_none_rounded),
            style: IconButton.styleFrom(
              backgroundColor: _voiceOn ? AppColors.ink : null,
              foregroundColor: _voiceOn ? AppColors.cream : AppColors.ink,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _progress(),
          if (_voiceOn)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.md,
                AppSpacing.xl,
                0,
              ),
              child: Text(
                context.l.cmVoiceHint,
                style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
              ),
            ),
          _timers(),
          Expanded(
            child: PageView.builder(
              controller: _pages,
              physics: const CookStepPhysics(),
              itemCount: _total + _prep,
              onPageChanged: _onPageChanged,
              itemBuilder: (_, p) => p < _prep
                  ? _prepPage()
                  : AppColors.warm
                  ? _warmStepPage(p - _prep)
                  : _stepPage(p - _prep),
            ),
          ),
          _bottomBar(),
        ],
      ),
    );
  }

  /// "PASO 3 DE 6" y una barra con un tramo por paso. Tocarlo abre todos
  /// los pasos para saltar a uno.
  Widget _progress() {
    final label = _step < 0
        ? context.l.cmBeforeStart
        : context.l.cmStepOf(_step + 1, _total);
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.xl, 0),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              label: context.l.cmAllSteps,
              child: InkWell(
                onTap: _showAllSteps,
                borderRadius: AppRadius.mdRadius,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                                color: AppColors.woodDark,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.expand_more_rounded,
                            size: 20,
                            color: AppColors.woodDark,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _segments(),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          MiauCharacter(
            mood: _isLast ? MiauMood.celebrating : MiauMood.cooking,
            size: 42,
            float: false,
            interactive: true,
          ),
        ],
      ),
    );
  }

  /// Un tramo por paso: hechos en suave, el actual lleno. Con muchos pasos,
  /// una barra continua.
  Widget _segments() {
    final instant = AppMotion.reduceMotionOf(context);
    if (_total > 14) {
      return ClipRRect(
        borderRadius: AppRadius.pillRadius,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: (_step + 1).clamp(0, _total) / _total),
          duration: instant ? Duration.zero : const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          builder: (_, v, _) => LinearProgressIndicator(
            value: v,
            minHeight: 8,
            color: AppColors.terracotta,
            backgroundColor: AppColors.line,
          ),
        ),
      );
    }
    return Row(
      children: [
        for (var i = 0; i < _total; i++)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: i == 0 ? 0 : 4),
              child: AnimatedContainer(
                duration: instant
                    ? Duration.zero
                    : const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: AppRadius.pillRadius,
                  color: i < _step
                      ? AppColors.terracotta.withValues(alpha: 0.4)
                      : i == _step
                      ? AppColors.terracotta
                      : AppColors.line,
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// Todos los pasos en una hoja: los hechos con su marca, el actual
  /// resaltado y un reloj en los que tienen temporizador en marcha.
  Future<void> _showAllSteps() async {
    HapticFeedback.selectionClick();
    final page = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: AppColors.cream,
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
              Text(context.l.cmAllSteps, style: AppTextStyles.headline),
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
    final look = step < 0 ? null : _actionLook(stepAction(text));
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Material(
        color: current ? AppColors.terracottaBg : Colors.transparent,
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
                          ? AppColors.sageBg
                          : current
                          ? AppColors.terracotta
                          : AppColors.iconTile,
                    ),
                    child: done
                        ? Icon(
                            Icons.check_rounded,
                            size: 20,
                            color: AppColors.sage,
                          )
                        : step < 0
                        ? Icon(
                            Icons.checklist_rounded,
                            size: 20,
                            color: current
                                ? AppColors.onTerracotta
                                : AppColors.ink,
                          )
                        : Text(
                            '${step + 1}',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: current
                                  ? AppColors.onTerracotta
                                  : AppColors.ink,
                            ),
                          ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: current ? FontWeight.w800 : FontWeight.w500,
                        color: done ? AppColors.inkMuted : AppColors.ink,
                      ),
                    ),
                  ),
                  if (step >= 0 && _timerEnds.containsKey(step))
                    Padding(
                      padding: const EdgeInsets.only(left: AppSpacing.sm),
                      child: Icon(Icons.timer_rounded, color: AppColors.gold),
                    )
                  else if (look != null)
                    Padding(
                      padding: const EdgeInsets.only(left: AppSpacing.sm),
                      child: Icon(look.icon, size: 20, color: look.fg),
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
  /// está en grande en la página), el que acaba antes arriba; tocar uno
  /// lleva a su paso.
  Widget _timers() {
    final steps = _timerEnds.keys.where((s) => s != _step).toList()
      ..sort((a, b) => _timerEnds[a]!.compareTo(_timerEnds[b]!));
    if (steps.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        0,
      ),
      child: Column(
        children: [
          for (final s in steps)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Material(
                color: AppColors.ink,
                borderRadius: AppRadius.pillRadius,
                child: InkWell(
                  borderRadius: AppRadius.pillRadius,
                  onTap: () => _go(s + _prep),
                  child: Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.lg),
                    child: Row(
                      children: [
                        Icon(Icons.timer_rounded, color: AppColors.gold),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          _fmt(_left(s)),
                          style: TextStyle(
                            color: AppColors.cream,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            widget.steps[s].note ?? context.l.cmStep(s + 1),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.cream.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => _stopTimer(s),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.cream,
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
      ),
    );
  }

  /// Antes del primer paso: los ingredientes en filas grandes para tenerlos
  /// a mano, con la cantidad destacada; tocar uno lo da por listo.
  Widget _prepPage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
      ),
      children: [
        if (AppColors.warm) ...[
          Center(
            child: CatGlow(
              child: Image.asset(
                'assets/images/coc_empezar.png',
                height: 120,
                cacheHeight: 360,
                excludeFromSemantics: true,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        Text(
          context.l.cmPrepTitle,
          style: AppTextStyles.headline.copyWith(fontSize: 30, height: 1.15),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          context.l.cmPrepHint,
          style: TextStyle(fontSize: 16, color: AppColors.inkMuted),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          context.l.cmIngredientsReady(
            _checkedIngredients.length,
            widget.ingredients.length,
          ),
          style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.sage),
        ),
        const SizedBox(height: AppSpacing.md),
        for (var i = 0; i < widget.ingredients.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _prepRow(i),
          ),
      ],
    );
  }

  Widget _prepRow(int i) {
    final done = _checkedIngredients.contains(i);
    return Semantics(
      checked: done,
      child: Material(
        color: done ? AppColors.sageBg : AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.lgRadius,
          side: BorderSide(
            color: done ? AppColors.sage : AppColors.line,
            width: 1.5,
          ),
        ),
        child: InkWell(
          borderRadius: AppRadius.lgRadius,
          onTap: () => _toggleIngredient(i),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                children: [
                  _check(done, 30),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: _ingredientText(i, 19)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Círculo que se llena con la marca al tener el ingrediente.
  Widget _check(bool done, double size) {
    return AnimatedContainer(
      duration: AppMotion.reduceMotionOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 180),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? AppColors.sage : Colors.transparent,
        border: Border.all(
          color: done ? AppColors.sage : AppColors.inkMuted,
          width: 2,
        ),
      ),
      child: done
          ? Icon(Icons.check_rounded, size: size * 0.7, color: AppColors.card)
          : null,
    );
  }

  /// "200 g arroz" con la cantidad en color: lo que más se busca al cocinar.
  Widget _ingredientText(int i, double size) {
    final line = widget.ingredients[i];
    // "2 cucharadas de aceite": en color solo "2 cucharadas".
    final qty = line
        .substring(0, line.length - ingredientName(line).length)
        .trim()
        .replaceFirst(RegExp(r'\s+(de|del|of)$', caseSensitive: false), '');
    final name = line.substring(qty.length).trim();
    return Text.rich(
      TextSpan(
        children: [
          if (qty.isNotEmpty)
            TextSpan(
              text: '$qty ',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: AppColors.terracottaText,
              ),
            ),
          TextSpan(text: name),
        ],
      ),
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
    );
  }

  Widget _stepPage(int i) {
    final step = widget.steps[i];
    final needs = _stepIngredients[i];
    final look = _actionLook(stepAction(step.text));
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: look.bg,
                    borderRadius: AppRadius.lgRadius,
                  ),
                  child: Icon(look.icon, size: 34, color: look.fg),
                ),
              ),
              if (step.note != null) ...[
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final tag in step.note!.split(' · '))
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.iconTile,
                            borderRadius: AppRadius.pillRadius,
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          _stepText(step.text),
          if (needs.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xxl),
            Text(
              context.l.cmYouNeed,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: AppColors.inkMuted,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [for (final n in needs) _needChip(n)],
            ),
          ],
          if (step.minutes != null) ...[
            const SizedBox(height: AppSpacing.xxl),
            _timerCard(i, step.minutes!),
          ],
          if (i < _total - 1) ...[
            const SizedBox(height: AppSpacing.xxxl),
            _nextPreview(i + 1),
          ],
        ],
      ),
    );
  }

  /// Paso en el estilo cálido: una ficha de papel con el número grande en
  /// serif, el dibujo de lo que toca hacer, el texto y lo que necesitas.
  Widget _warmStepPage(int i) {
    final step = widget.steps[i];
    final needs = _stepIngredients[i];
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 16, 20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.cardEdge),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${i + 1}',
                                style: AppFonts.serif(
                                  fontSize: 64,
                                  height: 1,
                                  color: AppColors.terracottaText,
                                ),
                              ),
                              TextSpan(
                                text: '  ${context.l.cmOf(_total)}',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    ExcludeSemantics(
                      child: CatGlow(
                        child: Image.asset(
                          // El último paso sin acción clara: el plato listo.
                          i == _total - 1 &&
                                  stepAction(step.text) == StepAction.other
                              ? 'assets/images/coc_acabado.png'
                              : stepActionImage(
                                  stepAction(step.text),
                                  step.text,
                                ),
                          width: 92,
                          height: 92,
                          fit: BoxFit.contain,
                          cacheWidth: 276,
                        ),
                      ),
                    ),
                  ],
                ),
                if (step.note != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final tag in step.note!.split(' · '))
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.goldBg,
                            borderRadius: AppRadius.pillRadius,
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                _stepText(step.text, size: 26),
                if (needs.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    context.l.cmYouNeed.toUpperCase(),
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w800,
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [for (final n in needs) _needChip(n)],
                  ),
                ],
              ],
            ),
          ),
          if (step.minutes != null) ...[
            const SizedBox(height: AppSpacing.md),
            _timerCard(i, step.minutes!),
          ],
          if (i < _total - 1) ...[
            const SizedBox(height: AppSpacing.lg),
            _nextPreview(i + 1),
          ],
        ],
      ),
    );
  }

  /// Estilo cálido, al terminar: el gato celebrando (imagen fija que entra
  /// suave), «¡A comer!», cuánto ha llevado y apuntarlo de un toque.
  Widget _doneView() {
    final minutes = DateTime.now()
        .difference(_startedAt)
        .inMinutes
        .clamp(1, 999);
    final instant = AppMotion.reduceMotionOf(context);
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.close_rounded),
                  tooltip: context.l.cmExit,
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ),
              const Spacer(),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: instant ? 1 : 0, end: 1),
                duration: instant
                    ? Duration.zero
                    : const Duration(milliseconds: 520),
                curve: Curves.easeOutBack,
                builder: (_, v, child) => Opacity(
                  opacity: v.clamp(0, 1),
                  child: Transform.scale(scale: 0.8 + 0.2 * v, child: child),
                ),
                child: ExcludeSemantics(
                  child: CatGlow(
                    child: Image.asset(
                      'assets/images/fin_cocina.png',
                      height: 220,
                      fit: BoxFit.contain,
                      cacheWidth: 660,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                context.l.cmDoneTitle,
                textAlign: TextAlign.center,
                style: AppFonts.serif(fontSize: 40, color: AppColors.ink),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.l.cmDoneSub(_total, minutes),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: AppColors.inkMuted),
              ),
              const Spacer(),
              SizedBox(
                height: 58,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.terracotta,
                    foregroundColor: AppColors.onTerracotta,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: Text(context.l.cmDoneSave),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(context.l.cmDoneLater),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// El texto del paso en grande, con los ingredientes en color y las
  /// cantidades, tiempos y temperaturas marcados.
  Widget _stepText(String raw, {double size = 30}) {
    // Número y unidad juntos: "200 °C" o "50 min" no se parten.
    final text = raw.replaceAllMapped(
      RegExp(r'(\d) (?=[°ºa-zA-Z%])'),
      (m) => '${m[1]} ',
    );
    final spans = <InlineSpan>[];
    var at = 0;
    for (final m in stepMarks(text, widget.ingredients)) {
      if (m.start > at) spans.add(TextSpan(text: text.substring(at, m.start)));
      spans.add(
        TextSpan(
          text: text.substring(m.start, m.end),
          style: m.kind == StepMarkKind.ingredient
              ? TextStyle(
                  color: AppColors.terracottaText,
                  fontWeight: FontWeight.w800,
                )
              : TextStyle(
                  fontWeight: FontWeight.w900,
                  backgroundColor: AppColors.goldBg,
                ),
        ),
      );
      at = m.end;
    }
    if (at < text.length) spans.add(TextSpan(text: text.substring(at)));
    return Text.rich(
      TextSpan(children: spans),
      style: TextStyle(
        fontSize: size,
        letterSpacing: -0.5,
        height: 1.3,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
    );
  }

  /// Ingrediente del paso con su cantidad; tocarlo lo da por listo.
  Widget _needChip(int i) {
    final done = _checkedIngredients.contains(i);
    return Semantics(
      checked: done,
      child: Material(
        color: done ? AppColors.sageBg : AppColors.card,
        shape: StadiumBorder(
          side: BorderSide(
            color: done ? AppColors.sage : AppColors.line,
            width: 1.5,
          ),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () => _toggleIngredient(i),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 16, 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _check(done, 24),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(child: _ingredientText(i, 17)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Icono y colores de lo que se hace en el paso.
  ({IconData icon, Color bg, Color fg}) _actionLook(StepAction a) =>
      switch (a) {
        StepAction.cut => (
          icon: Icons.content_cut_rounded,
          bg: AppColors.sageBg,
          fg: AppColors.sage,
        ),
        StepAction.fry => (
          icon: Icons.local_fire_department_rounded,
          bg: AppColors.terracottaBg,
          fg: AppColors.terracotta,
        ),
        StepAction.boil => (
          icon: Icons.soup_kitchen_rounded,
          bg: AppColors.frostBg,
          fg: AppColors.frost,
        ),
        StepAction.oven => (
          icon: Icons.microwave_rounded,
          bg: AppColors.peachBg,
          fg: AppColors.peach,
        ),
        StepAction.mix => (
          icon: Icons.cyclone_rounded,
          bg: AppColors.goldBg,
          fg: AppColors.peach,
        ),
        StepAction.blend => (
          icon: Icons.blender_rounded,
          bg: AppColors.lilacBg,
          fg: AppColors.lilac,
        ),
        StepAction.rest => (
          icon: Icons.hourglass_bottom_rounded,
          bg: AppColors.frostBg,
          fg: AppColors.frost,
        ),
        StepAction.wash => (
          icon: Icons.water_drop_rounded,
          bg: AppColors.frostBg,
          fg: AppColors.frost,
        ),
        StepAction.season => (
          icon: Icons.grain_rounded,
          bg: AppColors.goldBg,
          fg: AppColors.peach,
        ),
        StepAction.serve => (
          icon: Icons.restaurant_rounded,
          bg: AppColors.sageBg,
          fg: AppColors.sage,
        ),
        StepAction.other => (
          icon: Icons.flatware_rounded,
          bg: AppColors.iconTile,
          fg: AppColors.ink,
        ),
      };

  /// Temporizador del paso en grande: los minutos, o la cuenta atrás con un
  /// anillo que se vacía, y un solo botón para iniciar o parar.
  Widget _timerCard(int i, int minutes) {
    final running = _timerEnds.containsKey(i);
    final left = running ? _left(i) : Duration(minutes: minutes);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: AppColors.warm
          ? BoxDecoration(
              color: running ? AppColors.goldBg : AppColors.card,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardEdge),
            )
          : AppTheme.surfaceDecoration(
              radius: AppRadius.lg,
              color: running ? AppColors.goldBg : null,
            ),
      child: Row(
        children: [
          SizedBox(
            width: 52,
            height: 52,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: left.inSeconds / (minutes * 60),
                  strokeWidth: 4,
                  color: AppColors.terracotta,
                  backgroundColor: AppColors.line,
                ),
                if (AppColors.warm)
                  CatGlow(
                    child: Image.asset(
                      'assets/images/coc_temporizador.png',
                      width: 30,
                      height: 30,
                      cacheWidth: 90,
                      excludeFromSemantics: true,
                    ),
                  )
                else
                  Icon(Icons.timer_outlined, color: AppColors.ink),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  running ? context.l.cmTimerRunning : context.l.cmTimer,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.inkMuted,
                  ),
                ),
                Text(
                  running ? _fmt(left) : context.l.minutesShort(minutes),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 52,
            child: running
                ? OutlinedButton(
                    onPressed: () => _stopTimer(i),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.ink, width: 1.5),
                    ),
                    child: Text(context.l.cmStop),
                  )
                : FilledButton.icon(
                    onPressed: () => _startTimer(i),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(context.l.start),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.terracotta,
                      foregroundColor: AppColors.onBrand,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  /// Lo que viene después, en suave y con su icono; tocarlo avanza.
  Widget _nextPreview(int next) {
    final look = _actionLook(stepAction(widget.steps[next].text));
    return Material(
      color: AppColors.iconTile.withValues(alpha: 0.6),
      borderRadius: AppRadius.lgRadius,
      child: InkWell(
        borderRadius: AppRadius.lgRadius,
        onTap: () => _go(next + _prep),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              ExcludeSemantics(
                child: AppColors.warm
                    ? CatGlow(
                        child: Image.asset(
                          stepActionImage(
                            stepAction(widget.steps[next].text),
                            widget.steps[next].text,
                          ),
                          width: 44,
                          height: 44,
                          cacheWidth: 132,
                        ),
                      )
                    : Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: look.bg,
                          borderRadius: AppRadius.mdRadius,
                        ),
                        child: Icon(look.icon, size: 22, color: look.fg),
                      ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l.cmThen,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      widget.steps[next].text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16, color: AppColors.ink),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomBar() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.lg,
        ),
        child: Row(
          children: [
            if (_page > 0)
              SizedBox(
                height: 60,
                width: 60,
                child: OutlinedButton(
                  onPressed: () => _go(_page - 1),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    foregroundColor: AppColors.ink,
                    backgroundColor: AppColors.card,
                    shape: const CircleBorder(),
                    side: BorderSide(color: AppColors.line, width: 1.5),
                  ),
                  child: const Icon(Icons.arrow_back_rounded),
                ),
              ),
            if (_page > 0) const SizedBox(width: AppSpacing.md),
            Expanded(
              child: SizedBox(
                height: 60,
                child: FilledButton.icon(
                  onPressed: _isLast
                      ? (AppColors.warm
                            ? _finish
                            : () => Navigator.of(context).pop(true))
                      : () => _go(_page + 1),
                  iconAlignment: IconAlignment.end,
                  icon: Icon(
                    _isLast
                        ? Icons.check_rounded
                        : _step < 0
                        ? Icons.play_arrow_rounded
                        : Icons.arrow_forward_rounded,
                  ),
                  label: Text(
                    _isLast
                        ? (AppColors.warm
                              ? context.l.cmFinish
                              : context.l.ready)
                        : _step < 0
                        ? context.l.cmLetsGo
                        : context.l.cmNextStep,
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: _isLast
                        ? AppColors.done
                        : _step < 0
                        ? AppColors.terracotta
                        : AppColors.ink,
                    foregroundColor: _isLast || _step < 0
                        ? AppColors.onTerracotta
                        : AppColors.cream,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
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
