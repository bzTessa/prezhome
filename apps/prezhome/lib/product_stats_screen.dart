import 'widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'l10n/l10n.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'utils/money.dart';

import 'theme/app_theme.dart';
import 'utils/ticket_pack.dart';
import 'widgets/food_category_icon.dart';
import 'widgets/miau_character.dart';
import 'widgets/list_skeleton.dart';

/// Estadísticas curiosas de productos y precios del hogar, a partir de los
/// tickets escaneados (ticket_items). Muestra: lo que más compras, en qué más
/// gastas, los productos más caros y cuántos productos distintos has comprado.
/// Todo degradando con elegancia: si aún no hay tickets, invita a escanear.
class ProductStatsScreen extends StatefulWidget {
  const ProductStatsScreen({super.key});

  @override
  State<ProductStatsScreen> createState() => _ProductStatsScreenState();
}

/// Agregado de un producto a partir de sus líneas de ticket.
class _ProductStat {
  final String name;
  int times = 0; // nº de líneas (veces comprado)
  double totalSpent = 0; // suma de total_price
  double totalQty = 0; // suma de cantidades
  double comparableSum = 0;
  int comparableCount = 0;
  String? priceUnit;
  _ProductStat(this.name);

  /// PrecioComparable medio (€/kg o €/L si tiene peso; si no, precio unitario).
  double? get avgUnitPrice {
    if (comparableCount > 0) return comparableSum / comparableCount;
    return totalQty > 0 ? totalSpent / totalQty : null;
  }

  String formatAvgPrice() {
    final v = avgUnitPrice!;
    return priceUnit == null ? money(v) : '${money(v)}/$priceUnit';
  }
}

class _ProductStatsScreenState extends State<ProductStatsScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<List<_ProductStat>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<_ProductStat>> _load() async {
    final res = await _client
        .from('ticket_items')
        .select(
          'name, raw_name, category, quantity, unit_price, total_price, '
          'pack_size',
        );
    final byKey = <String, _ProductStat>{};
    for (final row in (res as List)) {
      final m = row as Map<String, dynamic>;
      final name = (m['name'] ?? '').toString().trim();
      if (name.isEmpty) continue;
      final key = CategoryIcons.normalize(name);
      final stat = byKey.putIfAbsent(key, () => _ProductStat(name));
      stat.times += 1;
      final total = (m['total_price'] as num?)?.toDouble() ?? 0;
      final qty = (m['quantity'] as num?)?.toDouble() ?? 0;
      stat.totalSpent += total;
      stat.totalQty += qty;
      final cmp = comparableTicketPrice(
        quantity: qty,
        unitPrice: (m['unit_price'] as num?)?.toDouble(),
        totalPrice: total,
        packSize: m['pack_size'] as String?,
        name: name,
        rawName: (m['raw_name'] ?? '').toString(),
      );
      if (cmp != null &&
          cmp.unit != null &&
          (stat.priceUnit == null || stat.priceUnit == cmp.unit)) {
        stat.comparableSum += cmp.price;
        stat.comparableCount += 1;
        stat.priceUnit ??= cmp.unit;
      }
    }
    return byKey.values.toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.psTitle)),
      body: FutureBuilder<List<_ProductStat>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const ListSkeleton(rows: 4, leading: false);
          }
          if (snapshot.hasError) {
            return ErrorView(error: snapshot.error);
          }
          final stats = snapshot.data ?? [];
          if (stats.isEmpty) {
            return _emptyState();
          }

          final totalDistintos = stats.length;
          final totalLineas = stats.fold<int>(0, (a, s) => a + s.times);
          final gastoTotal = stats.fold<double>(0, (a, s) => a + s.totalSpent);

          // Top listas.
          final masComprados = [...stats]
            ..sort((a, b) => b.times.compareTo(a.times));
          final masGasto = [...stats]
            ..sort((a, b) => b.totalSpent.compareTo(a.totalSpent));
          final masCaros =
              stats.where((s) => (s.avgUnitPrice ?? 0) > 0).toList()..sort(
                (a, b) => (b.avgUnitPrice ?? 0).compareTo(a.avgUnitPrice ?? 0),
              );

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              _summaryCard(totalDistintos, totalLineas, gastoTotal),
              const SizedBox(height: 16),
              _barCard(
                context.l.psMostBought,
                Icons.repeat_rounded,
                masComprados.take(6).toList(),
                (s) => s.times.toDouble(),
                (s) => '${s.times}',
              ),
              const SizedBox(height: 16),
              _barCard(
                context.l.psMostSpent,
                Icons.euro_rounded,
                masGasto.take(6).toList(),
                (s) => s.totalSpent,
                (s) => money(s.totalSpent, decimals: 0),
              ),
              const SizedBox(height: 16),
              _listCard(
                context.l.psPriciest,
                Icons.trending_up_rounded,
                masCaros.take(6).toList(),
                (s) => s.formatAvgPrice(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _summaryCard(int distintos, int lineas, double gasto) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: AppTheme.cardDecoration(),
      child: Row(
        children: [
          const MiauCharacter(mood: MiauMood.celebrating, size: 56),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.psHistory,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 6),
                Text(
                  '${context.l.psSummary(distintos, lineas)}\n'
                  '${context.l.psTotal(money(gasto, decimals: 0))}',
                  style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Tarjeta con barras horizontales (más legibles que verticales para
  /// nombres de producto).
  Widget _barCard(
    String title,
    IconData icon,
    List<_ProductStat> items,
    double Function(_ProductStat) value,
    String Function(_ProductStat) label,
  ) {
    final maxV = items.fold<double>(0, (a, s) => value(s) > a ? value(s) : a);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle(title, icon),
          const SizedBox(height: 12),
          for (final s in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          s.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      Text(
                        label(s),
                        style: AppTextStyles.numeric(
                          AppTextStyles.bodyStrong.copyWith(
                            color: AppColors.terracottaText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Barra proporcional al valor.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: maxV > 0 ? (value(s) / maxV).clamp(0.0, 1.0) : 0,
                      minHeight: 8,
                      backgroundColor: AppColors.iconTile,
                      valueColor: AlwaysStoppedAnimation(AppColors.terracotta),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Lista simple (producto + valor) para "los más caros".
  Widget _listCard(
    String title,
    IconData icon,
    List<_ProductStat> items,
    String Function(_ProductStat) label,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardTitle(title, icon),
          const SizedBox(height: 8),
          if (items.isEmpty)
            Text(
              context.l.psNoPrices,
              style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
            )
          else
            for (final s in items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      CategoryIcons.styleFor(s.name).icon,
                      size: 18,
                      color: AppColors.woodDark,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        s.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      label(s),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.woodDark,
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _cardTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.woodDark),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MiauCharacter(mood: MiauMood.curious, size: 120),
            const SizedBox(height: 16),
            Text(
              context.l.psEmptyTitle,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              context.l.psEmptyBody,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
