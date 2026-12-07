import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/l10n.dart';
import '../models/home_extras.dart';
import '../services/home_extras.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';

String homeExtraImage(HomeExtra e) => switch (e) {
  HomeExtra.pets => 'assets/images/est_mascotas.png',
  HomeExtra.bills => 'assets/images/est_pagos.png',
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
                  secondary: Image.asset(
                    homeExtraImage(e),
                    width: 48,
                    height: 48,
                  ),
                  title: Text(
                    e == HomeExtra.pets ? l.xtPets : l.xtBills,
                    style: AppTextStyles.titleSmall,
                  ),
                  subtitle: Text(
                    e == HomeExtra.pets ? l.xtPetsSub : l.xtBillsSub,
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
