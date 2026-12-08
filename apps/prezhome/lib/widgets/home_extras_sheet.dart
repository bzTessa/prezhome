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
  HomeExtra.trips => 'assets/images/casa_viaje.png',
  HomeExtra.guests => 'assets/images/casa_invitados.png',
  HomeExtra.plants => 'assets/images/casa_plantas.png',
  HomeExtra.car => 'assets/images/casa_coche.png',
  HomeExtra.meds => 'assets/images/zona_botiquin.png',
};

/// Dibujo pequeño de lo que toca (solo se ve con «Con dibujos»). Null si
/// aún no tiene dibujo propio (papeles de la casa).
String? houseDueImage(HouseDue d) => d.kind == 'document'
    ? null
    : 'assets/images/${switch (d.kind) {
        'care' => switch (d.care!.kind) {
          'vaccine' => 'dia_vacuna',
          'deworm_in' || 'deworm_out' => 'dia_pipeta',
          'grooming' => 'dia_peluqueria',
          _ => 'dia_veterinario',
        },
        'food' => 'dia_pienso',
        'renewal' => switch (d.bill!.kind) {
          'power' || 'gas' => 'dia_luz',
          'water' => 'dia_agua',
          'internet' || 'mobile' => 'dia_internet',
          'home_insurance' || 'car_insurance' || 'health_insurance' || 'life_insurance' => 'dia_seguro',
          'rent' || 'mortgage' => 'dia_alquiler',
          _ => 'casa_facturas',
        },
        'car' => switch (d.carCare!.kind) {
          'itv' => 'dia_itv',
          'tyres' => 'dia_ruedas',
          'service' || 'other' => 'dia_taller',
          _ => 'casa_coche',
        },
        'guests' => 'dia_invitados',
        _ => 'casa_facturas',
      }}.png';

/// Dibujo de cada casilla de «Para cerrar la casa».
String awayChecklistImage(String key) =>
    'assets/images/${switch (key) {
      'fridge' => 'dia_nevera',
      'trash' => 'dia_basura',
      'plants' => 'dia_regar',
      'pets' => 'dia_mascota_cuidada',
      'windows' => 'dia_ventanas',
      'plugs' => 'dia_enchufes',
      'heating' => 'dia_calefaccion',
      'water' => 'dia_llave_paso',
      'keys' => 'dia_llaves',
      _ => 'casa_viaje',
    }}.png';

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
                      final img? when !AppColors.sober => Image.asset(
                        img,
                        width: 48,
                        height: 48,
                        cacheWidth: 144,
                      ),
                      _ => Icon(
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
