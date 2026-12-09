import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/l10n.dart';
import '../models/home_extras.dart';
import '../services/home_extras.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';

String? homeExtraImage(HomeExtra e) => switch (e) {
  HomeExtra.pets => 'assets/images/casa_mascotas.png',
  HomeExtra.bills => 'assets/images/casa_facturas.png',
  HomeExtra.guests => 'assets/images/casa_invitados.png',
  HomeExtra.plants => 'assets/images/casa_plantas.png',
  HomeExtra.meds => 'assets/images/zona_botiquin.png',
  HomeExtra.trips => 'assets/images/casa_viaje.png',
  HomeExtra.car => 'assets/images/casa_coche.png',
};

/// Icono cuando el apartado no tiene dibujo.
IconData homeExtraIcon(HomeExtra e) => switch (e) {
  HomeExtra.pets => Icons.pets_outlined,
  HomeExtra.bills => Icons.receipt_long_outlined,
  HomeExtra.trips => Icons.luggage_outlined,
  HomeExtra.guests => Icons.groups_outlined,
  HomeExtra.plants => Icons.local_florist_outlined,
  HomeExtra.car => Icons.directions_car_outlined,
  HomeExtra.meds => Icons.medical_services_outlined,
};

String homeExtraTitle(BuildContext context, HomeExtra e) => switch (e) {
  HomeExtra.pets => context.l.xtPets,
  HomeExtra.bills => context.l.xtBills,
  HomeExtra.trips => context.l.xtTrips,
  HomeExtra.guests => context.l.xtGuests,
  HomeExtra.plants => context.l.xtPlants,
  HomeExtra.car => context.l.xtCar,
  HomeExtra.meds => context.l.medTitle,
};

String homeExtraSub(BuildContext context, HomeExtra e) => switch (e) {
  HomeExtra.pets => context.l.xtPetsSub,
  HomeExtra.bills => context.l.xtBillsSub,
  HomeExtra.trips => context.l.xtTripsSub,
  HomeExtra.guests => context.l.xtGuestsSub,
  HomeExtra.plants => context.l.xtPlantsSub,
  HomeExtra.car => context.l.xtCarSub,
  HomeExtra.meds => context.l.medExtraSub,
};

/// «¿Qué más hay en tu casa?»: enciende o apaga los apartados opcionales.
/// Apagado no borra nada; solo deja de verse.
Future<void> showHomeExtrasSheet(BuildContext context, String homeId) =>
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => _ExtrasSheet(homeId: homeId),
    );

class _ExtrasSheet extends StatelessWidget {
  const _ExtrasSheet({required this.homeId});

  final String homeId;

  Future<void> _toggle(BuildContext context, HomeExtra e, bool on) async {
    HapticFeedback.selectionClick();
    try {
      await HomeExtras(Supabase.instance.client).set(homeId, e, on);
    } catch (err) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(err, context.l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: ValueListenableBuilder<Set<HomeExtra>>(
          valueListenable: HomeExtras.current,
          builder: (context, on, _) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.xtSheetTitle, style: AppTextStyles.sheetTitle),
              const SizedBox(height: 4),
              Text(l.xtSheetSub, style: AppTextStyles.bodyMuted),
              const SizedBox(height: 12),
              for (final e in HomeExtra.values)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: SizedBox(
                    width: 48,
                    height: 48,
                    child: switch (homeExtraImage(e)) {
                      final img? => Image.asset(
                        img,
                        width: 48,
                        height: 48,
                        cacheWidth: 144,
                      ),
                      null => Icon(
                        homeExtraIcon(e),
                        size: 30,
                        color: AppColors.terracotta,
                      ),
                    },
                  ),
                  title: Text(
                    homeExtraTitle(context, e),
                    style: AppTextStyles.titleSmall,
                  ),
                  subtitle: Text(
                    homeExtraSub(context, e),
                    style: AppTextStyles.labelMuted,
                  ),
                  value: on.contains(e),
                  onChanged: (v) => _toggle(context, e, v),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
