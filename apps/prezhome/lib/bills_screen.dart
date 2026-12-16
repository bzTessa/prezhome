import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'l10n/l10n.dart';
import 'models/home_extras.dart';
import 'pets_screen.dart' show shortDate;
import 'services/home_extras.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/pantry_ideas.dart' show formatEuros;
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';

/// "Al mes", "Cada 3 meses", "Al año".
String billPeriod(AppLocalizations l, int months) =>
    months == 12 ? l.billYear : l.billEvery(months);

IconData billIcon(String kind) => switch (kind) {
  'power' => Icons.bolt_rounded,
  'water' => Icons.water_drop_outlined,
  'gas' => Icons.local_fire_department_outlined,
  'internet' => Icons.wifi_rounded,
  'mobile' => Icons.smartphone_rounded,
  'home_insurance' => Icons.home_outlined,
  'car_insurance' => Icons.directions_car_outlined,
  'health_insurance' => Icons.health_and_safety_outlined,
  'life_insurance' => Icons.favorite_border_rounded,
  'rent' => Icons.key_outlined,
  'mortgage' => Icons.account_balance_outlined,
  'subscription' => Icons.subscriptions_outlined,
  _ => Icons.receipt_long_outlined,
};

/// Facturas y contratos de la casa: lo que cuesta cada uno, el total fijo
/// al mes y cuándo renueva, con aviso antes para revisar si conviene.
class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  final _client = Supabase.instance.client;
  List<HomeBill> _bills = const [];
  bool _loading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final bills = await HomeExtras(_client).bills(widget.homeId);
      if (!mounted) return;
      setState(() {
        _bills = bills;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = e;
        });
      }
    }
  }

  void _fail(Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(friendlyError(e, context.l.couldNotSave)),
        backgroundColor: AppColors.expired,
      ),
    );
  }

  Future<void> _edit({HomeBill? bill, String? kind}) async {
    final r = await showModalBottomSheet<HomeBill>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _BillSheet(
        homeId: widget.homeId,
        bill: bill,
        kind: bill?.kind ?? kind,
      ),
    );
    if (r == null) return;
    try {
      if (bill?.id == null) {
        await _client.from('home_bills').insert(r.toMap());
      } else {
        await _client.from('home_bills').update(r.toMap()).eq('id', bill!.id!);
      }
      HapticFeedback.lightImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _delete(HomeBill b) async {
    final l = context.l;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.billDeleteQ(_name(b))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete, style: TextStyle(color: AppColors.expired)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _client.from('home_bills').delete().eq('id', b.id!);
      HapticFeedback.mediumImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _call(String phone) async {
    var ok = false;
    try {
      ok = await launchUrl(Uri(scheme: 'tel', path: phone.replaceAll(' ', '')));
    } catch (_) {}
    if (!ok) await _copy(phone);
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l.hiCopied)));
  }

  String _name(HomeBill b) => context.l.billKind(b.kind);

  void _actions(HomeBill b) {
    final l = context.l;
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if ((b.phone ?? '').isNotEmpty)
              ListTile(
                leading: const Icon(Icons.call_outlined),
                title: Text(l.petCall),
                onTap: () {
                  Navigator.pop(ctx);
                  _call(b.phone!);
                },
              ),
            if ((b.reference ?? '').isNotEmpty)
              ListTile(
                leading: const Icon(Icons.copy_rounded),
                title: Text(l.billCopyRef),
                onTap: () {
                  Navigator.pop(ctx);
                  _copy(b.reference!);
                },
              ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(l.edit),
              onTap: () {
                Navigator.pop(ctx);
                _edit(bill: b);
              },
            ),
            ListTile(
              leading: Icon(Icons.delete_outline, color: AppColors.expired),
              title: Text(l.delete, style: TextStyle(color: AppColors.expired)),
              onTap: () {
                Navigator.pop(ctx);
                _delete(b);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _summary() {
    final l = context.l;
    final month = monthlyTotal(_bills);
    if (month <= 0) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.surfaceDecoration(radius: 18),
      child: Row(
        children: [
          Image.asset(
            'assets/images/est_pagos.png',
            width: 56,
            height: 56,
            cacheWidth: 168,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.billMonthly, style: AppTextStyles.labelMuted),
                Text(
                  formatEuros(month),
                  style: AppTextStyles.numeric(AppTextStyles.headline),
                ),
                Text(
                  l.billYearly(formatEuros(month * 12)),
                  style: AppTextStyles.labelMuted,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(HomeBill b) {
    final l = context.l;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final next = b.nextRenewal(today);
    final soon =
        next != null &&
        !next.subtract(Duration(days: b.noticeDays)).isAfter(today);
    final lines = <String>[
      if ((b.company ?? '').isNotEmpty) b.company!,
      if (b.amount != null)
        '${formatEuros(b.amount!)} ${billPeriod(l, b.everyMonths).toLowerCase()}',
      if (b.payDay != null) l.billPaysOn(b.payDay!),
    ];
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: soon ? AppColors.terracottaBg : AppColors.frostBg,
        child: Icon(
          billIcon(b.kind),
          color: soon ? AppColors.terracotta : AppColors.ink,
        ),
      ),
      title: Text(_name(b), style: AppTextStyles.titleSmall),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (lines.isNotEmpty)
            Text(lines.join(' · '), style: AppTextStyles.labelMuted),
          if (next != null)
            Text(
              soon
                  ? l.billRenewsSoon(shortDate(context, next))
                  : l.billRenews(shortDate(context, next)),
              style: AppTextStyles.labelMuted.copyWith(
                color: soon ? AppColors.terracotta : null,
                fontWeight: soon ? FontWeight.w700 : null,
              ),
            ),
        ],
      ),
      trailing: (b.phone ?? '').isEmpty
          ? null
          : IconButton(
              tooltip: l.petCall,
              icon: Icon(Icons.call_outlined, color: AppColors.sage),
              onPressed: () => _call(b.phone!),
            ),
      onTap: () => _actions(b),
    );
  }

  /// Sugerencias de lo que suele haber en una casa y aún no está.
  Widget _suggestions() {
    final have = {for (final b in _bills) b.kind};
    final common = [
      'power',
      'water',
      'gas',
      'internet',
      'mobile',
      'home_insurance',
      'car_insurance',
      // Alquiler o hipoteca: con una de las dos ya no se sugiere la otra.
      if (!have.contains('mortgage')) 'rent',
      if (!have.contains('rent')) 'mortgage',
    ].where((k) => !have.contains(k));
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final k in common)
          ActionChip(
            avatar: Icon(billIcon(k), size: 18),
            label: Text(context.l.billKind(k)),
            onPressed: () => _edit(kind: k),
          ),
        ActionChip(
          avatar: const Icon(Icons.add_rounded, size: 18),
          label: Text(context.l.billOther),
          onPressed: () => _edit(kind: 'other'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final now = DateTime.now();
    // Lo que renueva antes, arriba.
    final sorted = [..._bills]
      ..sort((a, b) {
        final x = a.nextRenewal(now), y = b.nextRenewal(now);
        if (x == null) return y == null ? 0 : 1;
        if (y == null) return -1;
        return x.compareTo(y);
      });
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.xtBills)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorView(error: _error)
          : _bills.isEmpty
          ? ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              children: [
                EmptyState(
                  image: 'assets/images/casa_facturas.png',
                  title: l.billEmptyTitle,
                  message: l.billEmptyMsg,
                ),
                const SizedBox(height: 8),
                _suggestions(),
              ],
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                children: [
                  _summary(),
                  DecoratedBox(
                    decoration: AppTheme.surfaceDecoration(radius: 18),
                    child: Column(
                      children: [
                        for (var i = 0; i < sorted.length; i++) ...[
                          if (i > 0) const Divider(height: 1, indent: 72),
                          _row(sorted[i]),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _suggestions(),
                ],
              ),
            ),
    );
  }
}

class _BillSheet extends StatefulWidget {
  const _BillSheet({required this.homeId, this.bill, this.kind});

  final String homeId;
  final HomeBill? bill;
  final String? kind;

  @override
  State<_BillSheet> createState() => _BillSheetState();
}

class _BillSheetState extends State<_BillSheet> {
  late final _company = TextEditingController(text: widget.bill?.company ?? '');
  late final _amount = TextEditingController(
    text: widget.bill?.amount == null
        ? ''
        : widget.bill!.amount!
              .toStringAsFixed(2)
              .replaceAll(RegExp(r'\.00$'), ''),
  );
  late final _phone = TextEditingController(text: widget.bill?.phone ?? '');
  late final _ref = TextEditingController(text: widget.bill?.reference ?? '');
  late String _kind = widget.kind ?? 'other';
  late int _every =
      widget.bill?.everyMonths ??
      (_kind.endsWith('insurance') ? 12 : (_kind == 'water' ? 3 : 1));
  late DateTime? _renews = widget.bill?.renewsOn;
  late int _notice = widget.bill?.noticeDays ?? 30;
  late int? _payDay = widget.bill?.payDay;

  static const _periods = [1, 2, 3, 6, 12];
  static const _notices = [7, 15, 30, 60];

  @override
  void dispose() {
    _company.dispose();
    _amount.dispose();
    _phone.dispose();
    _ref.dispose();
    super.dispose();
  }

  Future<void> _pickRenewal() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _renews ?? DateTime(now.year + 1, now.month, now.day),
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 10),
    );
    if (d != null) setState(() => _renews = d);
  }

  void _save() {
    final amount = double.tryParse(
      _amount.text.trim().replaceAll(',', '.').replaceAll('€', ''),
    );
    Navigator.of(context).pop(
      HomeBill(
        id: widget.bill?.id,
        homeId: widget.homeId,
        kind: _kind,
        company: _company.text,
        amount: amount,
        everyMonths: _every,
        renewsOn: _renews,
        noticeDays: _notice,
        phone: _phone.text,
        reference: _ref.text,
        notes: widget.bill?.notes,
        payDay: _payDay,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(billIcon(_kind), color: AppColors.inkMuted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l.billKind(_kind), style: AppTextStyles.sheetTitle),
              ),
              PopupMenuButton<String>(
                tooltip: l.billChangeKind,
                icon: const Icon(Icons.swap_horiz_rounded),
                onSelected: (k) => setState(() => _kind = k),
                itemBuilder: (_) => [
                  for (final k in HomeBill.kinds)
                    PopupMenuItem(value: k, child: Text(l.billKind(k))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _company,
            autofocus: widget.bill == null,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l.billCompany),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.billAmount),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in _periods)
                ChoiceChip(
                  label: Text(billPeriod(l, p)),
                  selected: _every == p,
                  onSelected: (_) => setState(() => _every = p),
                ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int?>(
            initialValue: _payDay,
            decoration: InputDecoration(labelText: l.billPayDay),
            items: [
              DropdownMenuItem(value: null, child: Text(l.billPayDayNone)),
              for (var d = 1; d <= 31; d++)
                DropdownMenuItem(value: d, child: Text(l.billPaysOn(d))),
            ],
            onChanged: (d) => setState(() => _payDay = d),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickRenewal,
            icon: const Icon(Icons.event_outlined),
            label: Text(
              _renews == null
                  ? l.billRenewPick
                  : l.billRenews(shortDate(context, _renews!)),
            ),
          ),
          if (_renews != null) ...[
            const SizedBox(height: 10),
            Text(l.billNotice, style: AppTextStyles.labelMuted),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final n in _notices)
                  ChoiceChip(
                    label: Text(l.billNoticeDays(n)),
                    selected: _notice == n,
                    onSelected: (_) => setState(() => _notice = n),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(labelText: l.billPhone),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _ref,
            decoration: InputDecoration(labelText: l.billRef),
          ),
          const SizedBox(height: 20),
          FilledButton(onPressed: _save, child: Text(l.save)),
        ],
      ),
    );
  }
}
