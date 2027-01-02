import 'utils/calendar_days.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'l10n/l10n.dart';
import 'models/home_extras.dart';
import 'services/home_extras.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'widgets/home/module_header.dart';
import 'utils/friendly_error.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';
import 'utils/quick_capture.dart' show CaptureTarget;
import 'widgets/quick_capture_sheet.dart' show saveCapture;

/// "Cada mes", "Cada 3 meses", "Cada año".
String careRhythm(AppLocalizations l, int months) =>
    months == 12 ? l.careYear : l.careEvery(months);

IconData petIcon(String kind) => switch (kind) {
  'bird' => Icons.flutter_dash_rounded,
  'fish' => Icons.set_meal_rounded,
  'rodent' => Icons.cruelty_free_rounded,
  _ => Icons.pets_rounded,
};

/// Fecha corta ("12 mar") en el idioma de la app.
String shortDate(BuildContext context, DateTime d) =>
    DateFormat.MMMd(Localizations.localeOf(context).toString()).format(d);

/// Cuándo toca algo, dicho como en Hoy: "Hoy", "Mañana", "En 3 días",
/// "Tocaba el 2 dic" o "Toca el 20 dic".
String dueLabel(BuildContext context, DateTime on, {DateTime? now}) {
  final l = context.l;
  final t = now ?? DateTime.now();
  final today = DateTime(t.year, t.month, t.day);
  final d = DateTime(on.year, on.month, on.day);
  final days = calendarDays(today, d);
  if (days < 0) return l.careOverdue(shortDate(context, d));
  if (days == 0) return l.xtDueToday;
  if (days == 1) return l.xtDueTomorrow;
  if (days <= 7) return l.xtDueIn(days);
  return l.careDueOn(shortDate(context, d));
}

/// Mascotas de la casa: su comida (a la compra antes de que se acabe), su
/// veterinario y los cuidados que se repiten, con "Hecho" y aviso.
class PetsScreen extends StatefulWidget {
  const PetsScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  final _client = Supabase.instance.client;
  late final _svc = HomeExtras(_client);
  List<Pet> _pets = const [];
  List<PetCare> _care = const [];
  bool _loading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final r = await Future.wait<List<Object>>([
        _svc.pets(widget.homeId),
        _svc.care(widget.homeId),
      ]);
      if (!mounted) return;
      setState(() {
        _pets = r[0].cast<Pet>();
        _care = r[1].cast<PetCare>();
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

  void _snack(String text, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(text), action: action, persist: false),
      );
  }

  Future<void> _editPet([Pet? pet]) async {
    final r = await showModalBottomSheet<Pet>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _PetSheet(homeId: widget.homeId, pet: pet),
    );
    if (r == null) return;
    try {
      if (pet?.id == null) {
        final row = await _client
            .from('pets')
            .insert(r.toMap())
            .select()
            .single();
        HapticFeedback.lightImpact();
        await _load();
        // Recién añadida, se ofrece apuntar su primer cuidado.
        if (mounted) await _addCare(Pet.fromMap(row));
      } else {
        await _client.from('pets').update(r.toMap()).eq('id', pet!.id!);
        HapticFeedback.lightImpact();
        await _load();
      }
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _deletePet(Pet pet) async {
    final l = context.l;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.petDeleteQ(pet.name)),
        content: Text(l.petDeleteBody),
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
      await _client.from('pets').delete().eq('id', pet.id!);
      HapticFeedback.mediumImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _addCare(Pet pet, {PetCare? care}) async {
    final r = await showModalBottomSheet<_CareResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _CareSheet(
        pet: pet,
        care: care,
        existing: {
          for (final c in _care)
            if (c.petId == pet.id) c.title.toLowerCase(),
        },
      ),
    );
    if (r == null) return;
    try {
      if (r.delete && care?.id != null) {
        await _client.from('pet_care').delete().eq('id', care!.id!);
      } else if (r.care != null && care?.id == null) {
        await _client.from('pet_care').insert(r.care!.toMap());
      } else if (r.care != null) {
        await _client
            .from('pet_care')
            .update(r.care!.toMap())
            .eq('id', care!.id!);
      }
      HapticFeedback.lightImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _careDone(PetCare c) async {
    final l = context.l;
    HapticFeedback.mediumImpact();
    final now = DateTime.now();
    final done = c.doneOn(now);
    setState(() => _care = [for (final x in _care) x.id == c.id ? done : x]);
    try {
      await _svc.markCareDone(c, now);
      if (!mounted) return;
      _snack(
        done.nextDue == null
            ? l.careDoneOnce(c.title)
            : l.careDoneSnack(c.title, shortDate(context, done.nextDue!)),
        action: SnackBarAction(
          label: l.undo,
          onPressed: () async {
            try {
              await _svc.undoCare(c);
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

  Future<void> _foodToShopping(Pet pet) async {
    final user = _client.auth.currentUser;
    final food = pet.foodName;
    if (user == null || food == null) return;
    HapticFeedback.lightImpact();
    try {
      await saveCapture(
        _client,
        target: CaptureTarget.shopping,
        items: [food],
        homeId: widget.homeId,
        userId: user.id,
      );
      await _svc.foodBought(pet, DateTime.now());
      await _load();
      if (!mounted) return;
      _snack(context.l.petAddedToShopping(food));
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _call(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone.replaceAll(' ', ''));
    var ok = false;
    try {
      ok = await launchUrl(uri);
    } catch (_) {}
    if (!ok) {
      await Clipboard.setData(ClipboardData(text: phone));
      if (mounted) _snack(context.l.hiCopied);
    }
  }

  String _age(Pet p) {
    final kind = context.l.petKind(p.kind);
    final b = p.birthDate;
    if (b == null) return kind;
    final now = DateTime.now();
    var months = (now.year - b.year) * 12 + now.month - b.month;
    if (now.day < b.day) months--;
    if (months < 0) months = 0;
    final age = months < 24
        ? context.l.ageMonths(months)
        : context.l.ageYears(months ~/ 12);
    return '$kind · $age';
  }

  Widget _line({
    required IconData icon,
    required String title,
    String? sub,
    bool alert = false,
    Widget? trailing,
    VoidCallback? onTap,
  }) => ListTile(
    contentPadding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
    leading: Icon(icon, color: alert ? AppColors.expired : AppColors.inkMuted),
    title: Text(title, style: AppTextStyles.titleSmall),
    subtitle: sub == null || sub.isEmpty
        ? null
        : Text(
            sub,
            style: AppTextStyles.labelMuted.copyWith(
              color: alert ? AppColors.expired : null,
              fontWeight: alert ? FontWeight.w700 : null,
            ),
          ),
    trailing: trailing,
    onTap: onTap,
  );

  Widget _petCard(Pet pet) {
    final l = context.l;
    final care =
        [
          for (final c in _care)
            if (c.petId == pet.id) c,
        ]..sort((a, b) {
          final x = a.nextDue, y = b.nextDue;
          if (x == null) return y == null ? 0 : 1;
          if (y == null) return -1;
          return x.compareTo(y);
        });
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final runsOut = pet.foodRunsOut;
    final foodLow =
        runsOut != null &&
        !runsOut.subtract(const Duration(days: 3)).isAfter(today);
    final hasVet =
        (pet.vetName ?? '').isNotEmpty || (pet.vetPhone ?? '').isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 4, 4),
            leading: CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.peachBg,
              child: Icon(petIcon(pet.kind), color: AppColors.peach),
            ),
            title: Text(pet.name, style: AppTextStyles.title),
            subtitle: Text(_age(pet), style: AppTextStyles.labelMuted),
            trailing: PopupMenuButton<String>(
              onSelected: (v) => v == 'edit' ? _editPet(pet) : _deletePet(pet),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l.edit)),
                PopupMenuItem(value: 'delete', child: Text(l.delete)),
              ],
            ),
          ),
          const Divider(height: 1, indent: 16),
          for (final c in care)
            _line(
              icon: Icons.event_repeat_rounded,
              title: c.title,
              sub: [
                if (c.nextDue != null) dueLabel(context, c.nextDue!),
                if (c.everyMonths != null) careRhythm(l, c.everyMonths!),
              ].join(' · '),
              alert: c.nextDue != null && c.nextDue!.isBefore(today),
              // "Hecho" solo cuando ya se acerca.
              trailing:
                  c.nextDue != null && calendarDays(today, c.nextDue!) <= 30
                  ? TextButton(
                      onPressed: () => _careDone(c),
                      child: Text(l.careDone),
                    )
                  : null,
              onTap: () => _addCare(pet, care: c),
            ),
          if ((pet.foodName ?? '').isNotEmpty)
            _line(
              icon: Icons.rice_bowl_outlined,
              title: pet.foodName!,
              sub: runsOut == null
                  ? null
                  : foodLow
                  ? l.petFoodOut
                  : l.petFoodRunsOut(shortDate(context, runsOut)),
              alert: foodLow,
              trailing: TextButton(
                onPressed: () => _foodToShopping(pet),
                child: Text(l.petToShopping),
              ),
              onTap: () => _editPet(pet),
            ),
          if (hasVet)
            _line(
              icon: Icons.local_hospital_outlined,
              title: (pet.vetName ?? '').isNotEmpty ? pet.vetName! : l.petVet,
              sub: pet.vetPhone,
              trailing: (pet.vetPhone ?? '').isEmpty
                  ? null
                  : IconButton(
                      tooltip: l.petCall,
                      icon: Icon(Icons.call_outlined, color: AppColors.sage),
                      onPressed: () => _call(pet.vetPhone!),
                    ),
              onTap: () => _editPet(pet),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  avatar: const Icon(Icons.add_rounded, size: 18),
                  label: Text(l.petCareAdd),
                  onPressed: () => _addCare(pet),
                ),
                if ((pet.foodName ?? '').isEmpty)
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l.petAddFood),
                    onPressed: () => _editPet(pet),
                  ),
                if (!hasVet)
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l.petAddVet),
                    onPressed: () => _editPet(pet),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SectionScope.wrap(
      context,
      section: AppSection.casa,
      child: _scaffold(l),
    );
  }

  Widget _scaffold(AppLocalizations l) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(l.xtPets),
        actions: [
          if (_pets.isNotEmpty)
            IconButton(
              tooltip: l.petAdd,
              icon: const Icon(Icons.add_rounded),
              onPressed: _editPet,
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorView(error: _error)
          : _pets.isEmpty
          ? EmptyState(
              image: 'assets/images/casa_mascotas.png',
              title: l.petEmptyTitle,
              message: l.petEmptyMsg,
              actionLabel: l.petAdd,
              actionIcon: Icons.add_rounded,
              onAction: _editPet,
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                children: [
                  ModuleHeader(
                    image: 'assets/images/casa_mascotas.png',
                    icon: Icons.pets_rounded,
                    title: l.modPetsCount(_pets.length),
                    subtitle: l.modPetsSub,
                  ),
                  for (final p in _pets) _petCard(p),
                ],
              ),
            ),
    );
  }
}

class _PetSheet extends StatefulWidget {
  const _PetSheet({required this.homeId, this.pet});

  final String homeId;
  final Pet? pet;

  @override
  State<_PetSheet> createState() => _PetSheetState();
}

class _PetSheetState extends State<_PetSheet> {
  late final _name = TextEditingController(text: widget.pet?.name ?? '');
  late final _food = TextEditingController(text: widget.pet?.foodName ?? '');
  late final _days = TextEditingController(
    text: widget.pet?.foodDays?.toString() ?? '',
  );
  late final _vet = TextEditingController(text: widget.pet?.vetName ?? '');
  late final _phone = TextEditingController(text: widget.pet?.vetPhone ?? '');
  late String _kind = widget.pet?.kind ?? 'dog';
  late DateTime? _birth = widget.pet?.birthDate;

  @override
  void dispose() {
    _name.dispose();
    _food.dispose();
    _days.dispose();
    _vet.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pickBirth() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _birth ?? DateTime(now.year - 2, now.month, now.day),
      firstDate: DateTime(now.year - 40),
      lastDate: now,
    );
    if (d != null) setState(() => _birth = d);
  }

  void _save() {
    if (_name.text.trim().isEmpty) return;
    final days = int.tryParse(_days.text.trim());
    final food = _food.text.trim();
    final old = widget.pet;
    Navigator.of(context).pop(
      Pet(
        id: old?.id,
        homeId: widget.homeId,
        name: _name.text,
        kind: _kind,
        birthDate: _birth,
        foodName: food,
        foodDays: days == null || days < 1 ? null : days.clamp(1, 365),
        // Al apuntar la comida por primera vez se cuenta desde hoy.
        foodBoughtOn:
            old?.foodBoughtOn ??
            (food.isNotEmpty && days != null ? DateTime.now() : null),
        vetName: _vet.text,
        vetPhone: _phone.text,
        notes: old?.notes,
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
          Text(
            widget.pet == null ? l.petAdd : l.edit,
            style: AppTextStyles.sheetTitle,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: widget.pet == null,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l.petName),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final k in Pet.kinds)
                ChoiceChip(
                  avatar: Icon(petIcon(k), size: 18),
                  label: Text(l.petKind(k)),
                  selected: _kind == k,
                  onSelected: (_) => setState(() => _kind = k),
                ),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _pickBirth,
            icon: const Icon(Icons.cake_outlined),
            label: Text(
              _birth == null
                  ? l.petBirth
                  : DateFormat.yMMMd(
                      Localizations.localeOf(context).toString(),
                    ).format(_birth!),
            ),
          ),
          const SizedBox(height: 20),
          Text(l.petFood, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          TextField(
            controller: _food,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.petFoodHint),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _days,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: l.petFoodDays),
          ),
          const SizedBox(height: 20),
          Text(l.petVet, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          TextField(
            controller: _vet,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.petVetName),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(labelText: l.hiFieldPhone),
          ),
          const SizedBox(height: 20),
          FilledButton(onPressed: _save, child: Text(l.save)),
        ],
      ),
    );
  }
}

class _CareResult {
  const _CareResult({this.care, this.delete = false});
  final PetCare? care;
  final bool delete;
}

/// Lo que suele tocar según el animal, con su ritmo habitual. Las fechas
/// las pone la persona (las que diga su veterinario).
List<(String, String, int?)> carePresets(BuildContext context, String pet) {
  final l = context.l;
  return switch (pet) {
    'dog' => [
      ('vaccine', l.careRabies, 12),
      ('vaccine', l.careVaccineDog, 12),
      ('deworm_in', l.careDewormIn, 3),
      ('deworm_out', l.careDewormOut, 1),
      ('checkup', l.careCheckup, 12),
      ('grooming', l.careGrooming, 2),
    ],
    'cat' => [
      ('vaccine', l.careVaccineCat, 12),
      ('deworm_in', l.careDewormIn, 3),
      ('deworm_out', l.careDewormOut, 1),
      ('checkup', l.careCheckup, 12),
    ],
    _ => [('checkup', l.careCheckup, 12)],
  };
}

class _CareSheet extends StatefulWidget {
  const _CareSheet({required this.pet, this.care, this.existing = const {}});

  final Pet pet;
  final PetCare? care;
  final Set<String> existing;

  @override
  State<_CareSheet> createState() => _CareSheetState();
}

class _CareSheetState extends State<_CareSheet> {
  late final _title = TextEditingController(text: widget.care?.title ?? '');
  late String _kind = widget.care?.kind ?? 'other';
  late int? _every = widget.care == null ? 12 : widget.care!.everyMonths;
  late DateTime? _next = widget.care?.nextDue;

  static const _rhythms = [null, 1, 2, 3, 6, 12];

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _pickNext() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _next ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 5),
    );
    if (d != null) setState(() => _next = d);
  }

  void _save() {
    if (_title.text.trim().isEmpty) return;
    Navigator.of(context).pop(
      _CareResult(
        care: PetCare(
          id: widget.care?.id,
          petId: widget.pet.id!,
          homeId: widget.pet.homeId,
          title: _title.text,
          kind: _kind,
          everyMonths: _every,
          nextDue: _next ?? DateTime.now(),
          lastDone: widget.care?.lastDone,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final presets = [
      for (final p in carePresets(context, widget.pet.kind))
        if (!widget.existing.contains(p.$2.toLowerCase())) p,
    ];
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
            widget.care == null
                ? l.careAddFor(widget.pet.name)
                : widget.care!.title,
            style: AppTextStyles.sheetTitle,
          ),
          const SizedBox(height: 4),
          Text(l.careHint, style: AppTextStyles.bodyMuted),
          if (widget.care == null && presets.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in presets)
                  ChoiceChip(
                    label: Text(p.$2),
                    selected: _title.text == p.$2,
                    onSelected: (_) => setState(() {
                      _kind = p.$1;
                      _title.text = p.$2;
                      _every = p.$3;
                    }),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          TextField(
            controller: _title,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.careWhat),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Text(l.careRhythm, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in _rhythms)
                ChoiceChip(
                  label: Text(m == null ? l.careOnce : careRhythm(l, m)),
                  selected: _every == m,
                  onSelected: (_) => setState(() => _every = m),
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickNext,
            icon: const Icon(Icons.event_outlined),
            label: Text(
              _next == null
                  ? l.careNextPick
                  : l.careNextOn(shortDate(context, _next!)),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _title.text.trim().isEmpty ? null : _save,
            child: Text(l.save),
          ),
          if (widget.care != null) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  Navigator.of(context).pop(const _CareResult(delete: true)),
              child: Text(l.delete, style: TextStyle(color: AppColors.expired)),
            ),
          ],
        ],
      ),
    );
  }
}
