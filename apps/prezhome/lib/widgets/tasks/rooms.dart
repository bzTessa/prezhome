import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/l10n.dart';
import '../../models/task.dart';
import '../../tasks_screen.dart' show taskRepeatLabel;
import '../../theme/app_motion.dart';
import '../../theme/app_section.dart';
import '../../theme/app_theme.dart';
import '../../utils/task_zones.dart';
import '../panel.dart';

/// Dibujo de la habitación o, con el estilo sobrio, su icono.
class RoomPicture extends StatelessWidget {
  const RoomPicture({super.key, required this.zone, this.size = 52});

  final String zone;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (!AppColors.sober) {
      return Image.asset(
        zoneImage(zone),
        width: size,
        height: size,
        fit: BoxFit.contain,
        cacheWidth: (size * 3).round(),
      );
    }
    final (bg, fg) = zoneColors(zone);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(zoneIcon(zone), color: fg, size: size * 0.5),
    );
  }
}

/// «Por habitación» en Casa: una tarjeta por habitación con tareas, con
/// cómo va el día, y «Otra habitación» para empezar una nueva.
class RoomsSection extends StatelessWidget {
  const RoomsSection({
    super.key,
    required this.rooms,
    required this.onOpen,
    required this.onAddRoom,
  });

  final List<RoomStatus> rooms;
  final ValueChanged<String> onOpen;
  final VoidCallback? onAddRoom;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final today = DateTime.now();
    if (AppColors.warm) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(l.roomSection, style: AppTextStyles.headline),
          ),
          Panel(
            children: [
              for (final r in rooms)
                () {
                  final (text, color) = _status(context, r, today);
                  return PanelRow(
                    leading: RoomPicture(zone: r.zone, size: 44),
                    title: l.roomName(r.zone),
                    titleLines: 1,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onOpen(r.zone);
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          text,
                          style: AppFonts.sans(
                            fontSize: 15,
                            color: color == AppColors.expired
                                ? AppColors.expired
                                : AppColors.inkMuted,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 22,
                          color: AppColors.inkMuted,
                        ),
                      ],
                    ),
                  );
                }(),
              if (onAddRoom != null)
                PanelRow(
                  leading: Icon(Icons.add_rounded, color: AppColors.ink),
                  title: l.roomOther,
                  onTap: onAddRoom,
                ),
            ],
          ),
        ],
      );
    }
    final cards = <Widget>[
      for (final r in rooms)
        _RoomCard(
          zone: r.zone,
          progress: r.progress,
          status: _status(context, r, today),
          onTap: () => onOpen(r.zone),
        ),
      if (onAddRoom != null)
        _RoomCard(
          zone: 'all',
          add: true,
          progress: 0,
          status: (l.roomOther, null),
          onTap: onAddRoom!,
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.xs,
            bottom: AppSpacing.sm,
          ),
          child: Text(l.roomSection, style: AppTextStyles.title),
        ),
        LayoutBuilder(
          builder: (context, c) {
            final w = (c.maxWidth - AppSpacing.sm) / 2;
            return Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final card in cards) SizedBox(width: w, child: card),
              ],
            );
          },
        ),
      ],
    );
  }

  /// Línea de estado y su color (null = apagado).
  (String, Color?) _status(BuildContext context, RoomStatus r, DateTime now) {
    final l = context.l;
    if (r.overdue > 0) return (l.roomOverdue(r.overdue), AppColors.expired);
    if (r.dueToday > 0) {
      return (l.roomDoneOf(r.doneToday, r.doneToday + r.dueToday), null);
    }
    final days = r.repasoDaysAgo(now);
    if (r.repaso != null && (days == null || days >= 7)) {
      return (days == null ? l.repasoNever : l.repasoAgo(days), AppColors.soon);
    }
    return (l.roomUpToDate, AppColors.sage);
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.zone,
    required this.progress,
    required this.status,
    required this.onTap,
    this.add = false,
  });

  final String zone;
  final double progress;
  final (String, Color?) status;
  final VoidCallback onTap;
  final bool add;

  @override
  Widget build(BuildContext context) {
    final name = add ? status.$1 : context.l.roomName(zone);
    final accent = SectionColors.of(AppSection.casa).color;
    return Semantics(
      button: true,
      label: add ? name : '$name. ${status.$1}',
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 132),
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.cardEdge),
            ),
            child: add
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_rounded, color: AppColors.inkMuted),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyStrong,
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RoomPicture(zone: zone, size: 48),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyStrong,
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: AppColors.line,
                          color: accent,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        status.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelMuted.copyWith(
                          color: status.$2,
                          fontWeight: status.$2 == null
                              ? null
                              : FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// Elige una habitación de [zones] (las que aún no tienen tareas).
Future<String?> pickRoom(BuildContext context, List<String> zones) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Text(ctx.l.roomPick, style: AppTextStyles.title),
            ),
            for (final z in zones)
              ListTile(
                leading: RoomPicture(zone: z, size: 40),
                title: Text(ctx.l.roomName(z), style: AppTextStyles.bodyStrong),
                onTap: () => Navigator.of(ctx).pop(z),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Una habitación: su repaso y sus tareas. Las acciones las hace la
/// pestaña Casa (quién la hizo, puntos, turnos), que le pasa las tareas al
/// día por [tasks].
class RoomScreen extends StatelessWidget {
  const RoomScreen({
    super.key,
    required this.zone,
    required this.tasks,
    required this.onComplete,
    required this.onMore,
    required this.onNew,
    required this.onAddRepaso,
  });

  final String zone;
  final ValueListenable<List<HomeTask>> tasks;
  final Future<void> Function(HomeTask) onComplete;
  final Future<void> Function(HomeTask) onMore;
  final Future<void> Function(String zone) onNew;
  final Future<void> Function(String zone) onAddRepaso;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SectionScope(
      section: AppSection.casa,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(title: Text(l.roomName(zone))),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => onNew(zone),
          icon: const Icon(Icons.add_rounded),
          label: Text(l.roomNewTask),
        ),
        body: ValueListenableBuilder<List<HomeTask>>(
          valueListenable: tasks,
          builder: (context, all, _) {
            final mine = [
              for (final t in all)
                if (zoneOf(t) == zone && !(t.isDone && t.recurrence == 'once'))
                  t,
            ];
            final repaso = mine.where((t) => t.isRepaso).firstOrNull;
            final rest = [
              for (final t in mine)
                if (!t.isRepaso) t,
            ];
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                120,
              ),
              children: [
                Center(child: RoomPicture(zone: zone, size: 120)),
                const SizedBox(height: AppSpacing.lg),
                if (repaso != null)
                  _RepasoCard(
                    task: repaso,
                    onStart: () => onComplete(repaso),
                    onMore: () => onMore(repaso),
                  )
                else
                  _AddRepasoCard(zone: zone, onAdd: () => onAddRepaso(zone)),
                const SizedBox(height: AppSpacing.xl),
                Padding(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.xs,
                    bottom: AppSpacing.sm,
                  ),
                  child: Text(l.roomTasks, style: AppTextStyles.title),
                ),
                if (rest.isEmpty)
                  Column(
                    children: [
                      Image.asset(
                        'assets/images/vacio_habitacion.png',
                        height: 140,
                        cacheWidth: 420,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        l.roomNoTasks,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMuted,
                      ),
                    ],
                  )
                else
                  DecoratedBox(
                    decoration: AppTheme.tactileDecoration(
                      radius: AppRadius.lg,
                    ),
                    child: Column(
                      children: [
                        for (final (i, t) in rest.indexed) ...[
                          if (i > 0) Divider(height: 1, color: AppColors.line),
                          _RoomTaskRow(
                            task: t,
                            onDone: () => onComplete(t),
                            onTap: () => onMore(t),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

bool _dueNow(HomeTask t) {
  if (t.isDone) return false;
  final d = t.nextDue ?? t.dueDate;
  if (d == null) return true;
  final n = DateTime.now();
  return !DateTime(
    d.year,
    d.month,
    d.day,
  ).isAfter(DateTime(n.year, n.month, n.day));
}

class _RoomTaskRow extends StatelessWidget {
  const _RoomTaskRow({
    required this.task,
    required this.onDone,
    required this.onTap,
  });

  final HomeTask task;
  final VoidCallback onDone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final due = _dueNow(task);
    return ListTile(
      onTap: onTap,
      leading: IconButton(
        tooltip: context.l.tskDone,
        onPressed: due ? onDone : null,
        icon: Icon(
          due ? Icons.radio_button_unchecked_rounded : Icons.schedule_rounded,
          color: due ? AppColors.inkMuted : AppColors.line,
        ),
      ),
      title: Text(task.title, style: AppTextStyles.bodyStrong),
      subtitle: Text(
        taskRepeatLabel(context, task),
        style: AppTextStyles.labelMuted,
      ),
      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
    );
  }
}

class _RepasoCard extends StatelessWidget {
  const _RepasoCard({
    required this.task,
    required this.onStart,
    required this.onMore,
  });

  final HomeTask task;
  final VoidCallback onStart;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final days = RoomStatus(
      zone: '',
      tasks: const [],
      dueToday: 0,
      doneToday: 0,
      overdue: 0,
      repaso: task,
    ).repasoDaysAgo(DateTime.now());
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: AppTheme.tactileDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(task.title, style: AppTextStyles.titleSmall),
              ),
              IconButton(
                tooltip: l.edit,
                onPressed: onMore,
                icon: const Icon(Icons.more_horiz_rounded),
              ),
            ],
          ),
          Text(
            [
              l.repasoInfo(task.steps.length, repasoMinutes(task.steps.length)),
              days == null ? l.repasoNever : l.repasoAgo(days),
            ].join(' · '),
            style: AppTextStyles.labelMuted,
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final s in task.steps.take(4))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Icon(
                    Icons.circle_outlined,
                    size: 14,
                    color: AppColors.inkMuted,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(splitStep(s).title, style: AppTextStyles.body),
                  ),
                ],
              ),
            ),
          if (task.steps.length > 4)
            Padding(
              padding: const EdgeInsets.only(left: 22, top: 2),
              child: Text('…', style: AppTextStyles.bodyMuted),
            ),
          const SizedBox(height: AppSpacing.md),
          FilledButton(
            onPressed: onStart,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            child: Text(l.repasoStart),
          ),
        ],
      ),
    );
  }
}

class _AddRepasoCard extends StatelessWidget {
  const _AddRepasoCard({required this.zone, required this.onAdd});

  final String zone;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final steps = repasoTemplate(context, zone);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: AppTheme.tactileDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/images/rep_repaso.png',
                width: 64,
                height: 64,
                cacheWidth: 192,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.repasoTitle(zone), style: AppTextStyles.titleSmall),
                    const SizedBox(height: 4),
                    Text(
                      l.repasoInfo(steps.length, repasoMinutes(steps.length)),
                      style: AppTextStyles.labelMuted,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(l.repasoAddHint, style: AppTextStyles.bodyMuted),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: Text(l.repasoAdd),
          ),
        ],
      ),
    );
  }
}

/// Pasos de ejemplo del repaso de [zone], en el idioma de la app.
List<String> repasoTemplate(BuildContext context, String zone) => [
  for (final s in context.l.repasoSteps(zone).split('|'))
    if (s.trim().isNotEmpty) s.trim(),
];

/// El repaso paso a paso. Devuelve true si se termina.
class RepasoScreen extends StatefulWidget {
  const RepasoScreen({super.key, required this.task});

  final HomeTask task;

  @override
  State<RepasoScreen> createState() => _RepasoScreenState();
}

class _RepasoScreenState extends State<RepasoScreen> {
  final Set<int> _done = {};

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final steps = widget.task.steps;
    final left = steps.length - _done.length;
    final accent = SectionColors.of(AppSection.casa).color;
    return SectionScope(
      section: AppSection.casa,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(title: Text(widget.task.title)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          children: [
            Center(
              child: Image.asset(
                'assets/images/rep_repaso.png',
                height: 110,
                cacheWidth: 330,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l.repasoLeft(left), style: AppTextStyles.bodyMuted),
            const SizedBox(height: AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: TweenAnimationBuilder<double>(
                tween: Tween(
                  end: steps.isEmpty ? 1 : _done.length / steps.length,
                ),
                duration: AppMotion.effectiveDuration(
                  AppMotion.base,
                  reduceMotion: AppMotion.reduceMotionOf(context),
                ),
                builder: (_, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 8,
                  backgroundColor: AppColors.line,
                  color: accent,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            DecoratedBox(
              decoration: AppTheme.tactileDecoration(radius: AppRadius.lg),
              child: Column(
                children: [
                  for (final (i, s) in steps.indexed) ...[
                    if (i > 0) Divider(height: 1, color: AppColors.line),
                    _StepRow(
                      step: splitStep(s),
                      done: _done.contains(i),
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(
                          () => _done.contains(i)
                              ? _done.remove(i)
                              : _done.add(i),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (left == 0)
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
                child: Text(l.repasoFinish),
              )
            else
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(l.repasoFinishEarly),
              ),
          ],
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.step, required this.done, required this.onTap});

  final ({String title, String? detail}) step;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: done,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 14,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: AppMotion.fast,
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? AppColors.sage : null,
                  border: Border.all(
                    color: done ? AppColors.sage : AppColors.inkMuted,
                    width: 2,
                  ),
                ),
                child: done
                    ? Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: AppColors.cream,
                      )
                    : null,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.title,
                      style: AppTextStyles.bodyStrong.copyWith(
                        decoration: done ? TextDecoration.lineThrough : null,
                        color: done ? AppColors.inkMuted : null,
                      ),
                    ),
                    if (step.detail != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          step.detail!,
                          style: AppTextStyles.labelMuted,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
