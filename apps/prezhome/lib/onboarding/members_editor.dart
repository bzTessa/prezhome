import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/home_person.dart';
import '../services/person_avatars.dart';
import '../theme/app_theme.dart';
import '../widgets/animations/press_scale.dart';
import '../widgets/person_avatar.dart';
import 'onboarding_widgets.dart';

/// Texto corto de la edad: «9 meses», «6 años» o, sin fecha, «Adulto».
/// Con la edad ya se entiende el grupo: «Niño o niña · 6 años» sobraba.
String personAgeLabel(BuildContext context, HomePerson p, DateTime today) {
  final months = p.monthsOn(today);
  if (months == null) return context.l.ageGroupShort(p.groupOn(today).id);
  final age = months < 24
      ? context.l.ageMonths(months)
      : context.l.ageYears(months ~/ 12);
  return age;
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
    final avatar = person.avatar ?? PersonAvatars.keyFor(person.id);
    return PressScale(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            if (avatar != null)
              PersonAvatar(name: initial, avatarKey: avatar, size: 40)
            else
              CircleAvatar(
                radius: 20,
                backgroundColor: color,
                // Sin nombre todavía, una silueta: la «T» de «Tú» parecía
                // una inicial que nadie había puesto.
                child: name.isEmpty
                    ? const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                        size: 22,
                      )
                    : Text(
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

/// Nombre, grupo de edad y, si es un peque, mes y año en que nació.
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
  late DateTime? _birth = widget.initial?.birthDate;
  late String? _avatar =
      widget.initial?.avatar ?? PersonAvatars.keyFor(widget.initial?.id);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  bool get _valid => widget.isMe || _name.text.trim().isNotEmpty;

  /// Límites de la rueda según el grupo: bebé hasta 3 años, niño de 3 a 12.
  (DateTime, DateTime) _range(AgeGroup g) {
    final now = DateTime.now();
    final thisMonth = DateTime(now.year, now.month);
    return g == AgeGroup.baby
        ? (DateTime(now.year - 3, now.month + 1), thisMonth)
        : (
            DateTime(now.year - 13, now.month + 1),
            DateTime(now.year - 3, now.month),
          );
  }

  DateTime _birthFor(AgeGroup g) {
    final (min, max) = _range(g);
    final b = _birth;
    if (b != null && !b.isBefore(min) && !b.isAfter(max)) return b;
    final now = DateTime.now();
    return g == AgeGroup.baby
        ? DateTime(now.year, now.month - 6)
        : DateTime(now.year - 6, now.month);
  }

  HomePerson _result() => HomePerson(
    id: widget.initial?.id,
    name: _name.text.trim(),
    group: _group,
    birthDate: _group.asksBirth ? _birthFor(_group) : null,
    avatar: _avatar,
  );

  static IconData _icon(AgeGroup g) => switch (g) {
    AgeGroup.adult => Icons.person_rounded,
    AgeGroup.teen => Icons.headphones_rounded,
    AgeGroup.child => Icons.backpack_rounded,
    AgeGroup.baby => Icons.child_friendly_rounded,
  };

  static Color _tone(AgeGroup g) => switch (g) {
    AgeGroup.adult => AppColors.terracotta,
    AgeGroup.teen => AppColors.frost,
    AgeGroup.child => AppColors.sage,
    AgeGroup.baby => AppColors.peach,
  };

  void _pick(AgeGroup g) => setState(() {
    HapticFeedback.selectionClick();
    _group = g;
    if (g.asksBirth) _birth = _birthFor(g);
  });

  Widget _tile(AgeGroup g) {
    final on = _group == g;
    final tone = _tone(g);
    return PressScale(
      onTap: () => _pick(g),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        decoration: BoxDecoration(
          // Elegido = tinta, como el resto del onboarding.
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: on ? AppColors.ink : AppColors.cardEdge,
            width: on ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: tone.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(_icon(g), color: tone, size: 22),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l.ageGroupShort(g.id),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 15),
                  ),
                  Text(
                    context.l.ageGroupRange(g.id),
                    style: AppTextStyles.bodyMuted.copyWith(fontSize: 12.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final groups = widget.isMe
        ? const [AgeGroup.adult, AgeGroup.teen]
        : const [AgeGroup.adult, AgeGroup.teen, AgeGroup.child, AgeGroup.baby];
    final (min, max) = _range(_group);
    final title = widget.isMe
        ? context.l.onbYou
        : (widget.initial == null
              ? context.l.onbNewPerson
              : widget.initial!.name);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.headline),
              const SizedBox(height: 14),
              TextField(
                controller: _name,
                autofocus: widget.initial == null && !widget.isMe,
                textCapitalization: TextCapitalization.words,
                maxLength: 40,
                onChanged: (_) => setState(() {}),
                style: AppTextStyles.body.copyWith(fontSize: 16),
                decoration: InputDecoration(
                  hintText: widget.isMe
                      ? context.l.onbYourName
                      : context.l.onbPersonName,
                  counterText: '',
                ),
              ),
              const SizedBox(height: 18),
              Text(context.l.avPick, style: AppTextStyles.bodyStrong),
              const SizedBox(height: 8),
              SizedBox(
                height: 64,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final k in PersonAvatars.catalog)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Semantics(
                          button: true,
                          selected: _avatar == k,
                          label: k,
                          child: GestureDetector(
                            onTap: () {
                              HapticFeedback.selectionClick();
                              setState(() => _avatar = _avatar == k ? null : k);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: _avatar == k
                                      ? AppColors.ink
                                      : Colors.transparent,
                                  width: 3,
                                ),
                              ),
                              child: PersonAvatar(
                                name: k,
                                avatarKey: k,
                                size: 54,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(context.l.onbAgeTitle, style: AppTextStyles.bodyStrong),
              const SizedBox(height: 8),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.5,
                children: [for (final g in groups) _tile(g)],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                child: !_group.asksBirth
                    ? const SizedBox(width: double.infinity)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 18),
                          Text(
                            context.l.onbBornIn,
                            style: AppTextStyles.bodyStrong,
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 150,
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppColors.cardEdge),
                            ),
                            child: CupertinoTheme(
                              data: CupertinoThemeData(
                                textTheme: CupertinoTextThemeData(
                                  dateTimePickerTextStyle: AppTextStyles.body
                                      .copyWith(fontSize: 19),
                                ),
                              ),
                              child: CupertinoDatePicker(
                                key: ValueKey(_group),
                                mode: CupertinoDatePickerMode.monthYear,
                                initialDateTime: _birthFor(_group),
                                minimumDate: min,
                                maximumDate: max,
                                onDateTimeChanged: (d) =>
                                    _birth = DateTime(d.year, d.month),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 20),
              OnboardingButton(
                label: context.l.save,
                onPressed: _valid
                    ? () => Navigator.of(context).pop(_result())
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
