import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:prez_ui/prez_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/dashboard_prefs.dart';
import 'models/inventory_item.dart';
import 'services/connection_status.dart';
import 'services/offline_provider.dart';
import 'services/file_local_store.dart';
import 'services/proactive_suggestions_service.dart';
import 'services/reminders.dart';
import 'discover_recipes_screen.dart';
import 'tabs/home_tab.dart';
import 'tabs/comidas_tab.dart';
import 'tabs/compra_tab.dart';
import 'tasks_screen.dart';
import 'inbox_screen.dart';
import 'scan_ticket_screen.dart';
import 'theme/app_motion.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'utils/quick_capture.dart';
import 'widgets/offline_banner.dart';
import 'widgets/proactive_suggestions_banner.dart';
import 'widgets/quick_capture_sheet.dart';
import 'widgets/tactile_button.dart';
import 'widgets/hand_drawn_tab_icon.dart';
import 'widgets/animations/app_transitions.dart';
import 'services/onboarding_applier.dart';
import 'services/first_steps.dart';
import 'services/app_tour.dart';
import 'widgets/app_tour_card.dart';

/// Identidad semántica de cada pestaña del shell. Se usa para calcular los
/// índices por identidad (no por número) de forma que la navegación siga
/// funcionando aunque alguna pestaña opcional desaparezca.
enum TabId { comidas, compra, inicio, tareas }

/// Sección (y color) de cada pestaña.
AppSection sectionOfTab(TabId id) => switch (id) {
  TabId.inicio => AppSection.hoy,
  TabId.comidas => AppSection.comida,
  TabId.compra => AppSection.compra,
  TabId.tareas => AppSection.casa,
};

/// Orden FIJO de las pestañas principales: Hoy, Comida, Compra (Lista | En
/// casa) y Casa (tareas y apartados del hogar), con el botón global "+".
List<TabId> computeVisibleTabIds(DashboardPrefs prefs) {
  return [
    TabId.inicio,
    TabId.comidas,
    TabId.compra,
    // Casa sale siempre: sin tareas, enseña solo lo de la casa.
    TabId.tareas,
  ];
}

/// Descriptor de una pestaña: su identidad semántica, el widget que renderiza
/// (página del IndexedStack) y su pestaña en la barra de navegación. Construir
/// las páginas y las pestañas desde la MISMA lista garantiza que children del
/// IndexedStack y pestañas de la FloatingNavBar estén siempre alineados en
/// orden y longitud.
class _TabDescriptor {
  final TabId id;
  final Widget page;
  final IconData icon;
  final IconData selectedIcon;
  const _TabDescriptor({
    required this.id,
    required this.page,
    required this.icon,
    required this.selectedIcon,
  });
}

/// Estructura principal de la app con barra de navegación inferior.
/// Secciones agrupadas por momento de uso: Hoy (resumen del día) · Comida
/// (plan, recetas y diario) · Tareas · Despensa · Hogar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  /// El shell vivo (el último montado), para que cualquier flujo que necesite
  /// avisarle (p. ej. el wizard de perfil, que puede cambiar los módulos)
  /// lo alcance aunque esté en otra ruta. No es una GlobalKey: al entrar o
  /// salir de un hogar se monta un shell nuevo mientras el viejo sigue en su
  /// ruta, y una misma GlobalKey en los dos rompía la app (pantalla roja
  /// '_dependents.isEmpty').
  static MainShellState? current;

  /// Recarga las prefs del shell vivo y reconstruye la barra de navegación para
  /// reflejar un cambio de módulos. No hace nada si el shell no está montado
  /// (p. ej. durante tests que no usan el shell). Lo llaman las entradas al
  /// wizard que no pasan por refreshHome() (aviso de calorías en Inicio y la
  /// pantalla de perfil nutricional).
  static void reloadModules() => current?.reloadModules();

  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  final SupabaseClient _client = Supabase.instance.client;

  // Preferencias del hogar: deciden qué pestañas/secciones son visibles. Por
  // defecto todos los módulos activados (compatibilidad hacia atrás).
  DashboardPrefs _prefs = DashboardPrefs.defaults();

  // Pestañas construidas dinámicamente a partir de _prefs. _index indexa esta
  // lista (y por tanto el IndexedStack y la FloatingNavBar, que se construyen
  // desde ella).
  late List<_TabDescriptor> _tabs = _buildTabs();

  int _index = 0; // se fija al índice de Inicio en initState
  // Pestañas ya abiertas (ver el IndexedStack en build).
  final Set<TabId> _opened = {};

  // Clave para refrescar la pestaña Inicio al volver a ella sin reconstruir
  // las demás pestañas del IndexedStack.
  final GlobalKey<HomeTabState> _homeKey = GlobalKey<HomeTabState>();
  final GlobalKey<ComidasTabState> _comidasKey = GlobalKey<ComidasTabState>();
  final GlobalKey<CompraTabState> _compraKey = GlobalKey<CompraTabState>();
  int _compraInitialSubTab = 0;

  // Asistente Proactivo (Paso 8, motor LOCAL sin IA): sugerencias de alimentos
  // a punto de caducar (<= 2 días) para aprovechar en el próximo Batch Cooking.
  // Se calculan best-effort desde la caché del inventario (instantáneo) y se
  // muestran en un banner descartable sobre el body del IndexedStack.
  List<ExpiringSuggestion> _suggestions = const [];

  // Descartado (o ya usado) hoy: no vuelve hasta mañana.
  bool _suggestionsDismissed = false;
  static final _settings = FileLocalStore(folderName: 'settings');
  static const _dismissKey = 'expiry_banner_dismissed';
  static String get _today => DateTime.now().toIso8601String().split('T')[0];

  @override
  void initState() {
    super.initState();
    MainShell.current = this;
    // Arrancar en Inicio con el índice calculado por identidad semántica.
    _index = _indexOf(TabId.inicio);
    FirstSteps.load();
    _loadPrefs();
    _loadSuggestions();
    ConnectionStatus.instance.start();
    Reminders.opened.addListener(_openReminder);
    _openReminder();
    _listenHomeWidgets();
  }

  StreamSubscription<Uri?>? _widgetClicks;
  StreamSubscription<Uri>? _widgetLinks;
  String? _lastWidgetLink;
  DateTime _lastWidgetLinkAt = DateTime(0);

  /// Al tocar un widget de la pantalla de inicio, abre lo que enseña.
  void _listenHomeWidgets() {
    if (kIsWeb) return;
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (!ios && defaultTargetPlatform != TargetPlatform.android) return;
    try {
      _widgetClicks = HomeWidget.widgetClicked.listen(
        _openFromWidget,
        onError: (_) {},
      );
      HomeWidget.initiallyLaunchedFromHomeWidget()
          .then(_openFromWidget)
          .catchError((_) {});
      // En iPhone el enlace prezhome:// también lo puede recoger app_links
      // antes que home_widget: se escuchan los dos y se abre una sola vez.
      if (ios) {
        _widgetLinks = AppLinks().uriLinkStream.listen(
          _openFromWidget,
          onError: (_) {},
        );
      }
    } catch (_) {
      // Web, tests o sin el plugin: no hay widgets.
    }
  }

  void _openFromWidget(Uri? uri) {
    if (uri == null || uri.scheme != 'prezhome') return;
    final now = DateTime.now();
    if ('$uri' == _lastWidgetLink &&
        now.difference(_lastWidgetLinkAt) < const Duration(seconds: 2)) {
      return;
    }
    _lastWidgetLink = '$uri';
    _lastWidgetLinkAt = now;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      switch (uri.host) {
        case 'compra':
          _goToShopping();
        case 'apuntar':
          goToTab(_indexOf(TabId.inicio));
          _openGlobalCapture();
        case 'ticket':
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const ScanTicketScreen()));
        default:
          goToTab(_indexOf(TabId.inicio));
      }
    });
  }

  @override
  void dispose() {
    _widgetClicks?.cancel();
    _widgetLinks?.cancel();
    Reminders.opened.removeListener(_openReminder);
    if (identical(MainShell.current, this)) MainShell.current = null;
    super.dispose();
  }

  /// Carga best-effort las sugerencias de caducidad del Asistente Proactivo.
  ///
  /// Lee el inventario desde la CACHÉ local (instantáneo, offline-first del
  /// Paso 7), lo mapea a [ProactiveStockItem] (isFood = comida y no especia,
  /// que no caducan de forma relevante) y llama al motor puro
  /// [buildExpiringSuggestions]. Refresca en segundo plano sin bloquear. Si
  /// algo falla, simplemente no se muestra el banner.
  Future<void> _loadSuggestions() async {
    try {
      if (await _settings.read(_dismissKey) == _today) {
        _suggestionsDismissed = true;
        return;
      }
    } catch (_) {}
    final repo = OfflineProvider.instance.inventory;
    try {
      final rows = await repo.readCached();
      _applySuggestionsFromRows(rows);
      // Refresco best-effort: si hay red, actualizamos con el estado remoto.
      repo.refreshFromRemote().then(_applySuggestionsFromRows).catchError((_) {
        // Sin red: nos quedamos con lo calculado desde la caché.
      });
    } catch (_) {
      // Sin caché todavía: no mostramos banner.
    }
  }

  /// Mapea filas crudas del inventario a sugerencias de caducidad y las guarda
  /// en estado. setState con cuerpo de bloque (nunca arrow con Future).
  void _applySuggestionsFromRows(List<Map<String, dynamic>> rows) {
    final stock = rows.map((row) {
      final item = InventoryItem.fromMap(row);
      return ProactiveStockItem(
        name: item.name,
        daysUntilExpiry: item.daysUntilExpiry,
        isFood: item.itemType == 'comida' && item.category != 'Especias',
      );
    }).toList();
    final suggestions = buildExpiringSuggestions(stock);
    if (!mounted) return;
    setState(() {
      _suggestions = suggestions;
    });
  }

  /// Carga las preferencias del hogar (profiles.dashboard_prefs) para el
  /// usuario actual y reconstruye la navegación. Mismo patrón tolerante que
  /// HomeTab._loadPrefs: si no hay fila o es ilegible, se usan los defaults.
  Future<void> _loadPrefs() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      // Primero, si hay respuestas del cuestionario inicial sin aplicar (recién
      // creada la cuenta y el hogar), se guardan en el perfil.
      final applied = await OnboardingApplier.applyIfPending(_client);
      if (applied) _homeKey.currentState?.refreshActiveView();
      if (applied && OnboardingApplier.weekBuilt && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l.shWeekReady),
            action: SnackBarAction(
              label: context.l.view,
              onPressed: () => goToTab(_indexOf(TabId.comidas)),
            ),
          ),
        );
      }
      final row = await _client
          .from('profiles')
          .select('dashboard_prefs')
          .eq('id', user.id)
          .maybeSingle();
      final raw = row?['dashboard_prefs'];
      final prefs = raw is Map
          ? DashboardPrefs.fromJson(Map<String, dynamic>.from(raw))
          : DashboardPrefs.defaults();
      if (mounted) {
        setState(() {
          _prefs = prefs;
          _rebuildTabs();
        });
      }
    } catch (e) {
      debugPrint('MainShell._loadPrefs error: $e');
    }
    _maybeStartTour();
  }

  // Minitour: paradas que se enseñan y por cuál va (null = sin tour).
  List<({TabId tab, int sub, TourStop stop})>? _tour;
  int _tourAt = 0;
  bool _tourChecked = false;

  /// La primera vez, solo en cuentas nuevas (con «Primeros pasos»).
  Future<void> _maybeStartTour() async {
    if (_tourChecked || FirstSteps.state.value == null) return;
    _tourChecked = true;
    if (await AppTour.seen()) return;
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (mounted && _tour == null) startTour();
  }

  /// Empieza el minitour en Hoy. Lo usa también Ajustes > Ayuda.
  void startTour() {
    final l = context.l;
    final stops = [
      (
        tab: TabId.inicio,
        sub: 0,
        stop: TourStop(
          image: 'assets/images/hoy_manana.png',
          title: l.tourHoyTitle,
          body: l.tourHoyBody,
        ),
      ),
      (
        tab: TabId.comidas,
        sub: 0,
        stop: TourStop(
          image: 'assets/images/ilust_plan_semana.png',
          title: l.tourComidaTitle,
          body: l.tourComidaBody,
        ),
      ),
      (
        tab: TabId.compra,
        sub: 0,
        stop: TourStop(
          image: 'assets/images/onb_compra.png',
          title: l.tourListaTitle,
          body: l.tourListaBody,
        ),
      ),
      (
        tab: TabId.compra,
        sub: 1,
        stop: TourStop(
          image: 'assets/images/zona_nevera.png',
          title: l.tourEnCasaTitle,
          body: l.tourEnCasaBody,
        ),
      ),
      (
        tab: TabId.tareas,
        sub: 0,
        stop: TourStop(
          image: 'assets/images/reparto_semana.png',
          title: l.tourTareasTitle,
          body: l.tourTareasBody,
        ),
      ),
      (
        tab: TabId.inicio,
        sub: 0,
        stop: TourStop(
          image: 'assets/images/tic_escanear.png',
          title: l.tourMasTitle,
          body: l.tourMasBody,
        ),
      ),
      (
        tab: TabId.inicio,
        sub: 0,
        stop: TourStop(
          image: 'assets/images/onb_hogar.png',
          title: l.tourCasaTitle,
          body: l.tourCasaBody(
            l.tabLabel('tareas'),
            l.casaAddMore,
            l.settingsTitle,
            l.stSecHelp,
          ),
        ),
      ),
    ];
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _tour = stops;
      _tourAt = 0;
    });
    _showTourStop();
  }

  /// Lleva a la pestaña de la parada sin tachar «Primeros pasos» ni sacar
  /// las pistas de una frase (el tour ya lo explica).
  void _showTourStop() {
    final t = _tour![_tourAt];
    final i = _indexOf(t.tab);
    setState(() {
      _index = i;
      if (t.tab == TabId.compra) _compraInitialSubTab = t.sub;
    });
    if (t.tab == TabId.compra) {
      _compraKey.currentState?.showSubTab(t.sub);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _compraKey.currentState?.showSubTab(t.sub);
      });
    }
  }

  void _tourStep(int delta) {
    final tour = _tour;
    if (tour == null) return;
    final next = _tourAt + delta;
    if (next < 0) return;
    if (next >= tour.length) return _endTour();
    HapticFeedback.selectionClick();
    setState(() => _tourAt = next);
    _showTourStop();
  }

  /// Al acabar o saltar: no vuelve a salir solo, las pistas de pestaña ya
  /// no hacen falta y se vuelve a Hoy.
  void _endTour() {
    final tour = _tour;
    if (tour == null) return;
    setState(() {
      _tour = null;
      _index = _indexOf(TabId.inicio);
    });
    _compraInitialSubTab = 0;
    _compraKey.currentState?.showSubTab(0);
    AppTour.markSeen();
    for (final tab in {for (final t in tour) t.tab}) {
      FirstSteps.takeHint(tab.name);
    }
    _homeKey.currentState?.refreshActiveView();
  }

  /// Construye la lista ordenada de pestañas en un orden FIJO
  /// (Hoy, Comidas, Compra [Lista | En casa], Tareas). Páginas y destinos
  /// salen de aquí para no desincronizarse nunca.
  ///
  /// Nota Paso 5: cuando llegue batch_prep_timeline_screen, su entrada de
  /// navegación se añadirá aquí condicionada a
  /// _prefs.isModuleEnabled(HomeModule.batchCooking). El flag ya se persiste
  /// hoy aunque todavía no haya pieza visible que gobernar.
  static HandDrawnTab _drawnTab(TabId id) => switch (id) {
    TabId.inicio => HandDrawnTab.inicio,
    TabId.comidas => HandDrawnTab.comidas,
    TabId.compra => HandDrawnTab.compra,
    TabId.tareas => HandDrawnTab.tareas,
  };

  List<_TabDescriptor> _buildTabs() {
    return [for (final id in computeVisibleTabIds(_prefs)) _descriptorFor(id)];
  }

  /// Página + destino de cada pestaña por su identidad semántica. HomeTab
  /// conserva su key y el callback a Despensa calculado por identidad.
  _TabDescriptor _descriptorFor(TabId id) {
    switch (id) {
      case TabId.comidas:
        return _TabDescriptor(
          id: id,
          page: ComidasTab(key: _comidasKey, showDiary: _prefs.trackCalories),
          icon: Icons.restaurant_menu_outlined,
          selectedIcon: Icons.restaurant_menu,
        );
      case TabId.compra:
        return _TabDescriptor(
          id: id,
          page: CompraTab(key: _compraKey, initialSubTab: _compraInitialSubTab),
          icon: Icons.shopping_cart_outlined,
          selectedIcon: Icons.shopping_cart,
        );
      case TabId.inicio:
        return _TabDescriptor(
          id: id,
          page: HomeTab(
            key: _homeKey,
            onNavigateToDespensa: _goToDespensa,
            onNavigateToShopping: _goToShopping,
            onNavigateToTasks: () {
              final i = _indexOf(TabId.tareas);
              if (i >= 0) goToTab(i);
            },
            onNavigateToPlan: () => goToTab(_indexOf(TabId.comidas)),
          ),
          icon: Icons.home_outlined,
          selectedIcon: Icons.home_rounded,
        );
      case TabId.tareas:
        return _TabDescriptor(
          id: id,
          page: TasksScreen(
            tasksEnabled: _prefs.isModuleEnabled(HomeModule.tasks),
          ),
          icon: Icons.check_circle_outline,
          selectedIcon: Icons.check_circle,
        );
    }
  }

  /// Recomputa la lista de pestañas y CLAMPEA _index para que una pestaña que
  /// desaparece (p. ej. Tareas al desactivarse) no deje _index fuera de rango
  /// y haga crashear el IndexedStack. Debe llamarse dentro de un setState.
  void _rebuildTabs() {
    _tabs = _buildTabs();
    if (_index >= _tabs.length) {
      _index = _indexOf(TabId.inicio);
    }
  }

  /// Índice (posición en la lista construida) de una pestaña por su identidad
  /// semántica. Si la pestaña no está presente, cae en Inicio.
  int _indexOf(TabId id) {
    final i = _tabs.indexWhere((t) => t.id == id);
    if (i >= 0) return i;
    final home = _tabs.indexWhere((t) => t.id == TabId.inicio);
    return home >= 0 ? home : 0;
  }

  /// Deslizar rápido a la izquierda: siguiente pestaña; a la derecha: la
  /// anterior.
  void _onSwipeTabs(DragEndDetails d) {
    final v = d.primaryVelocity ?? 0;
    if (v.abs() < 500) return;
    final next = _index + (v < 0 ? 1 : -1);
    if (next < 0 || next >= _tabs.length) return;
    _onDestinationSelected(next);
  }

  /// Pasa a la pestaña de al lado (+1 / -1). Lo usa Comida cuando se desliza
  /// más allá de su primera o última sub-pestaña.
  void stepTab(int delta) {
    final next = _index + delta;
    if (next < 0 || next >= _tabs.length) return;
    _onDestinationSelected(next);
  }

  void _onDestinationSelected(int i) {
    setState(() => _index = i);
    _arrived(i);
    // Al volver a Inicio, refrescar la vista activa para reflejar cambios
    // (p. ej. un plan recién generado) sin recargar toda la app. El índice de
    // Inicio se calcula por identidad, nunca se hardcodea.
    if (i == _indexOf(TabId.inicio)) {
      _homeKey.currentState?.refreshActiveView();
    }
  }

  /// Cambia la pestaña activa. Lo usan las tarjetas de Inicio que son una vista
  /// de estado de otra sección (p. ej. 'Caducidades' lleva a Despensa) para
  /// aterrizar donde esa función vive de verdad, en lugar de abrir una copia
  /// suelta a pantalla completa.
  void goToTab(int index) {
    if (index < 0 || index >= _tabs.length) return;
    setState(() => _index = index);
    _arrived(index);
  }

  /// Primeros pasos: entrar en Comida o Compra tacha su paso. Sin avisos
  /// por pestaña: la ayuda del primer uso es el minitour y Primeros pasos.
  void _arrived(int index) {
    final id = _tabs[index].id;
    if (id == TabId.comidas) FirstSteps.mark(FirstStep.plan);
    if (id == TabId.compra) {
      // Por el atajo de "En casa" no cuenta como haber visto la lista.
      final sub = _compraInitialSubTab == 1
          ? 1
          : _compraKey.currentState?.currentSubTab ?? 0;
      FirstSteps.mark(sub == 0 ? FirstStep.list : FirstStep.pantry);
    }
  }

  /// Atajos públicos para el buscador general.
  void openShopping() => _goToShopping();
  void openPantry() => _goToDespensa();
  void openTab(TabId id) => goToTab(_indexOf(id));

  /// Lleva a Compra > En casa (donde vive el inventario del hogar).
  void _goToDespensa() {
    _compraInitialSubTab = 1;
    goToTab(_indexOf(TabId.compra));
    _compraKey.currentState?.showSubTab(1);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _compraKey.currentState?.showSubTab(1);
    });
  }

  /// Lleva a Compra > Lista.
  void _goToShopping() {
    _compraInitialSubTab = 0;
    goToTab(_indexOf(TabId.compra));
    _compraKey.currentState?.showSubTab(0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _compraKey.currentState?.showSubTab(0);
    });
  }

  /// Abre la hoja de captura rápida con el destino sugerido según la pestaña.
  Future<void> _openGlobalCapture() async {
    final current = _tabs[_index].id;
    final target = switch (current) {
      TabId.tareas => CaptureTarget.task,
      TabId.compra when _compraKey.currentState?.currentSubTab == 1 =>
        CaptureTarget.pantry,
      TabId.compra => CaptureTarget.shopping,
      // En Hoy y Comida, apuntar sin decidir todavía qué es.
      _ => CaptureTarget.note,
    };
    if (await showQuickCapture(
          context,
          initialTarget: target,
          allowTasks: _prefs.isModuleEnabled(HomeModule.tasks),
        ) &&
        mounted) {
      _homeKey.currentState?.refreshActiveView();
    }
  }

  /// Refresca la vista activa de la pestaña Inicio. Lo usa HomeSessionScreen
  /// tras cerrarse el cuestionario/wizard, para que el dashboard refleje el
  /// objetivo de calorias recien calculado sin tener que cambiar de pestana.
  ///
  /// Propagación de módulos: el wizard puede cambiar los módulos activados, lo
  /// que altera qué pestañas son visibles. Como el wizard retorna al shell
  /// pasando por este punto, aquí recargamos _prefs y reconstruimos la
  /// navegación. Una app ya en marcha vuelve a leer las prefs en la siguiente
  /// recarga del shell (p. ej. al refrescar Inicio).
  void refreshHome() {
    _loadPrefs();
    _homeKey.currentState?.refreshActiveView();
  }

  /// Recarga las prefs y reconstruye la barra de navegación. Público para que
  /// un flujo externo (onboarding/wizard) pueda forzar que el shell refleje un
  /// cambio de módulos sin recrear MainShell.
  void reloadModules() {
    _loadPrefs();
    _homeKey.currentState?.refreshActiveView();
  }

  /// Oculta el aviso de caducidad hasta mañana.
  void _dismissSuggestions() {
    setState(() => _suggestionsDismissed = true);
    _settings.write(_dismissKey, _today).catchError((_) {});
  }

  /// Acción del aviso: ideas de recetas con lo que hay en casa (lo que caduca
  /// antes va primero, ver pantryNamesForIdeas).
  void _onSuggestionsAction() {
    _dismissSuggestions();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const DiscoverRecipesScreen(pantryMode: true),
      ),
    );
  }

  /// Al tocar un aviso del móvil, abre la pestaña de lo que avisa.
  void _openReminder() {
    final kind = Reminders.opened.value;
    if (kind == null) return;
    Reminders.opened.value = null;
    if (kind == 'notes') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => InboxScreen(
              allowTasks: _prefs.isModuleEnabled(HomeModule.tasks),
            ),
          ),
        );
      });
      return;
    }
    if (kind == 'expiry' || kind == 'meds') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _goToDespensa();
      });
      return;
    }
    final tab = switch (kind) {
      'tasks' => TabId.tareas,
      'kitchen' => TabId.comidas,
      'shopping' => TabId.compra,
      _ => TabId.inicio,
    };
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) goToTab(_indexOf(tab));
    });
  }

  @override
  Widget build(BuildContext context) {
    _opened.add(_tabs[_index].id);
    // Solo en Comida, donde se decide qué cocinar: en Inicio y Despensa ya
    // se ve lo que caduca, y en el resto tapaba la pantalla sin venir a cuento.
    final showBanner =
        _suggestions.isNotEmpty &&
        !_suggestionsDismissed &&
        _index == _indexOf(TabId.comidas);
    // Ordenador (web): menú lateral y contenido centrado en vez de la barra
    // inferior de móvil.
    // Solo en pantallas grandes de verdad: un móvil en horizontal también
    // pasa de 900 de ancho y no debe cambiar a menú lateral (rompía la
    // pantalla y, al girar, se perdía lo que se estaba escribiendo).
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 900 && size.shortestSide >= 600;
    final navItems = [
      for (final t in _tabs)
        FloatingNavItem(
          icon: t.icon,
          selectedIcon: t.selectedIcon,
          label: context.l.tabLabel(t.id.name),
          // Cocina cálida: iconos con el trazo a mano de las ilustraciones.
          iconBuilder: AppColors.warm && !AppColors.sober
              ? (color, size, selected) => HandDrawnTabIcon(
                  tab: _drawnTab(t.id),
                  color: color,
                  size: size,
                  selected: selected,
                )
              : null,
        ),
    ];
    // Avisos ARRIBA (servidor caído / incidencia y Asistente Proactivo) +
    // IndexedStack abajo. El IndexedStack conserva su index y children
    // intactos; la barra de navegación no se toca.
    final body = ListenableBuilder(
      listenable: Listenable.merge([
        ConnectionStatus.instance.online,
        ConnectionStatus.instance.notice,
      ]),
      builder: (context, _) {
        final online = ConnectionStatus.instance.online.value;
        final notice = ConnectionStatus.instance.notice.value;
        final showStatus = !online || notice != null;
        final showTop = showStatus || showBanner;
        return Column(
          children: [
            if (showTop)
              // SafeArea(bottom:false) para que los avisos no se metan bajo
              // la barra de estado del dispositivo (notch/isla). La parte
              // inferior la gestiona la bottomNavigationBar.
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    if (showStatus)
                      OfflineBanner(online: online, notice: notice),
                    if (showBanner)
                      ProactiveSuggestionsBanner(
                        suggestions: _suggestions,
                        onAction: _onSuggestionsAction,
                        onDismiss: _dismissSuggestions,
                      ),
                  ],
                ),
              ),
            Expanded(
              // Con avisos arriba, la barra de estado ya está cubierta: las
              // pestañas no deben volver a dejar su hueco.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: showTop,
                // Deslizar a los lados cambia de pestaña. Lo que ya se desliza
                // por dentro (filas, pestañas de Comida) tiene preferencia.
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onHorizontalDragEnd: wide ? null : _onSwipeTabs,
                  child: IndexedStack(
                    index: _index,
                    children: [
                      for (var i = 0; i < _tabs.length; i++)
                        // Cada pestaña se construye la primera vez que se abre
                        // (no todas a la vez al arrancar) y, ya abierta, se
                        // conserva viva; las ocultas no animan (TickerMode).
                        TickerMode(
                          enabled: i == _index,
                          child: _opened.contains(_tabs[i].id)
                              ? FadeInOnActivate(
                                  active: i == _index,
                                  child: SectionScope.wrap(
                                    context,
                                    section: sectionOfTab(_tabs[i].id),
                                    child: _tabs[i].page,
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
    final tour = _tour;
    final tourLayer = tour == null
        ? null
        : Positioned.fill(
            child: AppTourLayer(
              stops: [for (final t in tour) t.stop],
              index: _tourAt,
              onNext: () => _tourStep(1),
              onBack: () => _tourStep(-1),
              onSkip: _endTour,
            ),
          );
    final overlayStyle = AppColors.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;
    if (wide) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle,
        child: Scaffold(
          backgroundColor: AppColors.cream,
          body: Row(
            children: [
              _SideNav(
                items: navItems,
                enabled: tour == null,
                selectedIndex: _index,
                onSelected: _onDestinationSelected,
                onQuickAdd: _openGlobalCapture,
              ),
              Expanded(
                child: Stack(
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 860),
                        child: body,
                      ),
                    ),
                    ?tourLayer,
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    final darkBar = AppColors.warm && !AppColors.dark;
    // La pestaña elegida se pinta con el color de su sección.
    final sec = SectionColors.of(sectionOfTab(_tabs[_index].id));
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: tourLayer == null ? body : Stack(children: [body, tourLayer]),
        // Barra flotante compartida (packages/prez_ui): 4 pestañas + botón "+"
        // global con el borde y sombra del estilo táctil.
        bottomNavigationBar: SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          // Durante el tour la barra solo enseña dónde está cada cosa.
          child: IgnorePointer(
            ignoring: tour != null,
            child: FloatingNavBar(
              items: navItems,
              selectedIndex: _index,
              onSelected: _onDestinationSelected,
              action: FloatingNavAction(
                icon: Icons.add_rounded,
                tooltip: context.l.captureTitle,
                onPressed: _openGlobalCapture,
              ),
              // Cocina cálida: barra oscura de tinta y "+" dorado.
              backgroundColor: darkBar ? AppColors.ink : AppColors.card,
              border: darkBar
                  ? null
                  : Border.all(color: AppColors.cardEdge, width: 1),
              indicatorColor: sec.navFill,
              selectedColor: sec.onNavFill,
              unselectedColor: darkBar
                  ? const Color(0xFFB9AC9C)
                  : AppColors.inkMuted,
              actionColor: darkBar ? AppColors.gold : AppColors.terracotta,
              actionForegroundColor: darkBar
                  ? AppColors.onBrand
                  : AppColors.onTerracotta,
              shadow: darkBar ? AppElevation.level1 : AppElevation.level2,
              duration: AppMotion.slow,
              curve: AppMotion.springCurve(AppMotion.fluidDefault),
            ),
          ),
        ),
      ),
    );
  }
}

/// Menú lateral de la versión de ordenador: logo arriba y las mismas
/// pestañas que la barra inferior del móvil.
class _SideNav extends StatelessWidget {
  const _SideNav({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    required this.onQuickAdd,
    this.enabled = true,
  });

  final bool enabled;
  final List<FloatingNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onQuickAdd;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !enabled,
      child: Container(
        width: 232,
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border(right: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          right: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/brand/app_icon.png',
                        width: 40,
                        height: 40,
                        cacheWidth: 120,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'PrezHome',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                for (var i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _SideNavTile(
                      item: items[i],
                      selected: i == selectedIndex,
                      onTap: () => onSelected(i),
                    ),
                  ),
                const Spacer(),
                TactileButton(
                  label: context.l.captureTitle,
                  icon: Icons.add_rounded,
                  onPressed: onQuickAdd,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SideNavTile extends StatelessWidget {
  const _SideNavTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final FloatingNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.inkMuted;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.wood : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                item.iconBuilder?.call(color, 24, selected) ??
                    Icon(
                      selected ? item.selectedIcon ?? item.icon : item.icon,
                      color: color,
                    ),
                const SizedBox(width: 14),
                Text(
                  item.label,
                  style: TextStyle(
                    color: color,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
