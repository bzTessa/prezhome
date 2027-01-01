import 'services/home_members.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/medicine.dart';
import 'services/home_country.dart';
import 'services/medicines.dart';
import 'services/reminders.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'utils/shopping_categories.dart' show normalizeCategoryText;
import 'utils/friendly_error.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';

IconData medFormIcon(String form) => switch (form) {
  'syrup' => Icons.local_drink_outlined,
  'sachets' => Icons.mail_outline_rounded,
  'drops' => Icons.water_drop_outlined,
  'cream' => Icons.back_hand_outlined,
  'spray' => Icons.air_rounded,
  'inhaler' => Icons.air_rounded,
  'firstaid' => Icons.healing_outlined,
  'other' => Icons.medical_services_outlined,
  _ => Icons.medication_outlined,
};

/// "mar 2027": las cajas dicen mes y año.
String medMonth(BuildContext context, DateTime d) =>
    DateFormat.yMMM(Localizations.localeOf(context).toString()).format(d);

String _num(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toString();

typedef _Person = ({String id, String name, bool account});

/// Botiquín: los medicamentos de casa con su caducidad, lo que queda y para
/// quién son. Avisos de toma privados (solo los ve quien los pone). No da
/// consejos médicos.
class MedicineCabinetScreen extends StatefulWidget {
  const MedicineCabinetScreen({super.key, required this.homeId, this.service});

  final String homeId;

  /// Para pruebas y capturas sin red.
  @visibleForTesting
  final Medicines? service;

  @override
  State<MedicineCabinetScreen> createState() => _MedicineCabinetScreenState();
}

class _MedicineCabinetScreenState extends State<MedicineCabinetScreen> {
  SupabaseClient get _client => Supabase.instance.client;
  late final _svc = widget.service ?? Medicines(_client);
  List<Medicine> _meds = const [];
  List<MedReminder> _reminders = const [];
  List<_Person> _people = const [];

  /// Filtro por persona: null = todo; '' = lo de todos.
  String? _who;
  bool _loading = true;
  Object? _error;

  /// Leyendo la foto de una caja.
  bool _reading = false;
  Uint8List? _photo;

  @override
  void initState() {
    super.initState();
    _load();
    _loadPeople();
  }

  Future<void> _load() async {
    try {
      final r = await Future.wait<List<Object>>([
        _svc.list(widget.homeId),
        _svc.reminders(widget.homeId),
      ]);
      if (!mounted) return;
      setState(() {
        _meds = r[0].cast<Medicine>();
        _reminders = r[1].cast<MedReminder>();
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

  Future<void> _loadPeople() async {
    try {
      final profs = await homeMemberRows(_client, widget.homeId);
      final others = await _client
          .from('home_people')
          .select('id, name')
          .eq('home_id', widget.homeId)
          .order('created_at', ascending: true);
      if (!mounted) return;
      final me = _client.auth.currentUser?.id;
      setState(() {
        _people = [
          for (final p in profs as List)
            (
              id: p['id'] as String,
              name: (p['full_name'] as String?)?.trim().isNotEmpty == true
                  ? (p['full_name'] as String).trim().split(' ').first
                  : (p['id'] == me ? context.l.dlyMe : '?'),
              account: true,
            ),
          for (final g in others as List)
            (id: g['id'] as String, name: g['name'] as String, account: false),
        ];
      });
    } catch (_) {}
  }

  String? _nameOf(String? id) {
    if (id == null) return null;
    for (final p in _people) {
      if (p.id == id) return p.name;
    }
    return null;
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

  void _snack(String text, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(text), action: action, persist: false),
      );
  }

  Future<void> _edit([Medicine? med]) async {
    final r = await showModalBottomSheet<_EditResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) =>
          _MedicineSheet(homeId: widget.homeId, med: med, people: _people),
    );
    if (r == null) return;
    try {
      if (r.delete && med?.id != null) {
        await _delete(med!);
        return;
      }
      if (r.med == null) return;
      final saved = await _svc.save(r.med!);
      HapticFeedback.lightImpact();
      await _load();
      // Recién apuntado sin fecha: se recuerda mirarla en la caja.
      if (med == null && saved.expiresOn == null && mounted) {
        _snack(context.l.medNoDateHint);
      }
    } catch (e) {
      _fail(e);
    }
  }

  /// "+": escribirlo o hacer foto de la caja.
  Future<void> _addOptions() async {
    final l = context.l;
    final choice = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l.medPhotoCamera),
              subtitle: Text(l.medPhotoCameraSub),
              onTap: () => Navigator.pop(ctx, 'camera'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l.medPhotoGallery),
              onTap: () => Navigator.pop(ctx, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(l.medWriteIt),
              onTap: () => Navigator.pop(ctx, 'write'),
            ),
          ],
        ),
      ),
    );
    if (!mounted || choice == null) return;
    switch (choice) {
      case 'write':
        await _edit();
      case 'camera':
        await _fromPhoto(ImageSource.camera);
      default:
        await _fromPhoto(ImageSource.gallery);
    }
  }

  /// Foto de una o varias cajas: se lee lo impreso, se revisa y se guarda.
  Future<void> _fromPhoto(ImageSource source) async {
    final l = context.l;
    List<Medicine> found;
    String note = '';
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      setState(() {
        _reading = true;
        _photo = bytes;
      });
      final res = await _client.functions.invoke(
        'analyze-meal',
        body: {
          'mode': 'medicine',
          'image_base64': base64Encode(bytes),
          'mime_type': file.mimeType ?? 'image/jpeg',
          ...HomeCountry.aiLocale,
        },
      );
      final data = res.data;
      if (data is! Map || data['meal'] is! Map) {
        throw _errorFrom(data) ?? l.medPhotoNone;
      }
      final result = Map<String, dynamic>.from(data['meal'] as Map);
      note = '${result['note'] ?? ''}'.trim();
      found = medicinesFromPhoto(
        result,
        homeId: widget.homeId,
        guess: guessForm,
      );
    } on FunctionException catch (e) {
      _fail(_errorFrom(e.details) ?? l.medPhotoNone);
      return;
    } catch (e) {
      _fail(e is String ? e : friendlyError(e, l.medPhotoNone));
      return;
    } finally {
      if (mounted) setState(() => _reading = false);
    }
    if (!mounted) return;
    if (found.isEmpty) {
      _snack(note.isNotEmpty ? note : l.medPhotoNone);
      return;
    }
    final have = {for (final m in _meds) normalizeCategoryText(m.name): m};
    final chosen = await showModalBottomSheet<List<Medicine>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _PhotoReviewSheet(
        found: found,
        note: note,
        have: have.keys.toSet(),
        people: _people,
        homeId: widget.homeId,
      ),
    );
    if (chosen == null || chosen.isEmpty) return;
    try {
      for (final m in chosen) {
        final old = have[normalizeCategoryText(m.name)];
        await _svc.save(old == null ? m : mergeBox(old, m));
      }
      HapticFeedback.lightImpact();
      await _load();
      if (mounted) _snack(l.medPhotoSaved(chosen.length));
    } catch (e) {
      _fail(e);
      await _load();
    }
  }

  String? _errorFrom(dynamic d) {
    if (d is Map && d['error'] != null) return d['error'].toString();
    if (d is String && d.trim().isNotEmpty) {
      try {
        final m = jsonDecode(d);
        if (m is Map && m['error'] != null) return m['error'].toString();
      } catch (_) {}
      return d;
    }
    return null;
  }

  Future<void> _delete(Medicine med) async {
    final l = context.l;
    try {
      await _svc.delete(med.id!);
      HapticFeedback.mediumImpact();
      await _load();
      await Reminders.sync(_client);
      if (!mounted) return;
      _snack(
        l.medRemoved(med.name),
        action: SnackBarAction(
          label: l.undo,
          onPressed: () async {
            try {
              await _svc.save(Medicine.fromMap({...med.toMap(), 'id': null}));
            } catch (_) {}
            await _load();
          },
        ),
      );
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _takeOne(Medicine med) async {
    final after = med.takeOne();
    HapticFeedback.selectionClick();
    setState(() => _meds = [for (final m in _meds) m.id == med.id ? after : m]);
    try {
      await _svc.setUnits(med, after.unitsLeft);
      if (!mounted) return;
      if (after.isLow && !med.isLow) {
        _offerShopping(after);
        return;
      }
      _snack(
        context.l.medLeft(_num(after.unitsLeft ?? 0)),
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () async {
            try {
              await _svc.setUnits(med, med.unitsLeft);
            } catch (_) {}
            await _load();
          },
        ),
      );
    } catch (e) {
      _fail(e);
      await _load();
    }
  }

  void _offerShopping(Medicine med) {
    final l = context.l;
    _snack(
      l.medRunningLow(med.name),
      action: SnackBarAction(
        label: l.petToShopping,
        onPressed: () => _toShopping(med),
      ),
    );
  }

  Future<void> _toShopping(Medicine med) async {
    HapticFeedback.lightImpact();
    try {
      await _svc.toShopping(med);
      if (mounted) _snack(context.l.medAddedToShopping(med.name));
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _remind(Medicine med) async {
    final current = [
      for (final r in _reminders)
        if (r.medicineId == med.id) r,
    ];
    final r = await showModalBottomSheet<_ReminderResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _ReminderSheet(
        med: med,
        reminder: current.isEmpty ? null : current.first,
      ),
    );
    if (r == null) return;
    try {
      if (r.delete && current.isNotEmpty) {
        await _svc.deleteReminder(current.first.id!);
      } else if (r.reminder != null) {
        await _svc.saveReminder(r.reminder!);
      }
      HapticFeedback.lightImpact();
      await _load();
      // Programa ya los avisos del móvil, sin esperar a salir de la app.
      await Reminders.sync(_client);
      if (!mounted) return;
      _snack(r.delete ? context.l.medReminderOff : context.l.medReminderOn);
    } catch (e) {
      _fail(e);
    }
  }

  Widget _row(Medicine med) {
    final l = context.l;
    final today = DateTime.now();
    final expiry = med.expiry(today);
    final who = _nameOf(med.forId);
    final mine = _reminders.where((r) => r.medicineId == med.id).firstOrNull;
    final alert = expiry == MedExpiry.expired
        ? AppColors.expired
        : expiry == MedExpiry.soon || med.isLow
        ? AppColors.soon
        : null;
    final parts = <String>[
      ?who,
      if (med.unitsLeft != null)
        med.unitsLeft! <= 0 ? l.medNoneLeft : l.medLeft(_num(med.unitsLeft!)),
      switch (expiry) {
        MedExpiry.expired => l.medExpired(medMonth(context, med.expiresOn!)),
        MedExpiry.unknown => l.medNoDate,
        _ => l.medExpires(medMonth(context, med.expiresOn!)),
      },
    ];
    final bg = alert == null ? AppColors.sageBg : alert.withValues(alpha: 0.14);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.md),
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(14, 6, 4, 6),
        leading: CircleAvatar(
          radius: 21,
          backgroundColor: bg,
          child: Icon(medFormIcon(med.form), color: alert ?? AppColors.sage),
        ),
        title: Row(
          children: [
            Flexible(
              child: Text(
                med.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.titleSmall,
              ),
            ),
            if (mine != null) ...[
              const SizedBox(width: 6),
              Tooltip(
                message: l.medReminderTip(mine.times.join(', ')),
                child: Icon(
                  Icons.notifications_active_outlined,
                  size: 16,
                  color: AppColors.inkMuted,
                ),
              ),
            ],
          ],
        ),
        subtitle: Text(
          parts.join(' · '),
          style: AppTextStyles.labelMuted.copyWith(
            color: alert,
            fontWeight: alert != null ? FontWeight.w700 : null,
          ),
        ),
        trailing: PopupMenuButton<String>(
          tooltip: l.medActions,
          onSelected: (v) => switch (v) {
            'take' => _takeOne(med),
            'shop' => _toShopping(med),
            'remind' => _remind(med),
            'edit' => _edit(med),
            _ => _delete(med),
          },
          itemBuilder: (_) => [
            if (med.unitsLeft != null && med.unitsLeft! > 0)
              PopupMenuItem(value: 'take', child: Text(l.medTakeOne)),
            PopupMenuItem(value: 'shop', child: Text(l.petToShopping)),
            // Caducado no se toma: sin aviso nuevo (el que hubiera se puede
            // seguir cambiando o quitando).
            if (expiry != MedExpiry.expired || mine != null)
              PopupMenuItem(
                value: 'remind',
                child: Text(mine == null ? l.medRemind : l.medRemindEdit),
              ),
            PopupMenuItem(value: 'edit', child: Text(l.edit)),
            PopupMenuItem(value: 'delete', child: Text(l.delete)),
          ],
        ),
        onTap: () => _edit(med),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final today = DateTime.now();
    final sorted = sortCabinet(_meds, today);
    final whoIds = {for (final m in _meds) m.forId};
    final showFilter = whoIds.any((id) => id != null);
    final shown = [
      for (final m in sorted)
        if (_who == null || (_who == '' ? m.forId == null : m.forId == _who)) m,
    ];
    final s = summarizeCabinet(_meds, today);
    return SectionScope.wrap(
      context,
      section: AppSection.casa,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          title: Text(l.medTitle),
          actions: [
            if (_meds.isNotEmpty)
              IconButton(
                tooltip: l.medAdd,
                icon: const Icon(Icons.add_rounded),
                onPressed: _addOptions,
              ),
          ],
        ),
        body: _reading
            ? _ReadingBox(photo: _photo)
            : _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? ErrorView(error: _error)
            : _meds.isEmpty
            ? EmptyState(
                image: 'assets/images/vacio_botiquin.png',
                title: l.medEmptyTitle,
                message: l.medEmptyMsg,
                actionLabel: l.medAdd,
                actionIcon: Icons.add_rounded,
                onAction: _addOptions,
              )
            : RefreshIndicator(
                onRefresh: _load,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                  children: [
                    _Header(summary: s),
                    if (showFilter) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final (id, label) in <(String?, String)>[
                            (null, l.medAll),
                            if (whoIds.contains(null)) ('', l.medForAll),
                            for (final p in _people)
                              if (whoIds.contains(p.id)) (p.id, p.name),
                          ])
                            ChoiceChip(
                              label: Text(label),
                              selected: _who == id,
                              onSelected: (_) => setState(() => _who = id),
                            ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),
                    for (final m in shown) _row(m),
                    if (s.expired > 0) ...[
                      const SizedBox(height: 4),
                      _Note(
                        icon: Icons.recycling_rounded,
                        text: l.medExpiredNote,
                      ),
                    ],
                    const SizedBox(height: 8),
                    _Note(
                      icon: Icons.info_outline_rounded,
                      text: l.medNoAdvice,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.summary});

  final CabinetSummary summary;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final s = summary;
    final lines = [
      if (s.expired > 0) (l.medCountExpired(s.expired), AppColors.expired),
      if (s.soon > 0) (l.medCountSoon(s.soon), AppColors.soon),
      if (s.low > 0) (l.medCountLow(s.low), AppColors.soon),
    ];
    return Row(
      children: [
        if (!AppColors.sober) ...[
          Image.asset(
            'assets/images/zona_botiquin.png',
            width: 72,
            height: 72,
            cacheWidth: 216,
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.medCount(s.count), style: AppTextStyles.title),
              const SizedBox(height: 2),
              if (lines.isEmpty)
                Text(l.medAllGood, style: AppTextStyles.labelMuted)
              else
                for (final (text, color) in lines)
                  Text(
                    text,
                    style: AppTextStyles.labelMuted.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.inkMuted),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: AppTextStyles.labelMuted)),
      ],
    ),
  );
}

class _EditResult {
  const _EditResult({this.med, this.delete = false});
  final Medicine? med;
  final bool delete;
}

class _MedicineSheet extends StatefulWidget {
  const _MedicineSheet({required this.homeId, required this.people, this.med});

  final String homeId;
  final Medicine? med;
  final List<_Person> people;

  @override
  State<_MedicineSheet> createState() => _MedicineSheetState();
}

class _MedicineSheetState extends State<_MedicineSheet> {
  late final _name = TextEditingController(text: widget.med?.name ?? '');
  late final _left = TextEditingController(
    text: widget.med?.unitsLeft == null ? '' : _num(widget.med!.unitsLeft!),
  );
  late final _pack = TextEditingController(
    text: widget.med?.packUnits == null ? '' : _num(widget.med!.packUnits!),
  );
  late final _low = TextEditingController(
    text: widget.med?.lowAt == null ? '' : _num(widget.med!.lowAt!),
  );
  late final _notes = TextEditingController(text: widget.med?.notes ?? '');
  late String _form = widget.med?.form ?? 'pills';
  late String? _for = widget.med?.forId;
  late DateTime? _expires = widget.med?.expiresOn;

  @override
  void dispose() {
    _name.dispose();
    _left.dispose();
    _pack.dispose();
    _low.dispose();
    _notes.dispose();
    super.dispose();
  }

  double? _parse(TextEditingController c) =>
      double.tryParse(c.text.trim().replaceAll(',', '.'));

  Future<void> _pickExpiry() async {
    final d = await showModalBottomSheet<DateTime>(
      context: context,
      useSafeArea: true,
      builder: (_) => _MonthPicker(initial: _expires),
    );
    if (d != null) setState(() => _expires = d);
  }

  void _save() {
    if (_name.text.trim().isEmpty) return;
    final person = widget.people.where((p) => p.id == _for).firstOrNull;
    final left = _parse(_left);
    Navigator.of(context).pop(
      _EditResult(
        med: Medicine(
          id: widget.med?.id,
          homeId: widget.homeId,
          name: _name.text,
          form: _form,
          unitsLeft: left == null || left < 0 ? null : left,
          packUnits: switch (_parse(_pack)) {
            final p? when p > 0 => p,
            _ => null,
          },
          lowAt: switch (_parse(_low)) {
            final p? when p >= 0 => p,
            _ => null,
          },
          expiresOn: _expires,
          forUser: person != null && person.account ? person.id : null,
          forPerson: person != null && !person.account ? person.id : null,
          notes: _notes.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final numeric = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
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
          Text(
            widget.med?.id == null ? l.medAdd : l.edit,
            style: AppTextStyles.sheetTitle,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: widget.med == null,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.medName),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in Medicine.forms)
                ChoiceChip(
                  avatar: Icon(medFormIcon(f), size: 18),
                  label: Text(l.medForm(f)),
                  selected: _form == f,
                  onSelected: (_) => setState(() => _form = f),
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickExpiry,
            icon: const Icon(Icons.event_outlined),
            label: Text(
              _expires == null
                  ? l.medPickExpiry
                  : l.medExpires(medMonth(context, _expires!)),
            ),
          ),
          if (widget.people.length > 1) ...[
            const SizedBox(height: 16),
            Text(l.medFor, style: AppTextStyles.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text(l.medForAll),
                  selected: _for == null,
                  onSelected: (_) => setState(() => _for = null),
                ),
                for (final p in widget.people)
                  ChoiceChip(
                    label: Text(p.name),
                    selected: _for == p.id,
                    onSelected: (_) => setState(() => _for = p.id),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 20),
          Text(l.medHowMany, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _left,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: numeric,
                  decoration: InputDecoration(labelText: l.medUnitsLeft),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _pack,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: numeric,
                  decoration: InputDecoration(labelText: l.medPackUnits),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _low,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: numeric,
            decoration: InputDecoration(labelText: l.medLowAt),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            textCapitalization: TextCapitalization.sentences,
            maxLength: 300,
            decoration: InputDecoration(labelText: l.medNotes),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _save, child: Text(l.save)),
          if (widget.med?.id != null)
            TextButton(
              onPressed: () =>
                  Navigator.of(context).pop(const _EditResult(delete: true)),
              child: Text(l.delete, style: TextStyle(color: AppColors.expired)),
            ),
        ],
      ),
    );
  }
}

/// Mes y año de caducidad, como en la caja. Devuelve el último día del mes.
class _MonthPicker extends StatefulWidget {
  const _MonthPicker({this.initial});

  final DateTime? initial;

  @override
  State<_MonthPicker> createState() => _MonthPickerState();
}

class _MonthPickerState extends State<_MonthPicker> {
  final _now = DateTime.now();
  late int _year = widget.initial?.year ?? _now.year + 1;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final years = [for (var y = _now.year - 1; y <= _now.year + 5; y++) y];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.medExpiryTitle, style: AppTextStyles.sheetTitle),
          const SizedBox(height: 4),
          Text(l.medExpiryHint, style: AppTextStyles.labelMuted),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final y in years)
                ChoiceChip(
                  label: Text('$y'),
                  selected: _year == y,
                  onSelected: (_) => setState(() => _year = y),
                ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.2,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (var m = 1; m <= 12; m++)
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor:
                        widget.initial?.year == _year &&
                            widget.initial?.month == m
                        ? AppColors.sageBg
                        : null,
                  ),
                  onPressed: () =>
                      Navigator.of(context).pop(DateTime(_year, m + 1, 0)),
                  child: Text(
                    DateFormat.MMM(locale).format(DateTime(_year, m)),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReminderResult {
  const _ReminderResult({this.reminder, this.delete = false});
  final MedReminder? reminder;
  final bool delete;
}

/// Aviso de toma: horas, lo que se toma y hasta cuándo. Solo lo ve quien
/// lo pone. Las horas y la dosis las dice el médico, no la app.
class _ReminderSheet extends StatefulWidget {
  const _ReminderSheet({required this.med, this.reminder});

  final Medicine med;
  final MedReminder? reminder;

  @override
  State<_ReminderSheet> createState() => _ReminderSheetState();
}

class _ReminderSheetState extends State<_ReminderSheet> {
  late final _dose = TextEditingController(text: widget.reminder?.dose ?? '');
  late List<String> _times = [...?widget.reminder?.times];
  late DateTime? _until = widget.reminder?.untilOn;

  @override
  void dispose() {
    _dose.dispose();
    super.dispose();
  }

  Future<void> _addTime() async {
    final last = _times.isEmpty ? null : parseTime(_times.last);
    final t = await showTimePicker(
      context: context,
      initialTime: last == null
          ? const TimeOfDay(hour: 9, minute: 0)
          : TimeOfDay(hour: (last.$1 + 8) % 24, minute: last.$2),
    );
    if (t == null) return;
    final s = formatTime(t.hour, t.minute);
    if (_times.contains(s) || _times.length >= 6) return;
    setState(() => _times = [..._times, s]..sort());
  }

  Future<void> _pickUntil() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _until ?? now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (d != null) setState(() => _until = d);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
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
          Text(l.medRemindTitle, style: AppTextStyles.sheetTitle),
          const SizedBox(height: 4),
          Text(
            '${widget.med.name} · ${l.medRemindPrivate}',
            style: AppTextStyles.labelMuted,
          ),
          const SizedBox(height: 16),
          Text(l.medRemindTimes, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in _times)
                InputChip(
                  label: Text(t),
                  onDeleted: () =>
                      setState(() => _times = [..._times]..remove(t)),
                ),
              if (_times.length < 6)
                ActionChip(
                  avatar: const Icon(Icons.add_rounded, size: 18),
                  label: Text(l.medRemindAddTime),
                  onPressed: _addTime,
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _dose,
            maxLength: 40,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.medDose),
          ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickUntil,
                  icon: const Icon(Icons.event_outlined),
                  label: Text(
                    _until == null
                        ? l.medRemindNoEnd
                        : l.medRemindUntil(
                            DateFormat.MMMd(locale).format(_until!),
                          ),
                  ),
                ),
              ),
              if (_until != null)
                IconButton(
                  tooltip: l.medRemindNoEnd,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => setState(() => _until = null),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l.medNoAdvice, style: AppTextStyles.labelMuted),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _times.isEmpty
                ? null
                : () => Navigator.of(context).pop(
                    _ReminderResult(
                      reminder: MedReminder(
                        id: widget.reminder?.id,
                        homeId: widget.med.homeId,
                        medicineId: widget.med.id!,
                        times: _times,
                        dose: _dose.text,
                        untilOn: _until,
                      ),
                    ),
                  ),
            child: Text(l.save),
          ),
          if (widget.reminder != null)
            TextButton(
              onPressed: () => Navigator.of(
                context,
              ).pop(const _ReminderResult(delete: true)),
              child: Text(
                l.medRemindRemove,
                style: TextStyle(color: AppColors.expired),
              ),
            ),
        ],
      ),
    );
  }
}

/// Mientras se lee la foto: la foto y una línea de qué pasa.
class _ReadingBox extends StatelessWidget {
  const _ReadingBox({this.photo});

  final Uint8List? photo;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (photo != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Image.memory(
                photo!,
                height: 220,
                fit: BoxFit.cover,
                cacheHeight: 660,
              ),
            ),
          const SizedBox(height: 20),
          const SizedBox(width: 180, child: LinearProgressIndicator()),
          const SizedBox(height: 12),
          Text(context.l.medPhotoReading, style: AppTextStyles.bodyMuted),
        ],
      ),
    ),
  );
}

/// Lo leído en la foto: se marca qué guardar y se toca para corregirlo.
class _PhotoReviewSheet extends StatefulWidget {
  const _PhotoReviewSheet({
    required this.found,
    required this.note,
    required this.have,
    required this.people,
    required this.homeId,
  });

  final List<Medicine> found;
  final String note;

  /// Nombres (normalizados) que ya están en el botiquín: se suman.
  final Set<String> have;
  final List<_Person> people;
  final String homeId;

  @override
  State<_PhotoReviewSheet> createState() => _PhotoReviewSheetState();
}

class _PhotoReviewSheetState extends State<_PhotoReviewSheet> {
  late final _rows = [for (final m in widget.found) m];
  late final _on = [for (final _ in widget.found) true];

  Future<void> _edit(int i) async {
    final r = await showModalBottomSheet<_EditResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _MedicineSheet(
        homeId: widget.homeId,
        med: _rows[i],
        people: widget.people,
      ),
    );
    if (r?.med != null) setState(() => _rows[i] = r!.med!);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final count = _on.where((v) => v).length;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.medPhotoReview, style: AppTextStyles.sheetTitle),
            const SizedBox(height: 4),
            Text(
              widget.note.isNotEmpty ? widget.note : l.medPhotoReviewSub,
              style: AppTextStyles.labelMuted,
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (var i = 0; i < _rows.length; i++) _row(context, i),
                ],
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: count == 0
                  ? null
                  : () => Navigator.of(context).pop([
                      for (var i = 0; i < _rows.length; i++)
                        if (_on[i]) _rows[i],
                    ]),
              child: Text(l.medPhotoSave(count)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, int i) {
    final l = context.l;
    final m = _rows[i];
    final known = widget.have.contains(normalizeCategoryText(m.name));
    final parts = [
      if (known) l.medPhotoAdds,
      if (m.packUnits != null) l.medPhotoBox(_num(m.packUnits!)),
      m.expiresOn == null
          ? l.medPhotoNoDate
          : l.medExpires(medMonth(context, m.expiresOn!)),
    ];
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Checkbox(
        value: _on[i],
        onChanged: (v) => setState(() => _on[i] = v ?? false),
      ),
      title: Text(m.name, style: AppTextStyles.titleSmall),
      subtitle: Text(
        parts.join(' · '),
        style: AppTextStyles.labelMuted.copyWith(
          color: m.expiresOn == null ? AppColors.soon : null,
        ),
      ),
      trailing: IconButton(
        tooltip: l.edit,
        icon: const Icon(Icons.edit_outlined),
        onPressed: () => _edit(i),
      ),
      onTap: () => _edit(i),
    );
  }
}
