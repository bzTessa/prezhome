import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';

import 'main_shell.dart';
import 'economy_screen.dart';
import 'shared_expenses_screen.dart';
import 'daily_items_screen.dart';
import 'home_info_screen.dart';
import 'bills_screen.dart';
import 'car_screen.dart';
import 'guests_screen.dart';
import 'plants_screen.dart';
import 'medicine_cabinet_screen.dart';
import 'pets_screen.dart';
import 'away_screen.dart';
import 'models/home_extras.dart';
import 'services/home_extras.dart';
import 'widgets/home_extras_sheet.dart';
import 'services/data_export.dart';
import 'peques_screen.dart';
import 'plan_usage_screen.dart';
import 'stats_screen.dart';
import 'l10n/l10n.dart';
import 'models/country.dart';
import 'models/dashboard_prefs.dart';
import 'widgets/usage_mode_picker.dart';
import 'models/supermarket.dart';
import 'services/first_steps.dart';
import 'services/home_country.dart';
import 'services/home_invites.dart';
import 'services/home_people.dart';
import 'services/person_avatars.dart';
import 'widgets/person_avatar.dart';
import 'models/home_person.dart';
import 'models/peques_guide.dart';
import 'onboarding/members_editor.dart';
import 'services/local_stores.dart';
import 'services/nearby_stores_service.dart';
import 'widgets/local_store_sheet.dart';
import 'services/offline_provider.dart';
import 'services/push.dart';
import 'services/reminders.dart';
import 'nutrition_profile_screen.dart';
import 'pack_sizes_screen.dart';
import 'privacy_screen.dart';
import 'home_session_screen.dart';
import 'login_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_preference.dart';
import 'widgets/miau_character.dart';
import 'utils/aisle_label.dart';
import 'utils/friendly_error.dart';
import 'widgets/list_skeleton.dart';
import 'widgets/segmented_pill.dart';
import 'widgets/supermarket_badge.dart';

import 'package:url_launcher/url_launcher.dart';

import 'widgets/settings_parts.dart';
import 'widgets/cat_glow.dart';
import 'theme/soft_input_border.dart';

class HouseholdScreen extends StatefulWidget {
  const HouseholdScreen({
    super.key,
    this.settingsOnly = false,
    this.onCustomizeHome,
  });

  /// Muestra solo Ajustes (modo de uso, apariencia, avisos...), sin los datos
  /// del hogar.
  final bool settingsOnly;

  /// Si se da, Ajustes empieza con "Personalizar Inicio".
  final VoidCallback? onCustomizeHome;

  @override
  State<HouseholdScreen> createState() => _HouseholdScreenState();
}

class _HouseholdScreenState extends State<HouseholdScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<_HouseholdData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  void _reload() {
    final future = _load();
    setState(() {
      _future = future;
    });
  }

  Future<_HouseholdData> _load() async {
    final user = _client.auth.currentUser;
    if (user == null) throw 'No autenticado';

    final profile = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .maybeSingle();
    final homeId = profile?['home_id'] as String?;

    // Preferencias del hogar: deciden si el "Modo Puntos" (acceso a Economía)
    // está visible. Mismo patrón tolerante que HomeTab._loadPrefs.
    final prefsRow = await _client
        .from('profiles')
        .select('dashboard_prefs')
        .eq('id', user.id)
        .maybeSingle();
    final rawPrefs = prefsRow?['dashboard_prefs'];
    final prefs = rawPrefs is Map
        ? DashboardPrefs.fromJson(Map<String, dynamic>.from(rawPrefs))
        : DashboardPrefs.defaults();
    final pointsEnabled = prefs.isModuleEnabled(HomeModule.points);

    if (homeId == null || homeId.isEmpty) {
      return _HouseholdData(homeId: null, pointsEnabled: pointsEnabled);
    }

    // Apartados opcionales (mascotas, facturas…): si falla, no se ven.
    try {
      await HomeExtras(_client).load(homeId);
    } catch (_) {}

    final home = await _client
        .from('homes')
        .select('id, name, supermarkets')
        .eq('id', homeId)
        .maybeSingle();

    // Miembros del hogar (no hay FK directa home_members->profiles, así que
    // hacemos dos consultas y las cruzamos en memoria por user_id).
    final membersRes = await _client
        .from('home_members')
        .select('user_id, role')
        .eq('home_id', homeId);

    final profilesRes = await _client
        .from('profiles')
        .select('id, full_name')
        .eq('home_id', homeId);

    final nameById = <String, String?>{
      for (final p in (profilesRes as List))
        p['id'] as String: p['full_name'] as String?,
    };

    final members = (membersRes as List).map((m) {
      final uid = m['user_id'] as String;
      return _Member(
        userId: uid,
        role: (m['role'] as String?) ?? 'member',
        name: nameById[uid],
        isMe: uid == user.id,
      );
    }).toList();

    HomeInvite? invite;
    try {
      invite = await HomeInvites(_client).current(homeId);
    } catch (_) {
      invite = null;
    }

    final rawSupers = home?['supermarkets'];
    final supermarkets = rawSupers is List
        ? rawSupers.map((e) => e.toString()).toList()
        : <String>[];

    final people = await HomePeople(_client).loadPeople(homeId);
    await PersonAvatars.load(_client, homeId);
    if (supermarkets.any(Supermarket.isOwnKey)) {
      await LocalStoresService(_client).list(homeId);
    }

    // Aparte: si la migración 0104 aún no está, no rompe la pantalla.
    var sharePrices = true;
    try {
      final row = await _client
          .from('homes')
          .select('share_prices')
          .eq('id', homeId)
          .maybeSingle();
      sharePrices = row?['share_prices'] as bool? ?? true;
    } catch (_) {}

    return _HouseholdData(
      homeId: homeId,
      homeName: (home?['name'] as String?) ?? 'Mi hogar',
      members: members,
      people: people,
      supermarkets: supermarkets,
      sharePrices: sharePrices,
      pointsEnabled: pointsEnabled,
      invite: invite,
    );
  }

  Future<void> _createHome() async {
    try {
      await _client.rpc('create_home_and_join');
      await HomeCountry.load(_client);
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhCreateError), error: true);
    }
  }

  Future<void> _joinHome() async {
    final controller = TextEditingController(text: await _clipboardCode());
    if (!mounted) return;
    final code = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(context.l.hhJoinTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          decoration: InputDecoration(
            labelText: context.l.hhInviteCode,
            hintText: 'ABCD-EFGH',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: Text(context.l.hhJoin),
          ),
        ],
      ),
    );
    if (code == null || code.trim().isEmpty) return;
    if (!looksLikeInviteCode(code)) {
      if (!mounted) return;
      _snack(context.l.hhCodeFormat, error: true);
      return;
    }
    try {
      await HomeInvites(_client).join(normalizeInviteCode(code));
      // Hogar nuevo: la caché local del anterior no debe mezclarse.
      await OfflineProvider.instance.clearForLogout();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeSessionScreen()),
        (_) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhCodeInvalid), error: true);
    }
  }

  Future<void> _newInvite() async {
    try {
      await HomeInvites(_client).create();
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhCodeCreateError), error: true);
    }
  }

  Future<void> _pickAvatar(String name, String id, bool hasAccount) async {
    final choice = await showAvatarPicker(
      context,
      name: name,
      current: PersonAvatars.keyFor(id),
    );
    if (choice == null || !mounted) return;
    try {
      await PersonAvatars.save(
        _client,
        id: id,
        hasAccount: hasAccount,
        key: choice.key,
      );
      if (mounted) setState(() {});
    } catch (e) {
      if (mounted) _snack(friendlyError(e));
    }
  }

  Future<void> _removeMember(_Member m) async {
    final name = (m.name?.isNotEmpty ?? false)
        ? m.name!
        : context.l.hhThisMember;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l.hhRemoveMemberTitle(name)),
        content: Text(context.l.hhRemoveMemberBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.expired),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l.remove),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await HomeInvites(_client).removeMember(m.userId);
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhRemoveError), error: true);
    }
  }

  /// Apunta o cambia a alguien sin cuenta, con su edad (los peques abren
  /// su espacio y cuentan menos en las raciones).
  Future<void> _editPerson(String homeId, [HomePerson? person]) async {
    final result = await showPersonSheet(context, initial: person);
    if (result == null) return;
    try {
      final people = HomePeople(_client);
      if (person?.id == null) {
        await people.add(homeId, result.name, person: result);
      } else {
        await people.update(result);
      }
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhAddError), error: true);
    }
  }

  Future<void> _removePerson(String id, String name) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l.hhRemoveGuestTitle(name)),
        content: Text(context.l.hhRemoveGuestBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.expired),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l.remove),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await HomePeople(_client).remove(id);
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhRemoveError), error: true);
    }
  }

  Future<void> _leaveHome() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l.hhLeaveTitle),
        content: Text(context.l.hhLeaveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.expired),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l.hhLeave),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await HomeInvites(_client).leave();
      await OfflineProvider.instance.clearForLogout();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeSessionScreen()),
        (_) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhLeaveError), error: true);
    }
  }

  Future<void> _renameHome(String homeId, String current) async {
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        backgroundColor: AppColors.cream,
        title: Text(context.l.hhNameTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.card,
            border: SoftInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.wood,
              foregroundColor: AppColors.ink,
              elevation: 0,
            ),
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: Text(context.l.save),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty) return;
    try {
      await _client.from('homes').update({'name': name}).eq('id', homeId);
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhRenameError), error: true);
    }
  }

  Future<void> _deleteAccount() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l.hhDeleteAccountTitle),
        content: Text(context.l.hhDeleteAccountBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.expired),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l.hhDeleteConfirm),
          ),
        ],
      ),
    );
    if (ok != true) return;
    HapticFeedback.heavyImpact();
    try {
      await HomeInvites(_client).deleteAccount();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhDeleteAccountError), error: true);
      return;
    }
    await OfflineProvider.instance.clearForLogout();
    // La sesión ya no vale; cerrarla solo limpia el dispositivo.
    try {
      await Push.unregister(_client);
      await _client.auth.signOut();
    } catch (_) {}
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  Future<void> _exportData(String homeId) async {
    final l = context.l;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Row(
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(l.dxWorking)),
          ],
        ),
      ),
    );
    var open = true;
    void close() {
      if (open && mounted) Navigator.of(context, rootNavigator: true).pop();
      open = false;
    }

    try {
      final export = await DataExport(_client).collect(homeId);
      final name = DataExport.fileName(DateTime.now());
      close();
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              utf8.encode(DataExport.encode(export)),
              mimeType: 'application/json',
              name: name,
            ),
          ],
          fileNameOverrides: [name],
          subject: l.dxTile,
        ),
      );
    } catch (e) {
      close();
      _snack(friendlyError(e, l.dxError), error: true);
    }
  }

  Widget _deleteAccountButton() => TextButton(
    onPressed: _deleteAccount,
    style: TextButton.styleFrom(foregroundColor: AppColors.inkMuted),
    child: Text(context.l.hhDeleteAccount),
  );

  Future<void> _logout() async {
    await Push.unregister(_client);
    await _client.auth.signOut();
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    }
  }

  void _snack(String msg, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? AppColors.expired : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(
          widget.settingsOnly ? context.l.settingsTitle : context.l.hhMyHome,
        ),
        backgroundColor: AppColors.cream,
        elevation: 0,
        // Sin iconos arriba: Ajustes ya tiene su fila en Mi hogar, y cerrar
        // sesión va con texto al final de Ajustes (un icono suelto arriba se
        // pulsaba sin querer).
      ),
      body: FutureBuilder<_HouseholdData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const ListSkeleton(rows: 4);
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(friendlyError(snapshot.error)),
              ),
            );
          }
          final data = snapshot.data!;
          if (data.homeId == null) return _buildNoHome();
          return widget.settingsOnly ? _buildSettings(data) : _buildHome(data);
        },
      ),
    );
  }

  Widget _buildNoHome() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MiauCharacter(mood: MiauMood.curious, size: 110),
            const SizedBox(height: 16),
            Text(
              context.l.hhNoHome,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.wood,
                foregroundColor: AppColors.ink,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              onPressed: _createHome,
              child: Text(context.l.hhCreateHome),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: _joinHome,
              child: Text(context.l.hhJoinExisting),
            ),
            const SizedBox(height: 24),
            _deleteAccountButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHome(_HouseholdData data) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Cabecera cozy: Miau saluda y presenta el hogar.
        Container(
          padding: const EdgeInsets.all(16),
          decoration: AppTheme.cardDecoration(),
          child: Row(
            children: [
              if (AppColors.warm)
                ExcludeSemantics(
                  child: CatGlow(
                    child: Image.asset(
                      'assets/images/onb_hogar.png',
                      width: 76,
                      height: 76,
                      cacheWidth: 228,
                    ),
                  ),
                )
              else
                const MiauCharacter(mood: MiauMood.greeting, size: 64),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data.homeName!,
                            style: AppFonts.serif(
                              fontSize: 26,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.edit,
                            size: 20,
                            color: AppColors.woodDark,
                          ),
                          tooltip: context.l.hhRename,
                          onPressed: () =>
                              _renameHome(data.homeId!, data.homeName!),
                        ),
                      ],
                    ),
                    Text(
                      context.l.hhPeople(data.peopleCount),
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _inviteCard(data),
        const SizedBox(height: 16),
        SettingsGroup(
          title: context.l.hhMembers(data.peopleCount),
          children: [
            for (final m in data.members)
              () {
                final displayName = (m.name != null && m.name!.isNotEmpty)
                    ? m.name!
                    : context.l.rdMember;
                return _personRow(
                  displayName,
                  m.role == 'owner' ? context.l.hhAdmin : context.l.rdMember,
                  id: m.userId,
                  hasAccount: true,
                  canEdit: m.isMe,
                  trailing: !m.isMe && data.iAmOwner
                      ? IconButton(
                          tooltip: context.l.hhRemoveFromHome,
                          icon: Icon(
                            Icons.person_remove_outlined,
                            color: AppColors.inkMuted,
                          ),
                          onPressed: () => _removeMember(m),
                        )
                      : m.isMe
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.wood,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            context.l.hhYou,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.ink,
                              fontSize: 12,
                            ),
                          ),
                        )
                      : null,
                );
              }(),
            for (final p in data.people)
              InkWell(
                onTap: () => _editPerson(data.homeId!, p),
                child: _personRow(
                  p.name,
                  '${context.l.hhNoAccount} · '
                  '${personAgeLabel(context, p, DateTime.now())}',
                  id: p.id!,
                  hasAccount: false,
                  canEdit: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (p.isKidOn(DateTime.now()))
                        IconButton(
                          tooltip: context.l.pqOpen,
                          icon: Icon(
                            Icons.child_care_rounded,
                            color: AppColors.peach,
                          ),
                          onPressed: () => _openPeques(data, p),
                        ),
                      IconButton(
                        tooltip: context.l.remove,
                        icon: Icon(
                          Icons.person_remove_outlined,
                          color: AppColors.inkMuted,
                        ),
                        onPressed: () => _removePerson(p.id!, p.name),
                      ),
                    ],
                  ),
                ),
              ),
            SettingsRow(
              icon: Icons.person_add_alt_1_outlined,
              title: context.l.hhAddGuestTitle,
              image: 'assets/images/onb_personas.png',
              onTap: () => _editPerson(data.homeId!),
            ),
            SettingsRow(
              icon: Icons.logout_rounded,
              title: context.l.hhLeaveHome,
              danger: true,
              onTap: _leaveHome,
            ),
          ],
        ),
        ..._houseGroups(data),
      ],
    );
  }

  /// Todo lo de la casa, que antes estaba repartido con Ajustes: ficha,
  /// súpers, país, gastos, lo aprendido, vuestros números y los precios.
  List<Widget> _houseGroups(_HouseholdData data) {
    final homeId = data.homeId!;
    final extras = HomeExtras.current.value;
    void push(Widget screen) => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => screen));
    return [
      SettingsGroup(
        title: context.l.hhSecHouse,
        children: [
          SettingsRow(
            icon: Icons.home_work_outlined,
            title: context.l.hiTile,
            image: 'assets/images/casa_wifi.png',
            subtitle: context.l.hiTileSub,
            iconBg: AppColors.terracottaBg,
            iconFg: AppColors.terracotta,
            onTap: () => push(HomeInfoScreen(homeId: homeId)),
          ),
          SettingsRow(
            icon: Icons.local_drink_outlined,
            title: context.l.dlyTitle,
            image: 'assets/images/cat_bebida.png',
            subtitle: context.l.dlyTileSub,
            iconBg: AppColors.peachBg,
            iconFg: AppColors.peach,
            onTap: () => push(DailyItemsScreen(homeId: homeId)),
          ),
          if (extras.contains(HomeExtra.pets))
            SettingsRow(
              icon: Icons.pets_rounded,
              title: context.l.xtPets,
              image: 'assets/images/est_mascotas.png',
              subtitle: context.l.xtPetsSub,
              iconBg: AppColors.peachBg,
              iconFg: AppColors.peach,
              onTap: () => push(PetsScreen(homeId: homeId)),
            ),
          if (extras.contains(HomeExtra.trips))
            SettingsRow(
              icon: Icons.luggage_outlined,
              title: context.l.xtTrips,
              subtitle: context.l.xtTripsSub,
              iconBg: AppColors.frostBg,
              iconFg: AppColors.ink,
              onTap: () => push(AwayScreen(homeId: homeId)),
            ),
          if (extras.contains(HomeExtra.bills))
            SettingsRow(
              icon: Icons.receipt_long_outlined,
              title: context.l.xtBills,
              image: 'assets/images/est_pagos.png',
              subtitle: context.l.xtBillsSub,
              iconBg: AppColors.sageBg,
              iconFg: AppColors.sage,
              onTap: () => push(BillsScreen(homeId: homeId)),
            ),
          if (extras.contains(HomeExtra.guests))
            SettingsRow(
              icon: Icons.groups_outlined,
              title: context.l.xtGuests,
              image: 'assets/images/cat_cena.png',
              subtitle: context.l.xtGuestsSub,
              iconBg: AppColors.terracottaBg,
              iconFg: AppColors.terracotta,
              onTap: () => push(GuestsScreen(homeId: homeId)),
            ),
          if (extras.contains(HomeExtra.plants))
            SettingsRow(
              icon: Icons.local_florist_outlined,
              title: context.l.xtPlants,
              image: 'assets/images/est_exterior.png',
              subtitle: context.l.xtPlantsSub,
              iconBg: AppColors.sageBg,
              iconFg: AppColors.sage,
              onTap: () => push(PlantsScreen(homeId: homeId)),
            ),
          if (extras.contains(HomeExtra.car))
            SettingsRow(
              icon: Icons.directions_car_outlined,
              title: context.l.xtCar,
              subtitle: context.l.xtCarSub,
              iconBg: AppColors.frostBg,
              iconFg: AppColors.ink,
              onTap: () => push(CarScreen(homeId: homeId)),
            ),
          if (extras.contains(HomeExtra.meds))
            SettingsRow(
              icon: Icons.medical_services_outlined,
              title: context.l.medTitle,
              image: 'assets/images/zona_botiquin.png',
              subtitle: context.l.medExtraSub,
              iconBg: AppColors.sageBg,
              iconFg: AppColors.sage,
              onTap: () => push(MedicineCabinetScreen(homeId: homeId)),
            ),
          _supermarketsRow(data),
          ValueListenableBuilder(
            valueListenable: HomeCountry.current,
            builder: (context, country, _) => SettingsRow(
              icon: Icons.public_rounded,
              title: '${context.l.country}: ${country.flag} ${country.name}',
              image: 'assets/images/onb_hogar.png',
              subtitle: context.l.countryHint,
              onTap: () => _pickCountry(homeId),
            ),
          ),
          if (data.peopleCount > 1)
            SettingsRow(
              icon: Icons.handshake_outlined,
              title: context.l.sxTile,
              image: 'assets/images/ilust_cuentas.png',
              subtitle: context.l.sxTileSub,
              iconBg: AppColors.sageBg,
              iconFg: AppColors.sage,
              onTap: () => push(SharedExpensesScreen(homeId: homeId)),
            ),
          SettingsRow(
            icon: Icons.add_home_outlined,
            title: context.l.xtTile,
            subtitle: extras.length == HomeExtra.values.length
                ? context.l.xtTileAll
                : context.l.xtTileSub,
            onTap: () async {
              await showHomeExtrasSheet(context, homeId);
              if (mounted) setState(() {});
            },
          ),
          SettingsRow(
            icon: Icons.auto_awesome_outlined,
            title: context.l.hhLearned,
            image: 'assets/images/ilust_envases.png',
            subtitle: context.l.hhLearnedShort,
            onTap: () => push(PackSizesScreen(homeId: homeId)),
          ),
        ],
      ),
      SettingsGroup(
        title: context.l.hhSecNumbers,
        children: [
          // Gastos y tickets siempre; los puntos dentro solo con el
          // "Modo Puntos".
          SettingsRow(
            icon: Icons.receipt_long_outlined,
            title: context.l.hhExpenses,
            image: 'assets/images/ilust_ahorro.png',
            subtitle: context.l.hhExpensesSub,
            iconBg: AppColors.sageBg,
            iconFg: AppColors.sage,
            onTap: () => push(EconomyScreen(showPoints: data.pointsEnabled)),
          ),
          SettingsRow(
            icon: Icons.bar_chart_rounded,
            title: context.l.hhYourData,
            image: 'assets/images/ilust_plan_semana.png',
            subtitle: context.l.hhYourDataSub,
            iconBg: AppColors.lilacBg,
            iconFg: AppColors.lilac,
            onTap: () => push(const StatsScreen()),
          ),
        ],
      ),
      SettingsGroup(
        title: context.l.hhSecPrices,
        children: [
          SettingsRow(
            icon: Icons.sell_outlined,
            title: context.l.hhSharePrices,
            image: 'assets/images/ilust_ticket.png',
            subtitle: context.l.hhSharePricesHint,
            trailing: Switch(
              value: data.sharePrices,
              onChanged: (v) => _setSharePrices(homeId, v),
            ),
          ),
        ],
      ),
    ];
  }

  /// Persona del hogar: inicial en un círculo, nombre y su papel.
  /// [id] y [hasAccount] dicen de quién es el dibujo. [canEdit]: tocar la
  /// cara abre el selector (tu propio perfil o alguien sin cuenta).
  Widget _personRow(
    String name,
    String role, {
    required String id,
    required bool hasAccount,
    bool canEdit = false,
    Widget? trailing,
  }) {
    final face = PersonAvatar(name: name, id: id, size: 40);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
      child: Row(
        children: [
          if (canEdit)
            Semantics(
              button: true,
              label: context.l.avChange(name),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => _pickAvatar(name, id, hasAccount),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    face,
                    Positioned(
                      right: -3,
                      bottom: -3,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.cream, width: 2),
                        ),
                        child: Icon(
                          Icons.edit_rounded,
                          size: 10,
                          color: AppColors.cream,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            face,
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  role,
                  style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }

  /// Ajustes en grupos: tu perfil arriba y luego la app, avisos, tu casa,
  /// tus datos, cuenta y ayuda.
  Widget _buildSettings(_HouseholdData data) {
    final me = data.members.where((m) => m.isMe).firstOrNull;
    final myName = (me?.name?.trim().isNotEmpty ?? false)
        ? me!.name!.trim()
        : context.l.hhYou;
    final homeId = data.homeId!;
    void push(Widget screen) => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => screen));
    Text label(String t) => Text(
      t,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        SettingsProfileCard(
          name: myName,
          email: _client.auth.currentUser?.email,
          editLabel: context.l.stEditName,
          onEdit: () => _editMyName(me?.name ?? ''),
        ),
        SettingsGroup(
          title: context.l.stSecForYou,
          children: [
            SettingsRow(
              icon: Icons.favorite_outline,
              title: context.l.hhNutrition,
              image: 'assets/images/onb_cabeza.png',
              subtitle: context.l.hhNutritionSub,
              iconBg: AppColors.terracottaBg,
              iconFg: AppColors.terracotta,
              onTap: () => push(const NutritionProfileScreen()),
            ),
          ],
        ),
        SettingsGroup(
          title: context.l.stSecApp,
          children: [
            if (widget.onCustomizeHome case final customize?)
              SettingsRow(
                icon: Icons.tune_rounded,
                title: context.l.homeCustomize,
                image: 'assets/images/casa_notas.png',
                subtitle: context.l.hhCustomizeHomeSub,
                onTap: customize,
              ),
            SettingsBlock(child: UsageModePicker(onChanged: _reload)),
            SettingsBlock(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  label(context.l.hhAppearance),
                  const SizedBox(height: 8),
                  ValueListenableBuilder(
                    valueListenable: ThemePreference.mode,
                    builder: (context, mode, _) => SegmentedPill(
                      labels: [
                        for (final m in AppThemeMode.values)
                          context.l.themeMode(m.name),
                      ],
                      selected: AppThemeMode.values.indexOf(mode),
                      onChanged: (i) =>
                          ThemePreference.set(AppThemeMode.values[i]),
                    ),
                  ),
                  const SizedBox(height: 16),
                  label(context.l.hhLookTitle),
                  const SizedBox(height: 8),
                  ValueListenableBuilder(
                    valueListenable: ThemePreference.look,
                    builder: (context, look, _) => SegmentedPill(
                      labels: [
                        for (final l in AppLook.values)
                          context.l.hhLookName(l.name),
                      ],
                      selected: AppLook.values.indexOf(look),
                      onChanged: (i) =>
                          ThemePreference.setLook(AppLook.values[i]),
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: ThemePreference.look,
                    builder: (context, look, _) => look != AppLook.calida
                        ? const SizedBox.shrink()
                        : ValueListenableBuilder(
                            valueListenable: ThemePreference.drawings,
                            builder: (context, on, _) => Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: SwitchListTile.adaptive(
                                contentPadding: EdgeInsets.zero,
                                value: on,
                                onChanged: ThemePreference.setDrawings,
                                title: Text(
                                  context.l.stDrawings,
                                  style: AppTextStyles.bodyStrong,
                                ),
                                subtitle: Text(
                                  context.l.stDrawingsSub,
                                  style: AppTextStyles.bodyMuted,
                                ),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
            ValueListenableBuilder(
              valueListenable: ThemePreference.language,
              builder: (context, code, _) => SettingsRow(
                icon: Icons.translate_rounded,
                title: context.l.stLanguage,
                subtitle: code == null
                    ? context.l.stLanguageAuto
                    : appLanguageNames[code] ?? code,
                onTap: _pickLanguage,
              ),
            ),
          ],
        ),
        SettingsGroup(
          title: context.l.stSecAlerts,
          children: [
            ValueListenableBuilder(
              valueListenable: Reminders.off,
              builder: (context, off, _) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    for (final k in Reminders.kinds)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(context.l.remKind(k)),
                        value: !off.contains(k),
                        onChanged: (v) async {
                          await Reminders.setOn(k, v);
                          await Reminders.sync(_client);
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SettingsGroup(
          title: context.l.stSecAccount,
          children: [
            SettingsRow(
              icon: Icons.download_outlined,
              title: context.l.dxTile,
              subtitle: context.l.dxTileSub,
              onTap: () => _exportData(homeId),
            ),
            SettingsRow(
              icon: Icons.workspace_premium_outlined,
              title: context.l.hhYourPlan,
              image: 'assets/images/miau_celebrando.png',
              subtitle: context.l.hhYourPlanSub,
              iconBg: AppColors.goldBg,
              iconFg: AppColors.woodDark,
              onTap: () => push(PlanUsageScreen(homeId: homeId)),
            ),
            SettingsRow(
              icon: Icons.logout_rounded,
              title: context.l.hhSignOut,
              onTap: _logout,
            ),
            SettingsRow(
              icon: Icons.delete_outline_rounded,
              title: context.l.hhDeleteAccount,
              danger: true,
              onTap: _deleteAccount,
            ),
          ],
        ),
        SettingsGroup(
          title: context.l.stSecHelp,
          children: [
            SettingsRow(
              icon: Icons.explore_outlined,
              title: context.l.stTour,
              subtitle: context.l.stTourSub,
              image: 'assets/images/bienvenida_casa.png',
              onTap: _replayTour,
            ),
            SettingsRow(
              icon: Icons.mail_outline_rounded,
              title: context.l.stSupport,
              subtitle: '${context.l.stSupportSub} · $supportEmail',
              onTap: () => launchUrl(Uri.parse('mailto:$supportEmail')),
            ),
            SettingsRow(
              icon: Icons.privacy_tip_outlined,
              title: context.l.stPrivacy,
              subtitle: context.l.stPrivacySub,
              onTap: () => push(const PrivacyScreen()),
            ),
          ],
        ),
      ],
    );
  }

  /// Vuelve a la pantalla principal y repite el minitour.
  void _replayTour() {
    Navigator.of(context).popUntil((r) => r.isFirst);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => MainShell.current?.startTour(),
    );
  }

  /// Tu nombre en el hogar (tareas, reparto, gastos...).
  Future<void> _editMyName(String current) async {
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        backgroundColor: AppColors.cream,
        title: Text(context.l.stEditName),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l.stNameHint, style: AppTextStyles.bodyMuted),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.card,
                border: SoftInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: Text(context.l.save),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty || name == current.trim()) return;
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return;
    try {
      await _client.from('profiles').update({'full_name': name}).eq('id', uid);
      if (!mounted) return;
      _snack(context.l.stNameSaved);
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e), error: true);
    }
  }

  /// Idioma de la app: el del móvil o uno de los que tiene.
  Future<void> _pickLanguage() async {
    final current = ThemePreference.language.value;
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(
                context.l.stLanguage,
                style: AppTextStyles.sheetTitle,
              ),
            ),
            for (final entry in <MapEntry<String, String>>[
              MapEntry('', context.l.stLanguageAuto),
              ...appLanguageNames.entries,
            ])
              ListTile(
                title: Text(entry.value),
                trailing: (current ?? '') == entry.key
                    ? Icon(Icons.check_rounded, color: AppColors.terracotta)
                    : null,
                onTap: () => Navigator.of(ctx).pop(entry.key),
              ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    await ThemePreference.setLanguage(picked.isEmpty ? null : picked);
  }

  /// Tarjeta de supermercados del hogar: chips de los elegidos (o un texto si
  /// no hay ninguno) y un botón para editarlos.
  /// Invitar: código corto que caduca. Uno nuevo anula el anterior.
  Widget _inviteCard(_HouseholdData data) {
    final invite = data.invite;
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l.hhInvite,
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          const SizedBox(height: 12),
          if (invite == null)
            FilledButton.icon(
              onPressed: _newInvite,
              icon: const Icon(Icons.person_add_alt_1_rounded, size: 20),
              label: Text(context.l.hhCreateCode),
            )
          else ...[
            Row(
              children: [
                Expanded(
                  child: SelectableText(
                    formatInviteCode(invite.code),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: context.l.hhCopy,
                  icon: Icon(Icons.copy_rounded, color: AppColors.woodDark),
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: formatInviteCode(invite.code)),
                    );
                    _snack(context.l.hhCodeCopied);
                  },
                ),
              ],
            ),
            const SizedBox(height: 4),
            FilledButton.icon(
              onPressed: () => _sendInvite(invite.code),
              icon: const Icon(Icons.ios_share_rounded, size: 20),
              label: Text(context.l.hhSendInvite),
            ),
            const SizedBox(height: 8),
            Text(
              context.l.hhValidUntil(
                DateFormat.MMMMd(
                  Localizations.localeOf(context).toString(),
                ).format(invite.expiresAt),
              ),
              style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _newInvite,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(context.l.hhNewCode),
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Código copiado del mensaje de invitación, listo para pegar solo.
  Future<String> _clipboardCode() async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      final code = inviteCodeIn(data?.text);
      return code == null ? '' : formatInviteCode(code);
    } catch (_) {
      return '';
    }
  }

  void _openPeques(_HouseholdData data, HomePerson p) {
    final kids = PequesGuide.kidsOf(data.people, DateTime.now());
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PequesScreen(
          homeId: data.homeId!,
          kids: kids,
          initial: kids.indexWhere((k) => k.id == p.id),
        ),
      ),
    );
  }

  /// Mensaje listo para WhatsApp con el código. Quien lo recibe solo tiene
  /// que copiarlo: la app encuentra el código al ir a unirse.
  Future<void> _sendInvite(String code) async {
    FirstSteps.mark(FirstStep.invite);
    final box = context.findRenderObject() as RenderBox?;
    final text = context.l.hhInviteMessage(formatInviteCode(code));
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: text,
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) _snack(context.l.hhCodeCopied);
    }
  }

  /// Súpers del hogar: fila con su dibujo (toca para elegirlos) y debajo
  /// los elegidos con su logo. Las tiendas propias abren su ficha.
  Widget _supermarketsRow(_HouseholdData data) {
    final keys = data.supermarkets.where((k) => k.trim().isNotEmpty).toList();
    Widget chip(String k) {
      final sm = Supermarket.byKey(k);
      final avatar = sm == null
          ? null
          : SupermarketBadge(supermarket: sm, size: 20);
      final style = TextStyle(
        color: AppColors.sage,
        fontWeight: FontWeight.w600,
      );
      return Supermarket.isOwnKey(k)
          ? ActionChip(
              avatar: avatar,
              label: Text(Supermarket.labelFor(k)),
              onPressed: () => _openLocalStore(data, k),
              backgroundColor: AppColors.sageBg,
              side: BorderSide.none,
              labelStyle: style,
            )
          : Chip(
              avatar: avatar,
              label: Text(Supermarket.labelFor(k)),
              backgroundColor: AppColors.sageBg,
              side: BorderSide.none,
              labelStyle: style,
            );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsRow(
          icon: Icons.storefront_outlined,
          title: context.l.drSupers,
          image: 'assets/images/onb_compra.png',
          subtitle: keys.isEmpty ? context.l.hhSupersHint : null,
          iconBg: AppColors.sageBg,
          iconFg: AppColors.sage,
          trailing: Text(
            keys.isEmpty ? context.l.hhChoose : context.l.edit,
            style: TextStyle(
              color: AppColors.woodDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          onTap: () => _editSupermarkets(data),
        ),
        if (keys.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(72, 0, 12, 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final k in keys) chip(k)],
            ),
          ),
      ],
    );
  }

  Future<void> _setSharePrices(String homeId, bool value) async {
    try {
      await _client
          .from('homes')
          .update({'share_prices': value})
          .eq('id', homeId);
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhSaveError), error: true);
    }
  }

  /// Elige el país del hogar (moneda y precios de referencia).
  Future<void> _pickCountry(String homeId) async {
    final picked = await showModalBottomSheet<Country>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            for (final c in Country.all)
              ListTile(
                leading: Text(c.flag, style: const TextStyle(fontSize: 24)),
                title: Text(aisleLabel(context, c.name)),
                trailing: c == HomeCountry.current.value
                    ? Icon(Icons.check_rounded, color: AppColors.woodDark)
                    : null,
                onTap: () => Navigator.pop(ctx, c),
              ),
          ],
        ),
      ),
    );
    if (picked == null) return;
    try {
      await HomeCountry.set(_client, homeId, picked);
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhCountryError), error: true);
    }
  }

  /// Bottom sheet para elegir uno o varios supermercados (opcional). Guarda la
  /// selección en homes.supermarkets. Cualquier miembro del hogar puede
  /// editarla (igual que el nombre del hogar).
  Future<void> _editSupermarkets(_HouseholdData data) async {
    final selected = {...data.supermarkets};
    final countryMarkets = Supermarket.forCountry(
      HomeCountry.current.value.code,
    );
    final availableKeys = {for (final s in countryMarkets) s.key};
    final nearbyService = NearbyStoresService();
    final placeCtrl = TextEditingController();
    var detecting = false;
    var showPlaceInput = false;
    // Tiendas propias: las del hogar y las que se añadan aquí.
    final ownKeys = [
      for (final k in data.supermarkets)
        if (Supermarket.isOwnKey(k)) k,
    ];
    var ownName = '';
    var ownFieldSeq = 0;
    String? detectedPlace;
    String? detectError;

    List<String>? result;
    try {
      result = await showModalBottomSheet<List<String>>(
        context: context,
        backgroundColor: AppColors.cream,
        isScrollControlled: true,
        useSafeArea: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setSheet) {
            Future<void> applyDetected(
              Future<NearbyStoresResult> Function() loader,
            ) async {
              if (detecting) return;
              setSheet(() {
                detecting = true;
                detectError = null;
              });
              try {
                final res = await loader();
                if (!ctx.mounted) return;
                final matched = [
                  for (final k in res.storeKeys)
                    if (availableKeys.contains(k) || Supermarket.isOwnKey(k)) k,
                ];
                setSheet(() {
                  detecting = false;
                  showPlaceInput = false;
                  detectedPlace = res.placeLabel;
                  detectError = null;
                  if (matched.isNotEmpty) {
                    selected
                      ..removeWhere((k) => !Supermarket.isOwnKey(k))
                      ..addAll(matched);
                    for (final k in matched) {
                      if (Supermarket.isOwnKey(k) && !ownKeys.contains(k)) {
                        ownKeys.add(k);
                      }
                    }
                  }
                });
              } catch (e) {
                if (!ctx.mounted) return;
                final l = ctx.l;
                final kind = e is NearbyLocationException
                    ? e.kind
                    : NearbyLocationErrorKind.unavailable;
                setSheet(() {
                  detecting = false;
                  showPlaceInput = true;
                  detectedPlace = null;
                  detectError = switch (kind) {
                    NearbyLocationErrorKind.placeNotFound =>
                      l.shopComparePlaceNotFound,
                    NearbyLocationErrorKind.network => l.shopCompareError,
                    _ => l.shopCompareLocationDenied,
                  };
                });
              }
            }

            void addOwn() {
              final name = ownName.trim();
              if (Supermarket.ownSlug(name).isEmpty) return;
              final key =
                  Supermarket.matchOwnKey(name, ownKeys) ??
                  Supermarket.ownKey(name);
              if (!ownKeys.contains(key)) ownKeys.add(key);
              selected.add(key);
              ownName = '';
              ownFieldSeq++;
            }

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  16,
                  20,
                  20 + MediaQuery.viewInsetsOf(ctx).bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ctx.l.hhWhereShop,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ctx.l.hhPickMany,
                      style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: detecting
                              ? null
                              : () => applyDetected(
                                  nearbyService.findNearCurrentLocation,
                                ),
                          icon: detecting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.near_me_outlined, size: 18),
                          label: Text(ctx.l.hhDetectNearby),
                        ),
                        if (detectedPlace != null)
                          Text(
                            ctx.l.hhDetectedIn(detectedPlace!),
                            style: AppTextStyles.label.copyWith(
                              color: AppColors.sage,
                            ),
                          ),
                      ],
                    ),
                    if (showPlaceInput) ...[
                      const SizedBox(height: 8),
                      if (detectError != null) ...[
                        Text(
                          detectError!,
                          style: AppTextStyles.label.copyWith(
                            color: AppColors.terracottaText,
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: placeCtrl,
                              enabled: !detecting,
                              textInputAction: TextInputAction.search,
                              onSubmitted: (q) => applyDetected(
                                () => nearbyService.findNearQuery(q),
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                hintText: ctx.l.shopComparePlaceHint,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                border: SoftInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.sm,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FilledButton(
                            onPressed: detecting
                                ? null
                                : () => applyDetected(
                                    () => nearbyService.findNearQuery(
                                      placeCtrl.text,
                                    ),
                                  ),
                            child: Text(ctx.l.shopCompareSearch),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 8),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              ctx.l.hhOwnStores,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            ctx.l.hhOwnStoresHint,
                            style: TextStyle(
                              color: AppColors.inkMuted,
                              fontSize: 13,
                            ),
                          ),
                          for (final k in ownKeys)
                            CheckboxListTile(
                              value: selected.contains(k),
                              activeColor: AppColors.woodDark,
                              contentPadding: EdgeInsets.zero,
                              secondary: Icon(
                                Icons.storefront_outlined,
                                color: AppColors.sage,
                              ),
                              title: Text(Supermarket.labelFor(k)),
                              onChanged: (v) => setSheet(() {
                                if (v == true) {
                                  selected.add(k);
                                } else {
                                  selected.remove(k);
                                }
                              }),
                            ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    key: ValueKey('own-$ownFieldSeq'),
                                    onChanged: (v) => ownName = v,
                                    textCapitalization:
                                        TextCapitalization.words,
                                    textInputAction: TextInputAction.done,
                                    onSubmitted: (_) => setSheet(addOwn),
                                    decoration: InputDecoration(
                                      isDense: true,
                                      hintText: ctx.l.hhOwnStoreName,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 10,
                                          ),
                                      border: SoftInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.sm,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton(
                                  onPressed: () => setSheet(addOwn),
                                  child: Text(ctx.l.hhOwnStoreAdd),
                                ),
                              ],
                            ),
                          ),
                          const Divider(),
                          ...countryMarkets.map((s) {
                            final isSel = selected.contains(s.key);
                            return CheckboxListTile(
                              value: isSel,
                              activeColor: AppColors.woodDark,
                              contentPadding: EdgeInsets.zero,
                              title: Text(s.label),
                              onChanged: (v) => setSheet(() {
                                if (v == true) {
                                  selected.add(s.key);
                                } else {
                                  selected.remove(s.key);
                                }
                              }),
                            );
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.of(ctx).pop(selected.toList()),
                        child: Text(ctx.l.save),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    } finally {
      placeCtrl.dispose();
    }

    if (result == null) return;
    try {
      await _client
          .from('homes')
          .update({'supermarkets': result})
          .eq('id', data.homeId!);
      // Fichas: las tiendas propias quitadas dejan de salir en el mapa.
      final stores = LocalStoresService(_client);
      for (final k in data.supermarkets) {
        if (Supermarket.isOwnKey(k) && !result.contains(k)) {
          await stores.delete(data.homeId!, Supermarket.ownName(k));
        }
      }
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhSaveError), error: true);
    }
  }

  /// Ficha de una tienda propia (dirección y mapa). "Quitar" la saca del
  /// hogar.
  Future<void> _openLocalStore(_HouseholdData data, String key) async {
    final homeId = data.homeId;
    if (homeId == null) return;
    final service = LocalStoresService(_client);
    final name = Supermarket.ownName(key);
    final saved = await service.list(homeId);
    if (!mounted) return;
    final store = saved.firstWhere(
      (s) => s.name == name,
      orElse: () => LocalStore(name: name),
    );
    final res = await showLocalStoreSheet(context, store, homeId: homeId);
    if (res == null || !mounted) return;
    try {
      switch (res) {
        case LocalStoreSaved(:final store):
          await service.save(homeId, store);
        case LocalStoreRemoved():
          final next = [...data.supermarkets]..remove(key);
          await _client
              .from('homes')
              .update({'supermarkets': next})
              .eq('id', homeId);
          await service.delete(homeId, name);
          _reload();
      }
    } catch (e) {
      if (!mounted) return;
      _snack(friendlyError(e, context.l.hhSaveError), error: true);
    }
  }

  /// Avatar circular con la inicial del nombre y un color cálido estable
  /// derivado del propio nombre (misma persona = mismo color).
  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.cardDecoration(),
      // Material propio: sin él, la pulsación de las filas queda debajo del
      // color de la tarjeta y no se ve.
      child: Material(type: MaterialType.transparency, child: child),
    );
  }
}

/// Correo de soporte de la app.
const supportEmail = 'prezhomeapp@gmail.com';

/// Idiomas de la app, cada uno con su nombre en su idioma.
const appLanguageNames = {
  'es': 'Español',
  'en': 'English',
  'pt': 'Português',
  'fr': 'Français',
  'it': 'Italiano',
  'de': 'Deutsch',
  'bs': 'Bosanski',
  'ca': 'Català',
};

class _HouseholdData {
  final String? homeId;
  final String? homeName;
  final List<_Member> members;

  /// Personas de casa sin cuenta (id -> nombre).
  final List<HomePerson> people;
  int get peopleCount => members.length + people.length;
  final List<String> supermarkets; // claves canónicas de súper del hogar

  /// Comparte (anónimos) los precios de sus tickets con otras casas.
  final bool sharePrices;

  /// Código de invitación vigente (null si no hay).
  final HomeInvite? invite;

  bool get iAmOwner => members.any((m) => m.isMe && m.role == 'owner');

  /// "Modo Puntos" activado: controla si se muestra el acceso a Economía.
  final bool pointsEnabled;
  _HouseholdData({
    required this.homeId,
    this.homeName,
    this.members = const [],
    this.people = const [],
    this.supermarkets = const [],
    this.sharePrices = true,
    this.pointsEnabled = true,
    this.invite,
  });
}

class _Member {
  final String userId;
  final String role;
  final String? name;
  final bool isMe;
  _Member({
    required this.userId,
    required this.role,
    this.name,
    required this.isMe,
  });
}
