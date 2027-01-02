import 'utils/calendar_days.dart';
import 'services/home_members.dart';
import 'utils/sentence_case.dart';
import 'widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'l10n/l10n.dart';
import 'theme/app_motion.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'services/home_people.dart';

/// Una fila de la ficha de la casa (tabla home_info).
class HomeInfoItem {
  const HomeInfoItem({
    this.id,
    required this.homeId,
    required this.kind,
    required this.title,
    this.detail,
    this.phone,
    this.validUntil,
    this.location,
    this.backup,
    this.docGroup,
    this.owner,
  });

  final String? id;
  final String homeId;

  /// wifi, contact, appliance o note.
  final String kind;
  final String title;
  final String? detail;
  final String? phone;

  /// Fin de la garantía (electrodomésticos) o caducidad (papeles).
  final DateTime? validUntil;

  /// Papeles: dónde está el original y dónde la copia.
  final String? location;
  final String? backup;

  /// Papeles: identity, health, money o home.
  final String? docGroup;

  /// Papeles: de quién es (nombre de alguien de casa); null = de la casa.
  final String? owner;

  static const kinds = ['wifi', 'contact', 'document', 'appliance', 'note'];
  static const docGroups = ['identity', 'health', 'money', 'home'];

  factory HomeInfoItem.fromMap(Map<String, dynamic> m) => HomeInfoItem(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    kind: m['kind'] as String? ?? 'note',
    title: m['title'] as String? ?? '',
    detail: m['detail'] as String?,
    phone: m['phone'] as String?,
    validUntil: m['valid_until'] == null
        ? null
        : DateTime.tryParse(m['valid_until'] as String),
    location: m['location'] as String?,
    backup: m['backup'] as String?,
    docGroup: m['doc_group'] as String?,
    owner: m['owner'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'kind': kind,
    'title': title.trim(),
    'detail': _blank(detail),
    'phone': _blank(phone),
    'valid_until': validUntil?.toIso8601String().split('T').first,
    // Solo los papeles usan estas columnas (0124).
    if (kind == 'document') ...{
      'location': _blank(location),
      'backup': _blank(backup),
      'doc_group': docGroup,
      'owner': _blank(owner),
    },
  };

  static String? _blank(String? s) =>
      s == null || s.trim().isEmpty ? null : s.trim();
}

/// Estado de una garantía: null sin fecha, 'expired', 'soon' (60 días o
/// menos) u 'ok'.
String? warrantyState(DateTime? until, DateTime today, {int soonDays = 60}) {
  if (until == null) return null;
  final d = DateTime(until.year, until.month, until.day);
  final t = DateTime(today.year, today.month, today.day);
  if (d.isBefore(t)) return 'expired';
  if (calendarDays(t, d) <= soonDays) return 'soon';
  return 'ok';
}

/// Un papel avisa 90 días antes de caducar: pasaportes y DNI piden cita.
const docSoonDays = 90;

/// Papeles típicos para añadir con un toque, con su grupo.
const docPresets = <(String, String)>[
  ('dni', 'identity'),
  ('passport', 'identity'),
  ('license', 'identity'),
  ('family', 'identity'),
  ('health', 'health'),
  ('deeds', 'home'),
  ('car', 'home'),
];

/// Texto para pasar el wifi a una visita.
String wifiShareText(HomeInfoItem w, String networkLabel, String keyLabel) => [
  '$networkLabel: ${w.title}',
  if ((w.detail ?? '').isNotEmpty) '$keyLabel: ${w.detail}',
].join('\n');

/// Ficha de la casa: wifi, contactos útiles, electrodomésticos con garantía
/// y notas. Compartida con todo el hogar.
class HomeInfoScreen extends StatefulWidget {
  const HomeInfoScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<HomeInfoScreen> createState() => _HomeInfoScreenState();
}

String homeInfoIllustration(String kind) => switch (kind) {
  'wifi' => 'assets/images/casa_wifi.png',
  'contact' => 'assets/images/casa_contactos.png',
  'appliance' => 'assets/images/casa_electrodomesticos.png',
  'document' => 'assets/images/casa_papeles.png',
  _ => 'assets/images/casa_notas.png',
};

class _HomeInfoScreenState extends State<HomeInfoScreen> {
  final _client = Supabase.instance.client;
  List<HomeInfoItem> _items = const [];
  bool _loading = true;
  Object? _error;
  String? _selectedKind;

  /// Nombres de la gente de casa, para decir de quién es cada papel.
  List<String> _names = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final rows = await _client
          .from('home_info')
          .select()
          .eq('home_id', widget.homeId)
          .order('created_at', ascending: true);
      final names = await _loadNames();
      if (!mounted) return;
      setState(() {
        _names = names;
        _items = [
          for (final r in rows as List)
            HomeInfoItem.fromMap(r as Map<String, dynamic>),
        ];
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

  Future<List<String>> _loadNames() async {
    try {
      final profs = await homeMemberRows(_client, widget.homeId);
      final people = await HomePeople(_client).load(widget.homeId);
      final out = <String>[];
      for (final n in [
        for (final p in profs as List) '${p['full_name'] ?? ''}'.trim(),
        ...people.values,
      ]) {
        final first = n.split(' ').first.trim();
        if (first.isNotEmpty && !out.contains(first)) out.add(first);
      }
      return out;
    } catch (_) {
      return const [];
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

  Future<void> _edit({
    HomeInfoItem? item,
    String? kind,
    String? title,
    String? group,
  }) async {
    final r = await showModalBottomSheet<HomeInfoItem>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _EditSheet(
        homeId: widget.homeId,
        item: item,
        kind: item?.kind ?? kind ?? 'note',
        title: title,
        group: group,
        names: _names,
      ),
    );
    if (r == null) return;
    try {
      if (item?.id == null) {
        await _client.from('home_info').insert(r.toMap());
      } else {
        await _client.from('home_info').update(r.toMap()).eq('id', item!.id!);
      }
      HapticFeedback.lightImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _delete(HomeInfoItem item) async {
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _items = [..._items]..remove(item));
    try {
      await _client.from('home_info').delete().eq('id', item.id!);
      messenger.showSnackBar(
        SnackBar(
          content: Text(l.hiDeleted),
          action: SnackBarAction(
            label: l.undo,
            onPressed: () async {
              try {
                await _client.from('home_info').insert(item.toMap());
              } catch (_) {}
              await _load();
            },
          ),
        ),
      );
    } catch (e) {
      _fail(e);
      await _load();
    }
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l.hiCopied)));
  }

  Future<void> _call(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone.replaceAll(' ', ''));
    var ok = false;
    try {
      ok = await launchUrl(uri);
    } catch (_) {}
    if (!ok) await _copy(phone);
  }

  void _actions(HomeInfoItem item) {
    final l = context.l;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if ((item.detail ?? '').isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.copy_rounded),
                  title: Text(item.kind == 'wifi' ? l.hiCopyKey : l.hiCopy),
                  onTap: () {
                    Navigator.pop(ctx);
                    _copy(item.detail!);
                  },
                ),
              if (item.kind == 'wifi')
                ListTile(
                  leading: const Icon(Icons.share_outlined),
                  title: Text(l.hiShareWifi),
                  onTap: () {
                    Navigator.pop(ctx);
                    SharePlus.instance.share(
                      ShareParams(
                        text: wifiShareText(item, l.hiWifiNetwork, l.hiWifiKey),
                      ),
                    );
                  },
                ),
              if ((item.phone ?? '').isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.call_outlined),
                  title: Text(l.hiCall),
                  onTap: () {
                    Navigator.pop(ctx);
                    _call(item.phone!);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(l.hiEdit),
                onTap: () {
                  Navigator.pop(ctx);
                  _edit(item: item);
                },
              ),
              ListTile(
                leading: Icon(Icons.delete_outline, color: AppColors.expired),
                title: Text(
                  l.hiDelete,
                  style: TextStyle(color: AppColors.expired),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _delete(item);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _kindTitle(String kind) => switch (kind) {
    'wifi' => context.l.hiWifi,
    'contact' => context.l.hiContacts,
    'appliance' => context.l.hiAppliances,
    'document' => context.l.hiDocuments,
    _ => context.l.hiNotes,
  };

  Color _kindBg(String kind) => switch (kind) {
    'wifi' => AppColors.frostBg,
    'contact' => AppColors.terracottaBg,
    'appliance' => AppColors.sageBg,
    'document' => AppColors.lilacBg,
    _ => AppColors.peachBg,
  };

  Widget _overviewGrid() {
    Widget tile(String kind) {
      final count = _items.where((e) => e.kind == kind).length;
      final selected = _selectedKind == kind;
      final title = _kindTitle(kind);
      return Expanded(
        child: Semantics(
          button: true,
          selected: selected,
          label: '$title ($count)',
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            onTap: () => setState(
              () => _selectedKind = _selectedKind == kind ? null : kind,
            ),
            child: AnimatedContainer(
              duration: AppMotion.reduceMotionOf(context)
                  ? Duration.zero
                  : AppMotion.fast,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _kindBg(kind),
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: selected ? AppColors.terracotta : AppColors.cardEdge,
                  width: selected ? 1.8 : 1,
                ),
              ),
              child: Row(
                children: [
                  Image.asset(
                    homeInfoIllustration(kind),
                    width: 46,
                    height: 46,
                    cacheWidth: 138,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // «Electrodomésticos» no cabe en móviles de 412 dp:
                        // se encoge un poco en vez de cortarse.
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            title,
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontSize: 13,
                              letterSpacing: -0.2,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.terracotta
                                : AppColors.card,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                            border: Border.all(
                              color: selected
                                  ? AppColors.terracotta
                                  : AppColors.cardEdge,
                            ),
                          ),
                          child: Text(
                            '$count',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: selected
                                  ? AppColors.onTerracotta
                                  : AppColors.inkMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          Row(
            children: [
              tile('wifi'),
              const SizedBox(width: 10),
              tile('contact'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              tile('document'),
              const SizedBox(width: 10),
              tile('appliance'),
            ],
          ),
          const SizedBox(height: 10),
          Row(children: [tile('note')]),
        ],
      ),
    );
  }

  List<String> _suggestions(String kind) => switch (kind) {
    'wifi' => [context.l.hiSugWifi],
    'contact' => [
      context.l.hiSugLandlord,
      context.l.hiSugPlumber,
      context.l.hiSugInsurance,
      context.l.hiSugBuilding,
    ],
    'appliance' => [
      context.l.hiSugWasher,
      context.l.hiSugFridge,
      context.l.hiSugBoiler,
    ],
    'document' => [for (final (k, _) in docPresets) context.l.hiDocPreset(k)],
    _ => [context.l.hiSugBins],
  };

  /// Grupo del papel sugerido [title].
  String? _presetGroup(String title) {
    for (final (k, g) in docPresets) {
      if (context.l.hiDocPreset(k) == title) return g;
    }
    return null;
  }

  Widget _section(String kind) {
    final items = [
      for (final i in _items)
        if (i.kind == kind) i,
    ];
    final have = {for (final i in items) i.title.toLowerCase()};
    // Con algo ya apuntado en la sección, solo se sugiere lo que falta y
    // sin repetir el wifi.
    final sugg = [
      for (final s in _suggestions(kind))
        if (!have.contains(s.toLowerCase()) &&
            !(kind == 'wifi' && items.isNotEmpty))
          s,
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 0, 4),
            child: Row(
              children: [
                Image.asset(
                  homeInfoIllustration(kind),
                  width: 28,
                  height: 28,
                  cacheWidth: 84,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _kindTitle(kind).sentenceCase,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: context.l.hiAdd,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.add_rounded),
                  onPressed: () => _edit(kind: kind),
                ),
              ],
            ),
          ),
          if (kind == 'document')
            ..._docGroups(items)
          else if (items.isNotEmpty)
            _card(items),
          if (sugg.isNotEmpty) ...[
            if (items.isNotEmpty) const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in sugg)
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text(s),
                    onPressed: () => _edit(
                      kind: kind,
                      title: s,
                      group: kind == 'document' ? _presetGroup(s) : null,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Papeles por grupo (identidad, salud...), cada grupo en su tarjeta.
  List<Widget> _docGroups(List<HomeInfoItem> items) => [
    for (final g in [...HomeInfoItem.docGroups, null])
      if (items.any((i) => i.docGroup == g)) ...[
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 0, 6),
          child: Text(
            context.l.hiDocGroup(g ?? 'other'),
            style: AppTextStyles.labelMuted.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        _card([
          for (final i in items)
            if (i.docGroup == g) i,
        ]),
      ],
  ];

  Widget _card(List<HomeInfoItem> items) => DecoratedBox(
    decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
    child: Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const Divider(height: 1, indent: 16),
          _row(items[i]),
        ],
      ],
    ),
  );

  Widget _row(HomeInfoItem item) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final doc = item.kind == 'document';
    final w = warrantyState(
      item.validUntil,
      DateTime.now(),
      soonDays: doc ? docSoonDays : 60,
    );
    final date = item.validUntil == null
        ? ''
        : DateFormat.yMMMd(locale).format(item.validUntil!);
    final lines = <Widget>[
      if (doc && (item.owner ?? '').isNotEmpty)
        Text(
          l.hiOwnerOf(item.owner!),
          style: AppTextStyles.labelMuted.copyWith(fontWeight: FontWeight.w700),
        ),
      if (doc && (item.location ?? '').isNotEmpty)
        Text(item.location!, style: AppTextStyles.labelMuted),
      if (doc && (item.backup ?? '').isNotEmpty)
        Text(l.hiCopyAt(item.backup!), style: AppTextStyles.labelMuted),
      if ((item.detail ?? '').isNotEmpty)
        Text(
          item.kind == 'wifi' ? '${l.hiWifiKey}: ${item.detail}' : item.detail!,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.labelMuted,
        ),
      if ((item.phone ?? '').isNotEmpty)
        Text(item.phone!, style: AppTextStyles.labelMuted),
      if (w != null)
        Text(
          doc
              ? (w == 'expired' ? l.hiExpired(date) : l.hiExpires(date))
              : w == 'expired'
              ? l.hiWarrantyExpired(date)
              : l.hiWarrantyUntil(date),
          style: AppTextStyles.labelMuted.copyWith(
            color: w == 'ok' ? null : AppColors.expired,
            fontWeight: w == 'ok' ? null : FontWeight.w700,
          ),
        ),
    ];
    return ListTile(
      title: Text(item.title, style: AppTextStyles.titleSmall),
      subtitle: lines.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: lines,
            ),
      trailing: (item.phone ?? '').isNotEmpty
          ? IconButton(
              tooltip: l.hiCall,
              icon: Icon(Icons.call_outlined, color: AppColors.sage),
              onPressed: () => _call(item.phone!),
            )
          : (item.detail ?? '').isNotEmpty
          ? IconButton(
              tooltip: l.hiCopy,
              icon: const Icon(Icons.copy_rounded, size: 20),
              onPressed: () => _copy(item.detail!),
            )
          : null,
      onTap: () => _actions(item),
      onLongPress: () => _actions(item),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SectionScope.wrap(
      context,
      section: AppSection.casa,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(title: Text(context.l.hiTitle)),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? ErrorView(error: _error)
            : RefreshIndicator(
                onRefresh: _load,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
                      child: Text(
                        context.l.hiIntro,
                        style: AppTextStyles.bodyMuted,
                      ),
                    ),
                    _overviewGrid(),
                    for (final k in HomeInfoItem.kinds)
                      if (_selectedKind == null || _selectedKind == k)
                        _section(k),
                  ],
                ),
              ),
      ),
    );
  }
}

class _EditSheet extends StatefulWidget {
  const _EditSheet({
    required this.homeId,
    required this.kind,
    this.item,
    this.title,
    this.group,
    this.names = const [],
  });

  final List<String> names;
  final String homeId;
  final String kind;
  final HomeInfoItem? item;
  final String? title;
  final String? group;

  @override
  State<_EditSheet> createState() => _EditSheetState();
}

class _EditSheetState extends State<_EditSheet> {
  late final _title = TextEditingController(
    text: widget.item?.title ?? widget.title ?? '',
  );
  late final _detail = TextEditingController(text: widget.item?.detail ?? '');
  late final _phone = TextEditingController(text: widget.item?.phone ?? '');
  late DateTime? _until = widget.item?.validUntil;
  late final _location = TextEditingController(
    text: widget.item?.location ?? '',
  );
  late final _backup = TextEditingController(text: widget.item?.backup ?? '');
  late String? _group = widget.item?.docGroup ?? widget.group;
  late String? _owner = widget.item?.owner;

  @override
  void dispose() {
    _title.dispose();
    _detail.dispose();
    _phone.dispose();
    _location.dispose();
    _backup.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _until ?? DateTime(now.year + 2, now.month, now.day),
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 15),
    );
    if (d != null) setState(() => _until = d);
  }

  void _save() {
    if (_title.text.trim().isEmpty) return;
    Navigator.of(context).pop(
      HomeInfoItem(
        id: widget.item?.id,
        homeId: widget.homeId,
        kind: widget.kind,
        title: _title.text,
        detail: _detail.text,
        phone: widget.kind == 'contact' ? _phone.text : null,
        validUntil: widget.kind == 'appliance' || widget.kind == 'document'
            ? _until
            : null,
        location: _location.text,
        backup: _backup.text,
        docGroup: _group,
        owner: _owner,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final wifi = widget.kind == 'wifi';
    return Padding(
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
          Text(
            widget.item == null ? l.hiAdd : l.hiEdit,
            style: AppTextStyles.headline,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _title,
            autofocus: widget.title == null && widget.item == null,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: switch (widget.kind) {
                'wifi' => l.hiWifiNetwork,
                'contact' => l.hiFieldWho,
                'appliance' => l.hiFieldAppliance,
                'document' => l.hiFieldDocument,
                _ => l.hiFieldTitle,
              },
            ),
          ),
          if (widget.kind == 'document') ...[
            if (widget.names.isNotEmpty || (_owner ?? '').isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(l.hiFieldOwner, style: AppTextStyles.labelMuted),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  ChoiceChip(
                    label: Text(l.hiOwnerHome),
                    selected: _owner == null,
                    onSelected: (_) => setState(() => _owner = null),
                  ),
                  for (final n in {...widget.names, ?_owner})
                    ChoiceChip(
                      label: Text(n),
                      selected: _owner == n,
                      onSelected: (_) => setState(() => _owner = n),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: _location,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l.hiFieldLocation),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _backup,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l.hiFieldBackup),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final g in HomeInfoItem.docGroups)
                  ChoiceChip(
                    label: Text(l.hiDocGroup(g)),
                    selected: _group == g,
                    onSelected: (_) => setState(() => _group = g),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.event_outlined),
              label: Text(
                _until == null
                    ? l.hiFieldExpiry
                    : l.hiExpires(DateFormat.yMMMd(locale).format(_until!)),
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _detail,
            autofocus: widget.title != null,
            maxLines: wifi ? 1 : 4,
            minLines: 1,
            decoration: InputDecoration(
              labelText: switch (widget.kind) {
                'wifi' => l.hiWifiKey,
                'appliance' => l.hiFieldModel,
                _ => l.hiFieldNote,
              },
            ),
          ),
          if (widget.kind == 'contact') ...[
            const SizedBox(height: 12),
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.hiFieldPhone),
            ),
          ],
          if (widget.kind == 'appliance') ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.event_outlined),
              label: Text(
                _until == null
                    ? l.hiFieldWarranty
                    : l.hiWarrantyUntil(
                        DateFormat.yMMMd(locale).format(_until!),
                      ),
              ),
            ),
          ],
          const SizedBox(height: 20),
          FilledButton(onPressed: _save, child: Text(l.hiSave)),
        ],
      ),
    );
  }
}
