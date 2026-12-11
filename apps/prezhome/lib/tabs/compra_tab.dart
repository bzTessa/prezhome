import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../inventory_screen.dart';
import '../l10n/l10n.dart';
import '../services/first_steps.dart';
import '../services/push.dart';
import '../shopping_list_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/animations/app_transitions.dart';
import '../widgets/segmented_pill.dart';
import '../widgets/warm_tab_header.dart';

/// Pestaña "Compra": agrupa todo lo que entra y sale de casa en dos sub-vistas
/// ("Lista" y "En casa"), sin competir con el deslizamiento de filas ni del
/// shell principal.
class CompraTab extends StatefulWidget {
  const CompraTab({super.key, this.initialSubTab = 0});

  final int initialSubTab;

  @override
  State<CompraTab> createState() => CompraTabState();
}

class CompraTabState extends State<CompraTab> {
  late int _subTab = widget.initialSubTab.clamp(0, 1);
  final Set<int> _opened = {};
  bool _sending = false;
  int _memberCount = 1;

  /// "Voy al súper": avisa a los demás de casa para que añadan lo que falte.
  Future<void> _shoppingRun() async {
    setState(() => _sending = true);
    final r = await Push.shoppingRun(Supabase.instance.client);
    if (!mounted) return;
    setState(() => _sending = false);
    final l = context.l;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(switch (r) {
            PushResult.sent => l.pushShopSent,
            PushResult.nobody => l.pushShopNobody,
            PushResult.notConfigured => l.pushNotReady,
            PushResult.failed => l.pushShopFailed,
          }),
        ),
      );
  }

  int get currentSubTab => _subTab;

  @override
  void initState() {
    super.initState();
    unawaited(_loadMemberCount());
    // Montar "En casa" por primera vez costaba ~110 ms al tocarlo (un tirón
    // visible). Se prepara oculto un par de segundos después de abrir Compra,
    // cuando nadie está tocando nada, y al cambiar ya está listo.
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted || _opened.containsAll(const {0, 1})) return;
      setState(() => _opened.addAll(const {0, 1}));
    });
  }

  /// El botón "Voy al súper" solo tiene sentido si hay más gente con cuenta
  /// en casa; si vives sola, se oculta para no añadir ruido.
  Future<void> _loadMemberCount() async {
    try {
      final client = Supabase.instance.client;
      final uid = client.auth.currentUser?.id;
      if (uid == null) return;
      final profile = await client
          .from('profiles')
          .select('home_id')
          .eq('id', uid)
          .maybeSingle();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null || homeId.isEmpty) return;
      final members = await client
          .from('home_members')
          .select('user_id')
          .eq('home_id', homeId);
      if (!mounted) return;
      setState(() => _memberCount = (members as List).length);
    } catch (_) {
      // Sin sesión o en tests sin Supabase: se asume 1 persona.
    }
  }

  @override
  void didUpdateWidget(CompraTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSubTab != widget.initialSubTab) {
      showSubTab(widget.initialSubTab);
    }
  }

  /// Cambia entre "Lista" (0) y "En casa" (1).
  void showSubTab(int index) {
    final next = index.clamp(0, 1);
    FirstSteps.mark(next == 0 ? FirstStep.list : FirstStep.pantry);
    if (next == _subTab && _opened.contains(next)) return;
    setState(() {
      _subTab = next;
      _opened.add(next);
    });
  }

  @override
  Widget build(BuildContext context) {
    _opened.add(_subTab);
    return ColoredBox(
      color: AppColors.cream,
      child: Column(
        children: [
          WarmTabHeader(
            title: context.l.tabLabel('compra'),
            icon: Icons.shopping_cart_rounded,
            // En "En casa" ya hay buscador propio: ocultamos la lupa global.
            showSearch: _subTab != 1,
            trailing: _memberCount > 1 && _subTab == 0
                ? Tooltip(
                    message: context.l.pushShopAction,
                    child: Material(
                      color: AppColors.card,
                      shape: CircleBorder(
                        side: BorderSide(color: AppColors.cardEdge),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _sending ? null : _shoppingRun,
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Icon(
                            Icons.campaign_outlined,
                            color: AppColors.ink,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
                  )
                : null,
            bottom: SegmentedPill(
              labels: [context.l.compraSubList, context.l.compraSubHome],
              selected: _subTab,
              onChanged: showSubTab,
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _subTab,
              children: [
                TickerMode(
                  enabled: _subTab == 0,
                  child: _opened.contains(0)
                      ? FadeInOnActivate(
                          active: _subTab == 0,
                          child: const ShoppingListScreen(embedded: true),
                        )
                      : const SizedBox.shrink(),
                ),
                TickerMode(
                  enabled: _subTab == 1,
                  child: _opened.contains(1)
                      ? FadeInOnActivate(
                          active: _subTab == 1,
                          child: const InventoryScreen(embedded: true),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
