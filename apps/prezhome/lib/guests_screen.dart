import 'services/home_members.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'meal_plan_screen.dart' show pickRecipe;
import 'models/home_extras.dart';
import 'models/recipe.dart';
import 'pets_screen.dart' show dueLabel;
import 'services/home_extras.dart';
import 'services/home_people.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'widgets/home/module_header.dart';
import 'utils/friendly_error.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';

/// Tareas que se marcan solas al crear una comida con invitados.
const _defaultTasks = {'clean', 'drinks', 'table', 'dishes'};

String _longDate(BuildContext context, DateTime d) =>
    DateFormat.MMMEd(Localizations.localeOf(context).toString()).format(d);

/// Comidas con invitados: el menú para todos va al plan de ese día, lo que
/// falta a la compra y lo de antes y después a Tareas.
class GuestsScreen extends StatefulWidget {
  const GuestsScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<GuestsScreen> createState() => _GuestsScreenState();
}

class _GuestsScreenState extends State<GuestsScreen> {
  final _client = Supabase.instance.client;
  late final _svc = HomeExtras(_client);
  List<GuestEvent> _events = const [];
  Map<String, Recipe> _recipes = const {};

  /// Tareas hechas y totales de cada comida.
  Map<String, (int, int)> _tasks = const {};
  bool _loading = true;
  Object? _error;
  final _busy = <String>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final today = DateTime.now();
      final events = [
        for (final e in await _svc.events(widget.homeId))
          if (!e.isPast(today)) e,
      ];
      final ids = {for (final e in events) ...e.recipeIds};
      final taskIds = {for (final e in events) ...e.taskIds};
      final r = await Future.wait<List<dynamic>>([
        ids.isEmpty
            ? Future.value(const [])
            : _client.from('recipes').select().inFilter('id', ids.toList()),
        taskIds.isEmpty
            ? Future.value(const [])
            : _client
                  .from('tasks')
                  .select('id, is_done')
                  .inFilter('id', taskIds.toList()),
      ]);
      final done = {for (final t in r[1]) '${t['id']}': t['is_done'] == true};
      if (!mounted) return;
      setState(() {
        _events = events;
        _recipes = {
          for (final m in r[0])
            m['id'] as String: Recipe.fromMap(Map<String, dynamic>.from(m)),
        };
        _tasks = {
          for (final e in events)
            e.id!: (
              e.taskIds.where((id) => done[id] == true).length,
              e.taskIds.where(done.containsKey).length,
            ),
        };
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

  Future<void> _edit([GuestEvent? e]) async {
    final saved = await Navigator.of(context).push<GuestEvent>(
      MaterialPageRoute(
        builder: (_) => GuestEventEditor(homeId: widget.homeId, event: e),
      ),
    );
    if (saved == null) return;
    await _load();
    if (!mounted || saved.recipeIds.isEmpty) return;
    final l = context.l;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          persist: false,
          content: Text(l.guSavedSnack(saved.people)),
          action: SnackBarAction(
            label: l.guToShopping,
            onPressed: () => _shopping(saved),
          ),
        ),
      );
  }

  Future<void> _shopping(GuestEvent e) async {
    if (_busy.contains(e.id)) return;
    setState(() => _busy.add(e.id!));
    try {
      final n = await _svc.eventShopping(e);
      HapticFeedback.lightImpact();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            persist: false,
            content: Text(
              n == 0 ? context.l.guNothingMissing : context.l.guAddedN(n),
            ),
          ),
        );
    } catch (err) {
      _fail(err);
    } finally {
      if (mounted) setState(() => _busy.remove(e.id));
    }
  }

  Future<void> _delete(GuestEvent e) async {
    final l = context.l;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.guDeleteQ(e.title)),
        content: Text(l.guDeleteBody),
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
      await _svc.deleteEvent(e);
      HapticFeedback.mediumImpact();
      await _load();
    } catch (err) {
      _fail(err);
    }
  }

  Widget _card(GuestEvent e) {
    final l = context.l;
    final (done, total) = _tasks[e.id] ?? (0, 0);
    final dishes = [
      for (final id in e.recipeIds)
        if (_recipes[id] != null) _recipes[id]!.title,
    ];
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 4, 0),
            title: Text(e.title, style: AppTextStyles.title),
            subtitle: Text(
              [
                // "En 3 días" solo cuando está cerca; si no, basta la fecha.
                if (e.daysToGo(DateTime.now()) <= 7)
                  dueLabel(context, e.onDate),
                _longDate(context, e.onDate),
                l.guMeal(e.mealType),
                l.guPeople(e.people),
              ].join(' · '),
              style: AppTextStyles.labelMuted,
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (v) => v == 'edit' ? _edit(e) : _delete(e),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l.edit)),
                PopupMenuItem(value: 'delete', child: Text(l.guCancel)),
              ],
            ),
            onTap: () => _edit(e),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: dishes.isEmpty
                ? Text(l.guNoMenu, style: AppTextStyles.bodyMuted)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final d in dishes)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.restaurant_rounded,
                                size: 18,
                                color: AppColors.inkMuted,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(d, style: AppTextStyles.body),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
          if (total > 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  Icon(
                    done == total
                        ? Icons.check_circle_rounded
                        : Icons.checklist_rounded,
                    size: 18,
                    color: done == total ? AppColors.sage : AppColors.inkMuted,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    l.guTasksDone(done, total),
                    style: AppTextStyles.labelMuted,
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (e.recipeIds.isNotEmpty)
                  ActionChip(
                    avatar: _busy.contains(e.id)
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.add_shopping_cart_rounded, size: 18),
                    label: Text(l.guToShopping),
                    onPressed: () => _shopping(e),
                  )
                else
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l.guAddMenu),
                    onPressed: () => _edit(e),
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
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final upcoming = _events.where((e) => !e.onDate.isBefore(today)).length;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(l.xtGuests),
        actions: [
          if (_events.isNotEmpty)
            IconButton(
              tooltip: l.guAdd,
              icon: const Icon(Icons.add_rounded),
              onPressed: _edit,
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorView(error: _error)
          : _events.isEmpty
          ? EmptyState(
              image: 'assets/images/casa_invitados.png',
              title: l.guEmptyTitle,
              message: l.guEmptyMsg,
              actionLabel: l.guAdd,
              actionIcon: Icons.add_rounded,
              onAction: _edit,
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                children: [
                  ModuleHeader(
                    image: 'assets/images/casa_invitados.png',
                    icon: Icons.groups_rounded,
                    title: l.modGuestsCount(upcoming),
                    subtitle: l.modGuestsSub,
                  ),
                  for (final e in _events) _card(e),
                ],
              ),
            ),
    );
  }
}

/// Crear o cambiar una comida con invitados: cuándo, cuántos, el menú y
/// (al crearla) qué tareas apuntar.
class GuestEventEditor extends StatefulWidget {
  const GuestEventEditor({super.key, required this.homeId, this.event});

  final String homeId;
  final GuestEvent? event;

  @override
  State<GuestEventEditor> createState() => _GuestEventEditorState();
}

class _GuestEventEditorState extends State<GuestEventEditor> {
  final _client = Supabase.instance.client;
  late final _title = TextEditingController(text: widget.event?.title ?? '');
  late DateTime _date = widget.event?.onDate ?? _nextSaturday(DateTime.now());
  late String _meal = widget.event?.mealType ?? 'dinner';
  late int _people = widget.event?.people ?? 0;
  late List<String> _dishes = [...?widget.event?.recipeIds];
  final Set<String> _taskKeys = {..._defaultTasks};
  List<Recipe> _recipes = const [];
  bool _saving = false;

  bool get _isNew => widget.event == null;

  static DateTime _nextSaturday(DateTime d) {
    final day = DateTime(d.year, d.month, d.day);
    return day.add(Duration(days: (DateTime.saturday - d.weekday + 7) % 7));
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final r = await Future.wait<Object>([
        _client
            .from('recipes')
            .select('*, recipe_ingredients(name)')
            .eq('home_id', widget.homeId)
            .order('title', ascending: true),
        homeMemberRows(_client, widget.homeId),
        HomePeople(_client).loadPeople(widget.homeId),
      ]);
      if (!mounted) return;
      setState(() {
        _recipes = [
          for (final m in r[0] as List)
            Recipe.fromMap(Map<String, dynamic>.from(m)),
        ];
        // Por defecto, los de casa y dos más.
        if (_people == 0) {
          _people = (r[1] as List).length + (r[2] as List).length + 2;
        }
      });
    } catch (_) {
      if (mounted && _people == 0) setState(() => _people = 4);
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = await showDatePicker(
      context: context,
      initialDate: _date.isBefore(today) ? today : _date,
      firstDate: today,
      lastDate: DateTime(now.year + 1, now.month, now.day),
    );
    if (d != null) setState(() => _date = d);
  }

  Future<void> _addDish() async {
    final r = await pickRecipe(
      context,
      title: context.l.guAddDish,
      recipes: _recipes,
      mealType: _meal,
    );
    if (r != null && !_dishes.contains(r.id)) {
      setState(() => _dishes = [..._dishes, r.id]);
    }
  }

  Future<void> _save() async {
    final l = context.l;
    if (_title.text.trim().isEmpty) {
      _title.text = l.guDefaultTitle(l.guMeal(_meal));
    }
    setState(() => _saving = true);
    final e = GuestEvent(
      id: widget.event?.id,
      homeId: widget.homeId,
      title: _title.text,
      onDate: _date,
      mealType: _meal,
      people: _people.clamp(1, 60),
      recipeIds: _dishes,
      taskIds: widget.event?.taskIds ?? const [],
      notes: widget.event?.notes,
    );
    try {
      final saved = await HomeExtras(_client).saveEvent(
        e,
        before: widget.event,
        tasks: _isNew
            ? {
                for (final k in guestTaskOffsets.keys)
                  if (_taskKeys.contains(k)) k: l.guTask(k, e.title.trim()),
              }
            : const {},
      );
      HapticFeedback.lightImpact();
      if (mounted) Navigator.of(context).pop(saved);
    } catch (err) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(err, l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final byId = {for (final r in _recipes) r.id: r};
    return SectionScope.wrap(
      context,
      section: AppSection.casa,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(title: Text(_isNew ? l.guAdd : l.edit)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
          children: [
            TextField(
              controller: _title,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.guTitle,
                hintText: l.guTitleHint,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.event_outlined),
              label: Text(_longDate(context, _date)),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final m in GuestEvent.mealTypes)
                  ChoiceChip(
                    label: Text(l.guMeal(m)),
                    selected: _meal == m,
                    onSelected: (_) => setState(() => _meal = m),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.guHowMany, style: AppTextStyles.titleSmall),
                      Text(l.guHowManyHint, style: AppTextStyles.labelMuted),
                    ],
                  ),
                ),
                IconButton.outlined(
                  tooltip: l.guLess,
                  onPressed: _people > 1
                      ? () => setState(() => _people--)
                      : null,
                  icon: const Icon(Icons.remove_rounded),
                ),
                SizedBox(
                  width: 44,
                  child: Text(
                    '$_people',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.title,
                  ),
                ),
                IconButton.outlined(
                  tooltip: l.guMore,
                  onPressed: _people < 60
                      ? () => setState(() => _people++)
                      : null,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(l.guMenu, style: AppTextStyles.title),
            const SizedBox(height: 4),
            Text(l.guMenuHint(_people), style: AppTextStyles.bodyMuted),
            const SizedBox(height: 8),
            for (final id in _dishes)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  Icons.restaurant_rounded,
                  color: AppColors.inkMuted,
                ),
                title: Text(
                  byId[id]?.title ?? l.recipe,
                  style: AppTextStyles.titleSmall,
                ),
                trailing: IconButton(
                  tooltip: l.delete,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => setState(
                    () => _dishes = [
                      for (final d in _dishes)
                        if (d != id) d,
                    ],
                  ),
                ),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _recipes.isEmpty ? null : _addDish,
                icon: const Icon(Icons.add_rounded),
                label: Text(l.guAddDish),
              ),
            ),
            if (_isNew) ...[
              const SizedBox(height: 20),
              Text(l.guTasks, style: AppTextStyles.title),
              const SizedBox(height: 4),
              Text(l.guTasksHint, style: AppTextStyles.bodyMuted),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final k in guestTaskOffsets.keys)
                    FilterChip(
                      label: Text(l.guTaskChip(k)),
                      selected: _taskKeys.contains(k),
                      onSelected: (v) => setState(
                        () => v ? _taskKeys.add(k) : _taskKeys.remove(k),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l.save),
          ),
        ),
      ),
    );
  }
}
