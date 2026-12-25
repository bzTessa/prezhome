import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'main_shell.dart';
import 'services/home_people.dart';
import 'models/onboarding_answers.dart';
import 'onboarding/onboarding_flow.dart';
import 'onboarding/onboarding_widgets.dart';
import 'services/app_tour.dart';
import 'services/first_steps.dart';
import 'services/home_country.dart';
import 'services/home_invites.dart';
import 'services/offline_provider.dart';
import 'services/onboarding_applier.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'theme/soft_input_border.dart';
import 'utils/friendly_error.dart';
import 'widgets/miau_character.dart';
import 'l10n/l10n.dart';

class HomeOnboardingScreen extends StatefulWidget {
  const HomeOnboardingScreen({super.key});

  @override
  State<HomeOnboardingScreen> createState() => _HomeOnboardingScreenState();
}

class _HomeOnboardingScreenState extends State<HomeOnboardingScreen> {
  final _homeIdController = TextEditingController();
  final _nameController = TextEditingController();
  bool _isLoading = false;
  bool _joining = false;

  SupabaseClient get _client => Supabase.instance.client;

  Future<void> _createHome() async {
    // Quien entró con Google o con «Ya tengo cuenta» no pasó por las
    // preguntas: se le hacen ahora, sin bienvenida, para que la casa no
    // empiece vacía.
    var answered = false;
    try {
      answered =
          OnboardingAnswers.decode(
            await OfflineProvider.instance.store.read(
              OnboardingAnswers.storageKey,
            ),
          ) !=
          null;
    } catch (_) {}
    await _runHomeAction(() async {
      await _client.rpc('create_home_and_join');
      await HomeCountry.load(_client);
      // Las respuestas se guardan antes de abrir la app: si no, Hoy salía
      // vacío unos segundos y de golpe aparecía la semana y la guía.
      if (answered) await OnboardingApplier.applyIfPending(_client);
    }, questionsFirst: !answered);
  }

  /// Abre el campo del código y, si el mensaje de invitación está copiado,
  /// lo rellena solo.
  Future<void> _startJoining() async {
    setState(() => _joining = true);
    // Quien se une no pasa por las preguntas: sin nombre salía «Miembro»
    // para el resto de la casa. Con Google ya lo sabemos.
    try {
      final meta = _client.auth.currentUser?.userMetadata;
      final known = '${meta?['full_name'] ?? meta?['name'] ?? ''}'.trim();
      if (known.isNotEmpty && _nameController.text.isEmpty) {
        _nameController.text = known.split(' ').first;
      }
    } catch (_) {
      // Sin sesión todavía: se escribe a mano.
    }
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final code = inviteCodeIn(data?.text);
      if (code != null && mounted && _homeIdController.text.isEmpty) {
        setState(() => _homeIdController.text = formatInviteCode(code));
      }
    } catch (_) {
      // Sin portapapeles se escribe a mano.
    }
  }

  Future<void> _joinHome() async {
    final code = _homeIdController.text;
    if (!looksLikeInviteCode(code)) {
      _showError(context.l.homeCodeFormat);
      return;
    }
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      _showError(context.l.homeJoinNameNeeded);
      return;
    }

    await _runHomeAction(() async {
      await HomeInvites(_client).join(normalizeInviteCode(code));
      final uid = _client.auth.currentUser?.id;
      if (uid != null) {
        await _client
            .from('profiles')
            .update({'full_name': name})
            .eq('id', uid);
        final home = await _client
            .from('profiles')
            .select('home_id')
            .eq('id', uid)
            .maybeSingle();
        final homeId = home?['home_id'] as String?;
        if (homeId != null) {
          await HomePeople(_client).claimOnJoin(homeId, uid, name);
        }
      }
      if (FirstSteps.state.value == null && !(await AppTour.seen())) {
        await FirstSteps.start(withInvite: false);
      }
    });
  }

  Future<void> _runHomeAction(
    Future<void> Function() action, {
    bool questionsFirst = false,
  }) async {
    setState(() => _isLoading = true);
    try {
      await action();
      // La caché sin conexión (lista, En casa) pasa al hogar nuevo ya: antes
      // seguía en «sin hogar» hasta reiniciar y lo guardado se perdía.
      await _adoptHome();
      if (mounted && questionsFirst) {
        final nav = Navigator.of(context);
        await nav.push(
          MaterialPageRoute(
            builder: (_) => OnboardingFlow.afterSignIn(
              onDone: () => nav.pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const MainShell()),
                (_) => false,
              ),
            ),
          ),
        );
      }
      if (mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          // Clave compartida del shell para que, tras crear/unirse a un hogar,
          // los cambios de módulos hechos en el wizard (p. ej. desde el aviso
          // de calorías de Inicio) refresquen la barra de navegación vía
          // MainShell.reloadModules(), igual que en el flujo post-login.
          MaterialPageRoute(builder: (_) => const MainShell()),
          (_) => false,
        );
      }
    } on PostgrestException catch (error) {
      // Las funciones del hogar lanzan mensajes ya en español.
      if (mounted) _showError(error.message);
    } catch (error) {
      if (mounted) {
        _showError(friendlyError(error, context.l.homeSetupError));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _adoptHome() async {
    try {
      final uid = _client.auth.currentUser?.id;
      if (uid == null) return;
      final row = await _client
          .from('profiles')
          .select('home_id')
          .eq('id', uid)
          .maybeSingle();
      final homeId = row?['home_id'] as String?;
      if (homeId == null || homeId.isEmpty) return;
      await OfflineProvider.instance.switchHome(homeId);
      await OfflineProvider.instance.store.write('last_home', '$uid|$homeId');
    } catch (_) {
      // Al volver a abrir la app se ajusta solo.
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.expired),
    );
  }

  InputDecoration _fieldDecoration(String label) {
    InputBorder edge(Color c, double w) => SoftInputBorder(
      borderRadius: AppRadius.mdRadius,
      borderSide: BorderSide(color: c, width: w),
    );
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColors.card,
      enabledBorder: edge(AppColors.cardEdge, 1),
      focusedBorder: edge(AppColors.ink, 1.8),
      border: edge(AppColors.cardEdge, 1),
    );
  }

  @override
  void dispose() {
    _homeIdController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MiauCharacter(
                    mood: _joining ? MiauMood.curious : MiauMood.greeting,
                    size: 120,
                    interactive: true,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    context.l.homeLastStep,
                    textAlign: TextAlign.center,
                    style: AppFonts.serif(
                      fontSize: 32,
                      letterSpacing: -0.4,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.l.homeCreateHint,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: AppColors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 32),
                  OnboardingButton(
                    label: _isLoading
                        ? context.l.oneMoment
                        : context.l.homeCreate,
                    onPressed: _isLoading ? null : _createHome,
                  ),
                  const SizedBox(height: 12),
                  AnimatedSize(
                    duration: AppMotion.effectiveDuration(
                      AppMotion.fast,
                      reduceMotion: AppMotion.reduceMotionOf(context),
                    ),
                    curve: Curves.easeOutCubic,
                    child: !_joining
                        ? TextButton(
                            onPressed: _isLoading ? null : _startJoining,
                            child: Text(
                              context.l.homeInvited,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                              ),
                            ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 12),
                              TextField(
                                controller: _homeIdController,
                                enabled: !_isLoading,
                                autofocus: true,
                                textCapitalization:
                                    TextCapitalization.characters,
                                decoration: InputDecoration(
                                  labelText: context.l.homeInviteCode,
                                  hintText: 'ABCD-EFGH',
                                  filled: true,
                                  fillColor: AppColors.card,
                                  enabledBorder: SoftInputBorder(
                                    borderRadius: AppRadius.mdRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.cardEdge,
                                      width: 1,
                                    ),
                                  ),
                                  focusedBorder: SoftInputBorder(
                                    borderRadius: AppRadius.mdRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.ink,
                                      width: 1.8,
                                    ),
                                  ),
                                  border: SoftInputBorder(
                                    borderRadius: AppRadius.mdRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.cardEdge,
                                      width: 1,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _nameController,
                                enabled: !_isLoading,
                                textCapitalization: TextCapitalization.words,
                                autofillHints: const [AutofillHints.givenName],
                                decoration: _fieldDecoration(
                                  context.l.homeJoinName,
                                ),
                              ),
                              const SizedBox(height: 12),
                              OnboardingButton(
                                label: context.l.homeJoin,
                                outlined: true,
                                onPressed: _isLoading ? null : _joinHome,
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
