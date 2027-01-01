import 'services/home_members.dart';
import 'widgets/error_view.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'utils/money.dart';

import 'economy_screen.dart';
import 'product_stats_screen.dart';
import 'scan_ticket_screen.dart';
import 'services/fun_stats.dart';
import 'services/month_wins.dart';
import 'services/spend_forecast.dart';
import 'services/home_people.dart';
import 'models/inventory_item.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'utils/ticket_date.dart';
import 'widgets/animations/animated_counter.dart';
import 'widgets/animations/staggered_entrance.dart';
import 'widgets/food_category_icon.dart';
import 'widgets/list_skeleton.dart';
import 'widgets/month_wins_card.dart';
import 'widgets/segmented_pill.dart';
import 'widgets/stats/fun_sections.dart';
import 'widgets/stats/stat_charts.dart';
import 'l10n/l10n.dart';
import 'widgets/cat_glow.dart';

/// "Tus datos": gráficas de gasto (con previsión), compra, despensa, comidas
/// y tareas del hogar en una sola pantalla.
class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsData {
  final double budget;

  /// Gasto de los últimos 6 meses; el último es el mes en curso.
  final List<(String, double)> months;
  final double forecast;
  final List<(String, double)> byCategory;
  final List<(String, double)> topProducts;
  final List<(String, double)> pantryByZone;
  final int expired, expiringSoon, fresh;

  /// Comidas en casa por semana (las 4 últimas, la actual al final).
  final List<(String, double)> mealsByWeek;
  final int mealsOut;
  final List<(String, double)> tasksByPerson;
  final List<(String, double)> tasksByWeek;
  final MonthWins wins;
  final FunStats fun;

  _StatsData({
    this.fun = const FunStats(),
    required this.budget,
    required this.months,
    required this.forecast,
    required this.byCategory,
    required this.topProducts,
    required this.pantryByZone,
    required this.expired,
    required this.expiringSoon,
    required this.fresh,
    required this.mealsByWeek,
    required this.mealsOut,
    required this.tasksByPerson,
    required this.tasksByWeek,
    this.wins = const MonthWins(),
  });

  double get spent => months.last.$2;
}

String _day(DateTime d) => d.toIso8601String().split('T').first;

DateTime _weekStart(DateTime d) =>
    DateTime(d.year, d.month, d.day - (d.weekday - 1));

String _cap(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1).toLowerCase();

/// Mayores primero, y el resto junto en "Otros" para no pasar de [max] filas.
List<(String, double)> _top(Map<String, double> m, int max, String others) {
  final list = m.entries.map((e) => (e.key, e.value)).toList()
    ..sort((a, b) => b.$2.compareTo(a.$2));
  if (list.length <= max) return list;
  final rest = list.skip(max - 1).fold<double>(0, (a, e) => a + e.$2);
  return [...list.take(max - 1), (others, rest)];
}

class _StatsScreenState extends State<StatsScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<_StatsData?> _future = _load();

  void _reload() => setState(() => _future = _load());

  Future<_StatsData?> _load() async {
    final l = context.l;
    final user = _client.auth.currentUser;
    if (user == null) return null;
    final profile = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .maybeSingle();
    final homeId = profile?['home_id'] as String?;
    if (homeId == null) return null;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monthStart = DateTime(now.year, now.month);
    final sixAgo = DateTime(now.year, now.month - 5);
    final weeks = [
      for (int i = 3; i >= 0; i--)
        _weekStart(today).subtract(Duration(days: 7 * i)),
    ];
    final since = weeks.first.isBefore(monthStart) ? weeks.first : monthStart;

    final winsFuture = MonthWins.load(_client, now: now);
    final funFuture = FunStats.load(_client, homeId, now: now);
    final results = await Future.wait<dynamic>([
      _client
          .from('budgets')
          .select('monthly_amount')
          .eq('home_id', homeId)
          .maybeSingle(),
      _client
          .from('tickets')
          .select('total_amount, purchased_at, created_at')
          .eq('home_id', homeId)
          .or(ticketRangeFilter(sixAgo, DateTime(now.year, now.month + 1))),
      _client
          .from('ticket_items')
          .select(
            'name, category, total_price, created_at, tickets(purchased_at)',
          )
          .eq('home_id', homeId)
          .gte('created_at', _day(today.subtract(const Duration(days: 90)))),
      _client.from('inventory_items').select().eq('home_id', homeId),
      _client
          .from('meal_plan_entries')
          .select('plan_date, skipped')
          .eq('home_id', homeId)
          .gte('plan_date', _day(weeks.first))
          .lte('plan_date', _day(today)),
      _client
          .from('task_points')
          .select('user_id, points, created_at')
          .eq('home_id', homeId)
          .gt('points', 0)
          .gte('created_at', _day(since)),
      homeMemberRows(_client, homeId),
    ]);

    final budget =
        ((results[0] as Map?)?['monthly_amount'] as num?)?.toDouble() ?? 0;

    // Gasto por mes (misma regla que Gastos y tickets: por fecha de compra).
    final byMonth = <String, double>{};
    for (final t in (results[1] as List)) {
      final d = ticketDate(t as Map);
      if (d == null) continue;
      final k = '${d.year}-${d.month}';
      byMonth[k] =
          (byMonth[k] ?? 0) + ((t['total_amount'] as num?)?.toDouble() ?? 0);
    }
    final months = <(String, double)>[];
    for (int i = 5; i >= 0; i--) {
      final m = DateTime(now.year, now.month - i);
      months.add((
        DateFormat.MMM().format(m),
        byMonth['${m.year}-${m.month}'] ?? 0.0,
      ));
    }
    final forecast = forecastMonthSpend(
      spentSoFar: months.last.$2,
      today: today,
      // Los 3 meses anteriores al actual.
      previousMonths: [for (int i = 2; i <= 4; i++) months[i].$2],
    );

    // En qué se gasta este mes y qué se compra más (90 días).
    final byCategory = <String, double>{};
    final productCount = <String, double>{};
    for (final it in (results[2] as List)) {
      final name = _cap((it['name'] as String?)?.trim() ?? '');
      if (name.isNotEmpty) productCount[name] = (productCount[name] ?? 0) + 1;
      final d = ticketDate({...?(it['tickets'] as Map?), ...it as Map});
      if (d == null || d.isBefore(monthStart)) continue;
      final raw = (it['category'] as String?)?.trim() ?? '';
      // Los tickets antiguos guardaban la clave ("lacteos"); los nuevos, el nombre.
      final cat = raw.isEmpty
          ? l.stNoCategory
          : FoodCategory.values
                    .where((c) => c.name == raw)
                    .firstOrNull
                    ?.label ??
                _cap(raw);
      byCategory[cat] =
          (byCategory[cat] ?? 0) +
          ((it['total_price'] as num?)?.toDouble() ?? 0);
    }

    // Despensa: por zona y estado de caducidad.
    final byZone = <String, double>{};
    var expired = 0, soon = 0, fresh = 0;
    // Misma regla que En casa y Hoy: solo comida, y el congelador cuenta por
    // su consumo preferente (antes un congelado pasado salía «en fecha»).
    for (final m in (results[3] as List)) {
      final it = InventoryItem.fromMap(Map<String, dynamic>.from(m as Map));
      byZone[it.category] = (byZone[it.category] ?? 0) + 1;
      if (it.itemType != 'comida') continue;
      switch (it.expiryStatus) {
        case ExpiryStatus.caducado:
          expired++;
        case ExpiryStatus.pronto:
          soon++;
        case ExpiryStatus.fresco:
        case ExpiryStatus.sinFecha:
          fresh++;
      }
    }

    String weekLabel(int w) =>
        w == 3 ? l.stThisWeek : DateFormat.Md().format(weeks[w]);

    // Comidas en casa por semana y comidas fuera.
    final mealsPerWeek = List<double>.filled(4, 0);
    var mealsOut = 0;
    for (final e in (results[4] as List)) {
      final d = DateTime.tryParse(e['plan_date'] as String? ?? '');
      if (d == null) continue;
      if (e['skipped'] == true) {
        mealsOut++;
        continue;
      }
      final idx = weeks.lastIndexWhere((w) => !d.isBefore(w));
      if (idx >= 0) mealsPerWeek[idx]++;
    }

    // Tareas hechas: por persona este mes y por semana.
    final names = <String, String>{};
    for (final p in (results[6] as List)) {
      final full = (p['full_name'] as String?)?.trim() ?? '';
      names[p['id'] as String] = full.isEmpty
          ? appL10n.rdMember
          : full.split(' ')[0];
    }
    names.addAll(await HomePeople(_client).load(homeId));
    final byPerson = <String, double>{};
    final tasksPerWeek = List<double>.filled(4, 0);
    for (final r in (results[5] as List)) {
      final d = DateTime.tryParse(r['created_at'] as String? ?? '')?.toLocal();
      if (d == null) continue;
      if (!d.isBefore(monthStart)) {
        final who = names[r['user_id']] ?? appL10n.rdMember;
        byPerson[who] = (byPerson[who] ?? 0) + 1;
      }
      final idx = weeks.lastIndexWhere((w) => !d.isBefore(w));
      if (idx >= 0) tasksPerWeek[idx]++;
    }

    return _StatsData(
      wins: await winsFuture,
      fun: await funFuture,
      budget: budget,
      months: months,
      forecast: forecast,
      byCategory: _top(byCategory, 6, l.stOthers),
      topProducts: _top(productCount, 7, l.stOthers).take(6).toList(),
      pantryByZone: _top(byZone, 7, l.stOthers),
      expired: expired,
      expiringSoon: soon,
      fresh: fresh,
      mealsByWeek: [
        for (int w = 0; w < 4; w++) (weekLabel(w), mealsPerWeek[w]),
      ],
      mealsOut: mealsOut,
      tasksByPerson: _top(byPerson, 6, l.stOthers),
      tasksByWeek: [
        for (int w = 0; w < 4; w++) (weekLabel(w), tasksPerWeek[w]),
      ],
    );
  }

  Future<void> _scan() async {
    HapticFeedback.selectionClick();
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ScanTicketScreen()));
    if (mounted) _reload();
  }

  Future<void> _openTickets() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const EconomyScreen(showPoints: false)),
    );
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.stTitle)),
      body: FutureBuilder<_StatsData?>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const ListSkeleton(rows: 4, leading: false);
          }
          if (snap.hasError) {
            return ErrorView(error: snap.error);
          }
          final d = snap.data;
          if (d == null) {
            return Center(child: Text(context.l.planNoHome));
          }
          final sections = AppColors.warm ? _tabSections(d) : _sections(d);
          return RefreshIndicator(
            color: AppColors.terracotta,
            onRefresh: () async => _reload(),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xxxl * 2,
              ),
              itemCount: sections.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (_, i) => StaggeredEntrance(
                key: ValueKey('$_tab-$i'),
                index: i,
                child: sections[i],
              ),
            ),
          );
        },
      ),
    );
  }

  int _tab = 0;

  /// Estilo cálido: lo mismo que [_sections], repartido en cuatro pestañas.
  List<Widget> _tabSections(_StatsData d) {
    final l = context.l;
    final all = _sections(d);
    final heads = [
      for (final (i, w) in all.indexed)
        if (w is StatSectionHeader && w.image != null) i,
      all.length,
    ];
    final note = (all[heads[3]] as StatSectionHeader).note;
    return [
      SegmentedPill(
        labels: [l.stTabMoney, l.stTabKitchen, l.fsSecHome, l.fsSecYou],
        selected: _tab,
        onChanged: (i) => setState(() => _tab = i),
      ),
      if (_tab == 0) _spendHero(d),
      if (_tab == 2 && !d.wins.isEmpty) MonthWinsCard(wins: d.wins),
      ...all.sublist(heads[_tab] + 1, heads[_tab + 1]),
      ?FunSections(context, d.fun).facts(only: _tab),
      if (_tab == 3 && note != null)
        Text(note, textAlign: TextAlign.center, style: AppTextStyles.bodyMuted),
    ];
  }

  List<Widget> _sections(_StatsData d) {
    final f = FunSections(context, d.fun);
    final l = context.l;
    return [
      _spendHero(d),
      if (!d.wins.isEmpty) MonthWinsCard(wins: d.wins),
      ?f.facts(),
      StatSectionHeader(l.fsSecMoney, image: 'assets/images/dat_dinero.png'),
      _card(
        title: context.l.stSpendByMonth,
        icon: Icons.bar_chart_rounded,
        accent: (AppColors.terracottaBg, AppColors.terracottaText),
        footer: d.spent > 0 ? context.l.stForecastFooter : null,
        child: d.months.every((m) => m.$2 == 0)
            ? _noData(context.l.stNoSpend)
            : ColumnChart(
                values: d.months,
                color: AppColors.terracotta,
                euros: true,
                lastGhost: d.forecast,
                guide: d.budget > 0 ? d.budget : null,
              ),
      ),
      _card(
        title: context.l.stWhereSpend,
        icon: Icons.donut_small_outlined,
        accent: (AppColors.terracottaBg, AppColors.terracottaText),
        child: d.byCategory.isEmpty
            ? _noData(
                context.l.stNoTicketsMonth,
                image: 'assets/images/vacio_gastos.png',
              )
            : BarList(
                items: d.byCategory,
                color: AppColors.terracotta,
                euros: true,
              ),
      ),
      ?f.byStore(),
      ?f.shopDays(),
      ?f.prices(),
      ?f.cheaper(),
      _card(
        title: context.l.stTopProducts,
        icon: Icons.shopping_basket_outlined,
        accent: (AppColors.sageBg, AppColors.sage),
        footer: context.l.stTopProductsFooter,
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ProductStatsScreen())),
        child: d.topProducts.isEmpty
            ? _noData(context.l.stTopProductsEmpty)
            : BarList(items: d.topProducts, color: AppColors.sage),
      ),
      ?f.boughtThisMonth(),
      StatSectionHeader(l.fsSecKitchen, image: 'assets/images/dat_cocina.png'),
      f.topRecipes(),
      _card(
        title: context.l.stMealsHome,
        icon: Icons.restaurant_menu_rounded,
        accent: (AppColors.terracottaBg, AppColors.terracotta),
        footer: d.mealsOut > 0
            ? context.l.stMealsOut(d.mealsOut)
            : context.l.stPerWeek,
        child: d.mealsByWeek.every((w) => w.$2 == 0)
            ? _noData(context.l.stMealsEmpty)
            : ColumnChart(values: d.mealsByWeek, color: AppColors.terracotta),
      ),
      _card(
        title: context.l.stPantry,
        icon: Icons.kitchen_outlined,
        accent: (AppColors.frostBg, AppColors.frost),
        child: Column(
          children: [
            _pantryStatus(d),
            if (d.pantryByZone.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              BarList(items: d.pantryByZone, color: statStore),
            ],
          ],
        ),
      ),
      ?f.waste(),
      StatSectionHeader(l.fsSecHome, image: 'assets/images/dat_casa.png'),
      _card(
        title: context.l.stTasksDone,
        icon: Icons.check_circle_outline_rounded,
        accent: (AppColors.lilacBg, AppColors.lilac),
        footer: d.tasksByPerson.isEmpty
            ? context.l.stPerWeek
            : context.l.stTasksFooter,
        child: d.tasksByWeek.every((w) => w.$2 == 0)
            ? _noData(context.l.stTasksEmpty)
            : Column(
                children: [
                  ColumnChart(values: d.tasksByWeek, color: statHome),
                  if (d.tasksByPerson.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.lg),
                    BarList(items: d.tasksByPerson, color: statHome),
                  ],
                ],
              ),
      ),
      ?f.topTasks(),
      ?f.taskWhen(),
      StatSectionHeader(
        l.fsSecYou,
        note: l.fsSecYouNote,
        image: 'assets/images/dat_tu.png',
      ),
      f.activity(),
      ?f.kcal(),
      ?f.weight(),
    ];
  }

  /// Lo primero: cuánto llevas este mes, cuánto vas a gastar y el acceso a
  /// escanear un ticket.
  Widget _spendHero(_StatsData d) {
    final past = d.months.take(5).map((m) => m.$2).where((v) => v > 0);
    final avg = past.isEmpty ? 0.0 : past.reduce((a, b) => a + b) / past.length;
    final diff = avg > 0 ? (d.forecast - avg) / avg * 100 : null;
    final over = d.budget > 0 && d.forecast > d.budget;
    return Container(
      padding: AppColors.warm
          ? const EdgeInsets.symmetric(vertical: AppSpacing.md)
          : const EdgeInsets.all(AppSpacing.xl),
      decoration: AppColors.warm ? null : AppTheme.surfaceDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l.stSoFar, style: AppTextStyles.labelMuted),
                    const SizedBox(height: AppSpacing.xs),
                    AnimatedCounter(
                      value: d.spent,
                      formatter: (v) => money(v),
                      style: AppTextStyles.numeric(
                        AppFonts.serif(
                          fontSize: AppColors.warm ? 44 : 28,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              CatGlow(
                child: Image.asset(
                  'assets/images/dat_resumen.png',
                  width: 84,
                  height: 84,
                  cacheWidth: 252,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
          if (d.spent > 0 || avg > 0) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                if (!AppColors.warm) ...[
                  Icon(
                    Icons.trending_up_rounded,
                    size: 20,
                    color: over ? AppColors.expired : AppColors.terracottaText,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: context.l.stForecast),
                        TextSpan(
                          text: money(d.forecast, decimals: 0),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        if (diff != null && diff.abs() >= 5)
                          TextSpan(
                            text: diff > 0
                                ? context.l.stMoreThanAvg(diff.round())
                                : context.l.stLessThanAvg((-diff).round()),
                          ),
                      ],
                    ),
                    style: AppTextStyles.body,
                  ),
                ),
              ],
            ),
          ],
          if (d.budget > 0) ...[
            const SizedBox(height: AppSpacing.md),
            _BudgetBar(spent: d.spent, forecast: d.forecast, budget: d.budget),
          ],
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _scan,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.action,
                    foregroundColor: AppColors.onAction,
                  ),
                  icon: const Icon(Icons.document_scanner_outlined),
                  label: Text(context.l.ecoScan),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              OutlinedButton(
                onPressed: _openTickets,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: BorderSide(
                    color: AppColors.warm
                        ? AppColors.control
                        : AppColors.cardEdge,
                  ),
                ),
                child: Text(context.l.stTickets),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pantryStatus(_StatsData d) {
    if (AppColors.warm) {
      return Row(
        children: [
          StatNumber(
            value: '${d.expired}',
            label: context.l.stExpired,
            bg: AppColors.expiredBg,
          ),
          StatNumber(
            value: '${d.expiringSoon}',
            label: context.l.stExpiringSoon,
            bg: AppColors.soonBg,
          ),
          StatNumber(
            value: '${d.fresh}',
            label: context.l.stFresh,
            bg: AppColors.freshBg,
          ),
        ],
      );
    }
    Widget tile(String label, int n, IconData icon, Color bg, Color fg) =>
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: AppRadius.mdRadius,
            ),
            child: Column(
              children: [
                Icon(icon, color: fg, size: 20),
                const SizedBox(height: AppSpacing.xs),
                AnimatedCounter(
                  value: n.toDouble(),
                  formatter: (v) => '${v.round()}',
                  style: AppTextStyles.headline.copyWith(fontSize: 22),
                ),
                Text(label, style: AppTextStyles.labelMuted),
              ],
            ),
          ),
        );
    return Row(
      children: [
        tile(
          context.l.stExpired,
          d.expired,
          Icons.error_outline_rounded,
          AppColors.expiredBg,
          AppColors.expired,
        ),
        const SizedBox(width: AppSpacing.sm),
        tile(
          context.l.stExpiringSoon,
          d.expiringSoon,
          Icons.schedule_rounded,
          AppColors.soonBg,
          AppColors.soon,
        ),
        const SizedBox(width: AppSpacing.sm),
        tile(
          context.l.stFresh,
          d.fresh,
          Icons.check_rounded,
          AppColors.freshBg,
          AppColors.fresh,
        ),
      ],
    );
  }

  Widget _noData(String text, {String? image}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
    child: image != null && AppColors.warm
        ? Row(
            children: [
              CatGlow(
                child: Image.asset(
                  image,
                  width: 56,
                  height: 56,
                  cacheWidth: 168,
                  excludeFromSemantics: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(text, style: AppTextStyles.bodyMuted)),
            ],
          )
        : Text(text, style: AppTextStyles.bodyMuted),
  );

  Widget _card({
    required String title,
    required IconData icon,
    required (Color, Color) accent,
    required Widget child,
    String? footer,
    VoidCallback? onTap,
  }) => StatCard(
    title: title,
    icon: icon,
    accent: accent,
    footer: footer,
    onTap: onTap,
    child: child,
  );
}

/// Barra de presupuesto: lo gastado en sólido y lo previsto, más claro.
class _BudgetBar extends StatelessWidget {
  const _BudgetBar({
    required this.spent,
    required this.forecast,
    required this.budget,
  });

  final double spent, forecast, budget;

  @override
  Widget build(BuildContext context) {
    final over = forecast > budget;
    final color = over ? AppColors.expired : AppColors.terracotta;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: AppMotion.effectiveDuration(
            AppMotion.slow,
            reduceMotion: AppMotion.reduceMotionOf(context),
          ),
          curve: Curves.easeOutCubic,
          builder: (_, t, _) => ClipRRect(
            borderRadius: AppRadius.pillRadius,
            child: SizedBox(
              height: 10,
              child: Stack(
                children: [
                  Container(color: AppColors.line),
                  FractionallySizedBox(
                    widthFactor: (forecast / budget).clamp(0.0, 1.0) * t,
                    child: Container(color: color.withValues(alpha: 0.35)),
                  ),
                  FractionallySizedBox(
                    widthFactor: (spent / budget).clamp(0.0, 1.0) * t,
                    child: Container(color: color),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          over
              ? context.l.stOverForecast(money(forecast - budget, decimals: 0))
              : context.l.ecoBudget(money(budget, decimals: 0)),
          style: AppTextStyles.labelMuted.copyWith(
            color: over ? AppColors.expired : null,
          ),
        ),
      ],
    );
  }
}
