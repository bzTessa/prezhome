import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'home_session_screen.dart';
import 'l10n/l10n.dart';
import 'services/home_country.dart';
import 'services/connection_status.dart';
import 'services/crash_reports.dart';
import 'services/offline_provider.dart';
import 'theme/app_theme.dart';
import 'theme/theme_preference.dart';
import 'widgets/drawn_icons.dart';
import 'widgets/saved_shares_sheet.dart';
import 'services/plan_prefs.dart';
import 'services/push.dart';
import 'services/reminders.dart';
import 'services/share_inbox.dart';
import 'add_recipe_screen.dart';
import 'onboarding/onboarding_flow.dart';

Future<void> _preloadLookFonts(AppLook look) {
  if (look == AppLook.calida) {
    // Estilo "Cocina cálida": DM Sans y DM Serif Display (van dentro de la app).
    for (final w in FontWeight.values.sublist(3, 8)) {
      GoogleFonts.dmSans(fontWeight: w);
    }
    GoogleFonts.dmSerifDisplay();
  } else {
    // Clásico: Plus Jakarta Sans y Fraunces (también dentro de la app).
    for (final w in FontWeight.values.sublist(3, 8)) {
      GoogleFonts.plusJakartaSans(fontWeight: w);
    }
    for (final w in const [FontWeight.w500, FontWeight.w600, FontWeight.w700]) {
      GoogleFonts.fraunces(fontWeight: w);
    }
  }
  // Modo cocina, igual en los dos estilos.
  for (final w in const [FontWeight.w500, FontWeight.w700, FontWeight.w800]) {
    GoogleFonts.bricolageGrotesque(fontWeight: w);
  }
  // Si fallara, la app arranca igual con la letra del sistema.
  return GoogleFonts.pendingFonts().then((_) {}, onError: (_) {});
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  CrashReports.start();
  GoogleFonts.config.allowRuntimeFetching = false;
  // Las preferencias locales se leen a la vez que arranca Supabase y solo se
  // precargan las fuentes del estilo visual activo para acelerar el arranque.
  final prefs = Future.wait([
    ThemePreference.load().then(
      (_) => _preloadLookFonts(ThemePreference.look.value),
    ),
    PlanPrefs.load(),
    Reminders.load(),
  ]);
  await Supabase.initialize(
    url: 'https://ubrihtnnkbwcbchvvlno.supabase.co',
    publishableKey: 'sb_publishable_9bsI8HUy7IlctmudvIljtg_zxZmKoAu',
  );

  ThemePreference.saveToAccount = (data) async {
    if (Supabase.instance.client.auth.currentUser == null) return;
    await Supabase.instance.client.auth.updateUser(UserAttributes(data: data));
  };

  DrawnIcons.fetch = (key, {again = false}) async {
    final res = await Supabase.instance.client.functions.invoke(
      'product-icon',
      body: {'key': key, 'again': again},
    );
    final url = (res.data is Map ? res.data['url'] : null)?.toString();
    return url == null || url.isEmpty ? null : url;
  };

  await prefs;
  runApp(const PrezHomeApp());
}

class PrezHomeApp extends StatefulWidget {
  const PrezHomeApp({super.key});

  @override
  State<PrezHomeApp> createState() => _PrezHomeAppState();
}

/// Aplica la apariencia elegida en Ajustes (clara por defecto). Sin sesión
/// (bienvenida y registro) va siempre en claro. La paleta ([AppColors]) se lee
/// al construir cada widget, así que al cambiar se reconstruye todo el árbol
/// sin perder el estado de las pantallas.
class _PrezHomeAppState extends State<PrezHomeApp> with WidgetsBindingObserver {
  late final StreamSubscription<AuthState> _authSub;
  final _navigator = GlobalKey<NavigatorState>();
  bool _hadSession = Supabase.instance.client.auth.currentSession != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ThemePreference.mode.addListener(_applyTheme);
    ThemePreference.look.addListener(_applyLook);
    ThemePreference.drawings.addListener(_applyLook);
    ThemePreference.language.addListener(_rebuildAll);
    HomeCountry.current.addListener(_rebuildAll);
    _authSub = Supabase.instance.client.auth.onAuthStateChange.listen((s) {
      // Al entrar (correo, Google o enlace de confirmación) el login suele
      // estar encima del AuthGate o haberlo sustituido: volvemos a él para
      // que lleve a la app, sin depender de que cada pantalla navegue.
      final hasSession = s.session != null;
      if (hasSession && !_hadSession) {
        _navigator.currentState?.pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const _AuthGate()),
          (_) => false,
        );
      }
      _hadSession = hasSession;
      _applyTheme();
      if (s.event == AuthChangeEvent.signedOut) {
        unawaited(Reminders.clear());
      } else if (s.event == AuthChangeEvent.initialSession ||
          s.event == AuthChangeEvent.signedIn) {
        // El estilo (con dibujos o sobrio) va con la cuenta, no con el móvil.
        unawaited(ThemePreference.fromAccount(s.session?.user.userMetadata));
        unawaited(HomeCountry.load(Supabase.instance.client));
        unawaited(Reminders.sync(Supabase.instance.client));
        unawaited(Push.register(Supabase.instance.client));
        if (s.event == AuthChangeEvent.signedIn) {
          Future.delayed(const Duration(seconds: 2), _offerSavedShares);
        }
      }
    });
    AppColors.warm = ThemePreference.look.value == AppLook.calida;
    AppColors.sober = !ThemePreference.drawings.value;
    _syncBrightness();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      listenSharedText(_importShared);
      // Tras la pantalla de arranque, para no tapar la carga inicial.
      Future.delayed(const Duration(seconds: 2), _offerSavedShares);
    });
  }

  /// Receta compartida desde Instagram/TikTok/YouTube: se importa al momento.
  void _importShared(String text) {
    // Sin sesión se guarda y se ofrece al entrar.
    if (Supabase.instance.client.auth.currentSession == null) {
      unawaited(addPendingShare(text));
      return;
    }
    _offeringSaved = true; // que no salga la lista encima de esta importación
    _navigator.currentState
        ?.push(MaterialPageRoute(builder: (_) => AddRecipeScreen(shared: text)))
        .whenComplete(() => _offeringSaved = false);
  }

  bool _offeringSaved = false;

  /// Recetas guardadas con "Guardar en PrezHome" sin salir de TikTok/Instagram:
  /// al abrir la app se ofrecen para importarlas, una a una.
  Future<void> _offerSavedShares() async {
    if (_offeringSaved) return;
    if (Supabase.instance.client.auth.currentSession == null) return;
    _offeringSaved = true;
    try {
      var items = await pendingShares();
      while (items.isNotEmpty) {
        final ctx = _navigator.currentContext;
        if (ctx == null || !ctx.mounted) return;
        final pick = await showSavedSharesSheet(ctx, items);
        if (pick == null) return;
        final saved = await _navigator.currentState?.push<bool>(
          MaterialPageRoute(builder: (_) => AddRecipeScreen(shared: pick)),
        );
        if (saved == true) await removePendingShare(pick);
        items = await pendingShares();
        if (saved != true) return;
      }
    } finally {
      _offeringSaved = false;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    ThemePreference.mode.removeListener(_applyTheme);
    ThemePreference.look.removeListener(_applyLook);
    ThemePreference.drawings.removeListener(_applyLook);
    ThemePreference.language.removeListener(_rebuildAll);
    HomeCountry.current.removeListener(_rebuildAll);
    _authSub.cancel();
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() => _applyTheme();

  // En segundo plano no comprobamos la conexión; al volver, al momento.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (Supabase.instance.client.auth.currentSession == null) return;
    if (state == AppLifecycleState.resumed) {
      ConnectionStatus.instance.start();
      unawaited(_offerSavedShares());
    } else if (state == AppLifecycleState.paused) {
      ConnectionStatus.instance.stop();
      // Al salir, los avisos se rehacen con lo que se haya hecho en la app.
      unawaited(Reminders.sync(Supabase.instance.client));
    }
  }

  void _applyLook() {
    final warm = ThemePreference.look.value == AppLook.calida;
    final sober = !ThemePreference.drawings.value;
    if (warm == AppColors.warm && sober == AppColors.sober) return;
    if (warm != AppColors.warm) {
      unawaited(_preloadLookFonts(ThemePreference.look.value));
    }
    AppColors.warm = warm;
    AppColors.sober = sober;
    _rebuildAll();
  }

  void _applyTheme() {
    final before = AppColors.dark;
    _syncBrightness();
    if (before != AppColors.dark) _rebuildAll();
  }

  /// Repinta todo el árbol (también los widgets const): cambia la paleta o la
  /// moneda del hogar.
  void _rebuildAll() {
    if (!mounted) return;
    setState(() {});
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    (context as Element).visitChildren(rebuild);
  }

  void _syncBrightness() => AppColors.dark = ThemePreference.isDark(
    mode: ThemePreference.mode.value,
    systemDark:
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark,
    forceLight: Supabase.instance.client.auth.currentSession == null,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PrezHome',
      navigatorKey: _navigator,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(context),
      // Idioma del móvil si la app lo tiene; si no, español. Intl.defaultLocale
      // decide el formato de números y moneda (utils/money.dart).
      // Idioma elegido en Ajustes; sin elegir, el del móvil.
      locale: switch (ThemePreference.language.value) {
        final code? => Locale(code),
        null => null,
      },
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      localeResolutionCallback: (device, supported) {
        final locale = supported.firstWhere(
          (l) => l.languageCode == device?.languageCode,
          orElse: () => const Locale('es'),
        );
        Intl.defaultLocale = device?.languageCode == locale.languageCode
            ? Intl.verifiedLocale(
                device.toString(),
                NumberFormat.localeExists,
                onFailure: (_) => locale.languageCode,
              )
            : 'es_ES';
        appL10n = lookupAppLocalizations(locale);
        return locale;
      },
      home: const _AuthGate(),
      // En pantallas muy anchas la app no pasa de 1280 px, centrada. El menú
      // lateral y el ancho del contenido los decide MainShell.
      builder: (context, child) {
        // Respeta la letra grande del sistema hasta 1,5x; más allá las
        // pantallas de altura fija se desbordan.
        // shortcut: tope 1,5x, subirlo cuando todas las pantallas desplacen.
        final mq = MediaQuery.of(context).copyWith(
          textScaler: MediaQuery.textScalerOf(
            context,
          ).clamp(maxScaleFactor: 1.5),
        );
        child = MediaQuery(data: mq, child: child!);
        if (mq.size.width <= 1280) return child;
        return ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: Center(
            child: SizedBox(
              width: 1280,
              child: MediaQuery(
                data: mq.copyWith(size: Size(1280, mq.size.height)),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Escucha el estado de sesión: si hay sesión guardada, entra directo (no pide
/// el correo otra vez). Si no, muestra la bienvenida + login.
///
/// Además, en el arranque es el punto donde LIMPIAMOS la caché offline-first al
/// CERRAR SESIÓN (evento `signedOut`), de modo que la caché local nunca mezcle
/// datos de dos hogares distintos (ver steering de seguridad). La limpieza se
/// hace reaccionando al stream `onAuthStateChange`, sin alterar el flujo que ya
/// decide entre bienvenida y app según haya o no sesión.
class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        // Al cerrar sesión limpiamos la caché/cola offline para no arrastrar
        // datos del hogar anterior al siguiente inicio de sesión.
        if (snapshot.hasData &&
            snapshot.data!.event == AuthChangeEvent.signedOut) {
          // Best-effort y sin bloquear el build: si falla no rompe el arranque.
          OfflineProvider.instance.clearForLogout();
          ConnectionStatus.instance.stop();
        }
        final session = Supabase.instance.client.auth.currentSession;
        if (session != null) {
          return const HomeSessionScreen();
        }
        return const OnboardingFlow();
      },
    );
  }
}
