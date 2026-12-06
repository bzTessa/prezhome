import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';
import '../models/home_person.dart';
import '../theme/app_theme.dart';
import '../widgets/animations/press_scale.dart';

/// Texto corto de la edad: «Bebé · 9 meses», «Niño o niña · 6 años»,
/// «Adulto».
String personAgeLabel(BuildContext context, HomePerson p, DateTime today) {
  final group = context.l.ageGroupShort(p.groupOn(today).id);
  final months = p.monthsOn(today);
  if (months == null) return group;
  final age = months < 24
      ? context.l.ageMonths(months)
      : context.l.ageYears(months ~/ 12);
  return '$group · $age';
}

/// «¿Quién vive en casa?»: tú primero y luego quien quieras, con nombre y
/// edad aproximada. Se edita en una hoja al tocar cada fila.
class MembersEditor extends StatelessWidget {
  const MembersEditor({
    super.key,
    required this.members,
    required this.onChanged,
  });

  /// El primero eres tú.
  final List<HomePerson> members;
  final ValueChanged<List<HomePerson>> onChanged;

  static Color _color(int i) => switch (i % 4) {
    0 => AppColors.terracotta,
    1 => AppColors.frost,
    2 => AppColors.sage,
    _ => AppColors.peach,
  };

  Future<void> _edit(BuildContext context, int? index) async {
    final result = await showPersonSheet(
      context,
      initial: index == null ? null : members[index],
      isMe: index == 0,
    );
    if (result == null) return;
    final next = [...members];
    if (index == null) {
      next.add(result);
    } else {
      next[index] = result;
    }
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.cardEdge),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              for (var i = 0; i < members.length; i++) ...[
                if (i > 0) Divider(height: 1, color: AppColors.line),
                _PersonRow(
                  person: members[i],
                  isMe: i == 0,
                  color: _color(i),
                  subtitle: i == 0 && members[i].name.trim().isEmpty
                      ? context.l.onbMeHint
                      : personAgeLabel(context, members[i], today),
                  onTap: () => _edit(context, i),
                  onRemove: i == 0
                      ? null
                      : () => onChanged([...members]..removeAt(i)),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (members.length < 12)
          OutlinedButton.icon(
            onPressed: () => _edit(context, null),
            icon: const Icon(Icons.add_rounded),
            label: Text(context.l.onbAddPerson),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.ink,
              backgroundColor: AppColors.card,
              minimumSize: const Size.fromHeight(52),
              side: BorderSide(color: AppColors.cardEdge, width: 1.5),
              shape: const StadiumBorder(),
              textStyle: AppTextStyles.title.copyWith(fontSize: 15),
            ),
          ),
      ],
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.person,
    required this.isMe,
    required this.color,
    required this.subtitle,
    required this.onTap,
    this.onRemove,
  });

  final HomePerson person;
  final bool isMe;
  final Color color;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final name = person.name.trim();
    final title = isMe
        ? (name.isEmpty ? context.l.onbMe : context.l.onbMeNamed(name))
        : name;
    final initial = name.isEmpty ? context.l.onbMe : name;
    return PressScale(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color,
              child: Text(
                initial.characters.first.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: AppColors.inkMuted),
                  ),
                ],
              ),
            ),
            if (onRemove != null)
              IconButton(
                tooltip: context.l.onbRemovePerson,
                onPressed: () {
                  HapticFeedback.selectionClick();
                  onRemove!();
                },
                icon: Icon(Icons.close_rounded, color: AppColors.inkMuted),
              )
            else
              Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
          ],
        ),
      ),
    );
  }
}

/// Hoja para apuntar o cambiar a una persona. Devuelve la persona o null si
/// se cierra.
Future<HomePerson?> showPersonSheet(
  BuildContext context, {
  HomePerson? initial,
  bool isMe = false,
}) => showModalBottomSheet<HomePerson>(
  context: context,
  isScrollControlled: true,
  backgroundColor: AppColors.cream,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  ),
  builder: (_) => PersonSheet(initial: initial, isMe: isMe),
);

/// Nombre, grupo de edad y, si es un peque, cuándo nació (mes para bebés,
/// año para niños).
class PersonSheet extends StatefulWidget {
  const PersonSheet({super.key, this.initial, this.isMe = false});

  final HomePerson? initial;
  final bool isMe;

  @override
  State<PersonSheet> createState() => _PersonSheetState();
}

class _PersonSheetState extends State<PersonSheet> {
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late AgeGroup _group = widget.initial?.group ?? AgeGroup.adult;
  late int? _year = widget.initial?.birthDate?.year;
  late int? _month = widget.initial?.birthDate?.month;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  bool get _valid {
    if (!widget.isMe && _name.text.trim().isEmpty) return false;
    if (_group == AgeGroup.baby) return _year != null && _month != null;
    if (_group == AgeGroup.child) return _year != null;
    return true;
  }

  HomePerson _result() => HomePerson(
    id: widget.initial?.id,
    name: _name.text.trim(),
    group: _group,
    birthDate: switch (_group) {
      AgeGroup.baby => DateTime(_year!, _month!),
      AgeGroup.child => DateTime(_year!, 7),
      _ => null,
    },
  );

  static List<int> _yearsFor(AgeGroup g, int thisYear) => g == AgeGroup.baby
      ? [for (var y = thisYear; y >= thisYear - 2; y--) y]
      : [for (var y = thisYear - 2; y >= thisYear - 13; y--) y];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final groups = widget.isMe
        ? const [AgeGroup.adult, AgeGroup.teen]
        : const [AgeGroup.adult, AgeGroup.teen, AgeGroup.child, AgeGroup.baby];
    final years = _yearsFor(_group, now.year);
    final months = [
      for (var m = 1; m <= 12; m++)
        if (_year != now.year || m <= now.month) m,
    ];
    final locale = Localizations.localeOf(context).toLanguageTag();

    Widget chip(String label, bool on, VoidCallback onTap) => ChoiceChip(
      label: Text(label),
      selected: on,
      showCheckmark: false,
      onSelected: (_) => setState(onTap),
      selectedColor: AppColors.ink,
      backgroundColor: AppColors.card,
      side: BorderSide(color: on ? AppColors.ink : AppColors.cardEdge),
      labelStyle: AppTextStyles.body.copyWith(
        fontSize: 15,
        color: on ? AppColors.cream : AppColors.ink,
        fontWeight: FontWeight.w500,
      ),
      shape: const StadiumBorder(),
    );

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          16,
          20,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _name,
                autofocus: widget.initial == null,
                textCapitalization: TextCapitalization.words,
                maxLength: 40,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: widget.isMe
                      ? context.l.onbYourName
                      : context.l.onbPersonName,
                  counterText: '',
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final g in groups)
                    chip(context.l.ageGroup(g.id), _group == g, () {
                      _group = g;
                      if (!_yearsFor(g, now.year).contains(_year)) {
                        _year = null;
                      }
                    }),
                ],
              ),
              if (_group.asksBirth) ...[
                const SizedBox(height: 16),
                Text(context.l.onbBornIn, style: AppTextStyles.bodyStrong),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final y in years)
                      chip('$y', _year == y, () {
                        _year = y;
                        if (y == now.year && (_month ?? 0) > now.month) {
                          _month = null;
                        }
                      }),
                  ],
                ),
                if (_group == AgeGroup.baby && _year != null) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final m in months)
                        chip(
                          DateFormat.MMM(locale).format(DateTime(2000, m)),
                          _month == m,
                          () => _month = m,
                        ),
                    ],
                  ),
                ],
              ],
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _valid
                      ? () => Navigator.of(context).pop(_result())
                      : null,
                  child: Text(context.l.save),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
