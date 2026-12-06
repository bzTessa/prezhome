import 'package:flutter/material.dart';
import 'l10n/l10n.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'pro_screen.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'widgets/tactile_button.dart';
import 'widgets/cat_glow.dart';
import 'widgets/list_skeleton.dart';
import 'theme/app_motion.dart';

/// Una función con cupo mensual: cuántas veces se ha usado este mes.
class PlanUsage {
  const PlanUsage(this.feature, this.used, this.limit);

  /// Id de la función (scan_ticket, recipes...); su nombre es l10n.planFeature.
  final String feature;
  final int used;
  final int limit;

  int get left => (limit - used).clamp(0, limit);
}

/// Funciones con cupo, en el orden en que se muestran.
const planFeatures = ['scan_ticket', 'recipes', 'meal_photo', 'import_link'];

/// Une los cupos del plan con el uso del mes (filas de plan_quotas y ai_usage).
List<PlanUsage> buildPlanUsage(
  String plan,
  List<Map<String, dynamic>> quotas,
  List<Map<String, dynamic>> usage,
) {
  final limits = {
    for (final q in quotas)
      if (q['plan'] == plan) q['feature']: q['monthly_limit'] as int,
  };
  final used = {for (final u in usage) u['feature']: u['used'] as int};
  return [
    for (final f in planFeatures)
      if (limits[f] != null) PlanUsage(f, used[f] ?? 0, limits[f]!),
  ];
}

/// "Tu plan": qué plan tiene el hogar y cuántos usos quedan este mes.
class PlanUsageScreen extends StatefulWidget {
  const PlanUsageScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<PlanUsageScreen> createState() => _PlanUsageScreenState();
}

class _PlanUsageScreenState extends State<PlanUsageScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<(String, List<PlanUsage>)> _future = _load();

  Future<(String, List<PlanUsage>)> _load() async {
    // El servidor cuenta por mes en UTC (date_trunc sobre now()).
    final now = DateTime.now().toUtc();
    final month = '${now.year}-${now.month.toString().padLeft(2, '0')}-01';
    final sub = await _client
        .from('subscriptions')
        .select('plan')
        .eq('home_id', widget.homeId)
        .maybeSingle();
    final plan = (sub?['plan'] as String?) ?? 'free';
    final quotas = await _client.from('plan_quotas').select();
    final usage = await _client
        .from('ai_usage')
        .select('feature, used')
        .eq('home_id', widget.homeId)
        .eq('period_start', month);
    return (plan, buildPlanUsage(plan, quotas, usage));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.hhYourPlan)),
      body: FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const ListSkeleton(rows: 4, leading: false);
          }
          if (snapshot.hasError) {
            return Center(child: Text(friendlyError(snapshot.error)));
          }
          final (plan, rows) = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              _hero(plan),
              const SizedBox(height: 16),
              Material(
                color: AppColors.card,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  side: BorderSide(color: AppColors.cardEdge),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (var i = 0; i < rows.length; i++) ...[
                      if (i > 0)
                        Divider(height: 1, indent: 72, color: AppColors.line),
                      _usageRow(rows[i]),
                    ],
                  ],
                ),
              ),
              if (plan != 'pro') ...[
                const SizedBox(height: 20),
                TactileButton(
                  label: context.l.puGoPro,
                  onPressed: () async {
                    final pro = await Navigator.of(context).push<bool>(
                      MaterialPageRoute(builder: (_) => const ProScreen()),
                    );
                    if (pro == true) setState(() => _future = _load());
                  },
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  /// Cabecera: el plan en grande, con el gato en el estilo cálido.
  Widget _hero(String plan) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.cardEdge),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.puPlanName(plan),
                  style: AppFonts.serif(fontSize: 28, color: AppColors.ink),
                ),
                const SizedBox(height: 6),
                Text(
                  context.l.puExplain,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.35,
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          if (AppColors.warm) ...[
            const SizedBox(width: 12),
            ExcludeSemantics(
              child: CatGlow(
                child: Image.asset(
                  plan == 'pro'
                      ? 'assets/images/miau_celebrando.png'
                      : 'assets/images/miau_saludando.png',
                  width: 92,
                  height: 92,
                  cacheWidth: 276,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _featureImage(String f) =>
      'assets/images/${switch (f) {
        'scan_ticket' => 'ilust_ticket',
        'recipes' => 'vacio_recetas',
        'meal_photo' => 'ilust_foto_plato',
        _ => 'onb_cabeza',
      }}.png';

  /// Lo que queda de cada cosa este mes: la barra se ve llena cuando queda
  /// todo y se vacía al gastarlo.
  Widget _usageRow(PlanUsage r) {
    final left = r.limit == 0 ? 0.0 : r.left / r.limit;
    final instant = AppMotion.reduceMotionOf(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 16, 14),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 44,
            child: AppColors.warm
                ? ExcludeSemantics(
                    child: CatGlow(
                      child: Image.asset(
                        _featureImage(r.feature),
                        fit: BoxFit.contain,
                        cacheWidth: 132,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.planFeature(r.feature),
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l.puLeft(r.left, r.limit),
                  style: TextStyle(
                    fontSize: 13,
                    color: r.left == 0 ? AppColors.expired : AppColors.inkMuted,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: instant ? left : 0, end: left),
                    duration: instant
                        ? Duration.zero
                        : const Duration(milliseconds: 700),
                    curve: Curves.easeOutCubic,
                    builder: (_, v, _) => LinearProgressIndicator(
                      value: v,
                      minHeight: 8,
                      backgroundColor: AppColors.line,
                      color: r.left == 0 ? AppColors.expired : AppColors.sage,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
