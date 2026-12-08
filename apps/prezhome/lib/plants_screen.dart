import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/home_extras.dart';
import 'services/home_extras.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';

/// Título de la tarea de un ritmo: "Regar: Potos y Monstera".
String plantTaskTitle(AppLocalizations l, PlantTaskGroup g) {
  final names = [for (final p in g.plants) p.name.trim()];
  final shown = names.length > 3
      ? '${names.take(3).join(', ')} ${l.plantMore(names.length - 3)}'
      : names.length == 1
      ? names.first
      : '${names.take(names.length - 1).join(', ')} ${l.plantAnd} ${names.last}';
  return g.action == 'water' ? l.plantWaterTask(shown) : l.plantFeedTask(shown);
}

/// Plantas de casa: cada una con cada cuántos días se riega y se abona. Las
/// tareas de Tareas se crean y se ajustan solas, una por ritmo.
class PlantsScreen extends StatefulWidget {
  const PlantsScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  final _client = Supabase.instance.client;
  late final _svc = HomeExtras(_client);
  List<Plant> _plants = const [];
  bool _loading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final p = await _svc.plants(widget.homeId);
      if (!mounted) return;
      setState(() {
        _plants = p;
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

  Future<void> _sync({Set<String> stale = const {}}) async {
    final l = context.l;
    await _svc.syncPlantTasks(
      widget.homeId,
      (g) => plantTaskTitle(l, g),
      stale: stale,
    );
  }

  Future<void> _edit([Plant? plant]) async {
    final r = await showModalBottomSheet<_PlantResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _PlantSheet(homeId: widget.homeId, plant: plant),
    );
    if (r == null) return;
    try {
      if (r.delete && plant?.id != null) {
        await _client.from('plants').delete().eq('id', plant!.id!);
      } else if (r.plant != null && plant?.id == null) {
        await _client.from('plants').insert(r.plant!.toMap());
      } else if (r.plant != null) {
        await _client
            .from('plants')
            .update(r.plant!.toMap())
            .eq('id', plant!.id!);
      }
      HapticFeedback.lightImpact();
      await _sync(
        stale: r.delete && plant != null
            ? {?plant.waterTaskId, ?plant.feedTaskId}
            : const {},
      );
      await _load();
    } catch (e) {
      _fail(e);
      await _load();
    }
  }

  String _rhythm(Plant p) {
    final l = context.l;
    return [
      if (p.waterEveryDays != null) l.plantWaterEvery(p.waterEveryDays!),
      if (p.feedEveryDays != null) l.plantFeedEvery(p.feedEveryDays!),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final groups = plantTaskGroups(_plants);
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(l.xtPlants),
        actions: [
          if (_plants.isNotEmpty)
            IconButton(
              tooltip: l.plantAdd,
              icon: const Icon(Icons.add_rounded),
              onPressed: _edit,
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorView(error: _error)
          : _plants.isEmpty
          ? EmptyState(
              image: 'assets/images/casa_plantas.png',
              title: l.plantEmptyTitle,
              message: l.plantEmptyMsg,
              actionLabel: l.plantAdd,
              actionIcon: Icons.add_rounded,
              onAction: _edit,
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                children: [
                  Container(
                    decoration: AppTheme.surfaceDecoration(radius: 18),
                    child: Column(
                      children: [
                        for (final (i, p) in _plants.indexed) ...[
                          if (i > 0) const Divider(height: 1, indent: 64),
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppColors.sageBg,
                              child: Icon(
                                Icons.local_florist_outlined,
                                color: AppColors.sage,
                              ),
                            ),
                            title: Text(
                              p.name,
                              style: AppTextStyles.titleSmall,
                            ),
                            subtitle: Text(
                              [
                                if ((p.room ?? '').isNotEmpty) p.room!,
                                _rhythm(p),
                              ].where((s) => s.isNotEmpty).join(' · '),
                              style: AppTextStyles.labelMuted,
                            ),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () => _edit(p),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (groups.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text(l.plantTasksTitle, style: AppTextStyles.title),
                    const SizedBox(height: 4),
                    Text(l.plantTasksHint, style: AppTextStyles.bodyMuted),
                    const SizedBox(height: 10),
                    for (final g in groups)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            if (AppColors.sober)
                              Icon(
                                g.action == 'water'
                                    ? Icons.water_drop_outlined
                                    : Icons.eco_outlined,
                                size: 20,
                                color: AppColors.sage,
                              )
                            else
                              Image.asset(
                                g.action == 'water'
                                    ? 'assets/images/dia_regar.png'
                                    : 'assets/images/dia_abonar.png',
                                width: 32,
                                height: 32,
                                cacheWidth: 96,
                              ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                plantTaskTitle(l, g),
                                style: AppTextStyles.body,
                              ),
                            ),
                            Text(
                              l.plantEveryDays(g.every),
                              style: AppTextStyles.labelMuted,
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
    );
  }
}

class _PlantResult {
  const _PlantResult({this.plant, this.delete = false});
  final Plant? plant;
  final bool delete;
}

class _PlantSheet extends StatefulWidget {
  const _PlantSheet({required this.homeId, this.plant});

  final String homeId;
  final Plant? plant;

  @override
  State<_PlantSheet> createState() => _PlantSheetState();
}

class _PlantSheetState extends State<_PlantSheet> {
  late final _name = TextEditingController(text: widget.plant?.name ?? '');
  late final _room = TextEditingController(text: widget.plant?.room ?? '');
  late int? _water = widget.plant == null ? 7 : widget.plant!.waterEveryDays;
  late int? _feed = widget.plant?.feedEveryDays;
  String? _preset;

  static const _waterDays = [2, 3, 5, 7, 10, 14, 21, 30];
  static const _feedDays = [null, 15, 30, 60];

  @override
  void dispose() {
    _name.dispose();
    _room.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) return;
    final old = widget.plant;
    Navigator.of(context).pop(
      _PlantResult(
        plant: Plant(
          id: old?.id,
          homeId: widget.homeId,
          name: _name.text,
          room: _room.text,
          waterEveryDays: _water,
          feedEveryDays: _feed,
          waterTaskId: old?.waterTaskId,
          feedTaskId: old?.feedTaskId,
          notes: old?.notes,
        ),
      ),
    );
  }

  Widget _chips<T>(
    List<T> values,
    T selected,
    String Function(T) label,
    void Function(T) pick,
  ) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final v in values)
        ChoiceChip(
          label: Text(label(v)),
          selected: selected == v,
          onSelected: (_) => setState(() => pick(v)),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final adding = widget.plant == null;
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
            adding ? l.plantAdd : widget.plant!.name,
            style: AppTextStyles.sheetTitle,
          ),
          if (adding) ...[
            const SizedBox(height: 4),
            Text(l.plantPresetHint, style: AppTextStyles.bodyMuted),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final e in plantPresets.entries)
                  ChoiceChip(
                    label: Text(l.plantKind(e.key)),
                    selected: _preset == e.key,
                    onSelected: (_) => setState(() {
                      // Si el nombre era el de otra sugerencia, se cambia.
                      final auto =
                          _name.text.isEmpty ||
                          plantPresets.keys.any(
                            (k) => l.plantKind(k) == _name.text,
                          );
                      _preset = e.key;
                      if (auto && e.key != 'other') {
                        _name.text = l.plantKind(e.key);
                      }
                      _water = e.value.$1;
                      _feed = e.value.$2;
                    }),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          TextField(
            controller: _name,
            autofocus: false,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.plantName),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _room,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.plantRoom,
              hintText: l.plantRoomHint,
            ),
          ),
          const SizedBox(height: 16),
          Text(l.plantWater, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          _chips<int?>(
            _waterDays,
            _water,
            (d) => l.plantEveryDays(d!),
            (d) => _water = d,
          ),
          const SizedBox(height: 16),
          Text(l.plantFeed, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          _chips<int?>(
            _feedDays,
            _feed,
            (d) => d == null ? l.plantNoFeed : l.plantEveryDays(d),
            (d) => _feed = d,
          ),
          const SizedBox(height: 8),
          Text(l.plantTaskNote, style: AppTextStyles.labelMuted),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _name.text.trim().isEmpty ? null : _save,
            child: Text(l.save),
          ),
          if (!adding) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  Navigator.of(context).pop(const _PlantResult(delete: true)),
              child: Text(l.delete, style: TextStyle(color: AppColors.expired)),
            ),
          ],
        ],
      ),
    );
  }
}
