import 'dart:async';

import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/food_photo_service.dart';
import '../services/count_prefs.dart';
import '../services/price_memory.dart';
import '../services/product_photo_resolver.dart';
import '../services/product_search_service.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';
import '../utils/practical_quantity.dart';
import '../utils/shopping_display.dart';
import 'product_search_sheet.dart';

/// Opciones para cambiar la foto de un producto (compra y despensa). Cada una
/// cierra la hoja devolviendo su acción, que se pasa a [pickProductPhoto].
List<Widget> productPhotoTiles(
  BuildContext ctx, {
  required String name,
  String? imageUrl,
}) {
  Widget tile(IconData icon, String title, String action) => ListTile(
    leading: Icon(icon, color: AppColors.woodDark),
    title: Text(title),
    onTap: () => Navigator.of(ctx).pop(action),
  );
  return [
    tile(Icons.storefront_rounded, ctx.l.phStore, 'store'),
    tile(Icons.photo_camera_outlined, ctx.l.phCamera, 'camera'),
    tile(Icons.photo_library_outlined, ctx.l.phGallery, 'gallery'),
  ];
}

/// Acciones que devuelven las opciones de [productPhotoTiles].
const productPhotoActions = {'camera', 'gallery', 'store'};

/// Hace la acción de foto [action] y devuelve la URL nueva (ya recordada para
/// el hogar), o null si se cancela o falla (el fallo se avisa aquí).
Future<String?> pickProductPhoto(
  BuildContext context,
  String action, {
  required String homeId,
  required String name,
  String? imageUrl,
  String? supermarketKey,
}) async {
  final client = Supabase.instance.client;
  final messenger = ScaffoldMessenger.of(context);
  final errorText = context.l.phError;
  try {
    final String? url;
    switch (action) {
      case 'camera' || 'gallery':
        final file = await ImagePicker().pickImage(
          source: action == 'camera' ? ImageSource.camera : ImageSource.gallery,
          maxWidth: 1000,
          imageQuality: 82,
        );
        if (file == null) return null;
        final bytes = await file.readAsBytes();
        final ext = file.name.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
        final path =
            '$homeId/shop_${DateTime.now().millisecondsSinceEpoch}.$ext';
        // El bucket recipe-images se reutiliza (ya tiene políticas públicas).
        await client.storage
            .from('recipe-images')
            .uploadBinary(
              path,
              bytes,
              fileOptions: FileOptions(
                contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
                upsert: false,
              ),
            );
        url = client.storage.from('recipe-images').getPublicUrl(path);
        // La IA la revisa y, si solo sale el producto, la ven todos. En
        // segundo plano: no hace esperar ni falla nada.
        unawaited(
          client.functions
              .invoke(
                'product-photo-share',
                body: {
                  'name': name,
                  'key': sharedPhotoKey(FoodPhotoService.cacheKey(name)),
                  'url': url,
                },
              )
              .then((_) {}, onError: (_) {}),
        );
      case 'store':
        final product = await showProductSearchSheet(
          context,
          initialQuery: shoppingCleanName(name),
          supermarketKey: supermarketKey,
          pickPhotoMode: true,
        );
        url = product?.imageUrl;
        if (url == null) return null;
        // El precio del producto elegido pasa a ser el "≈" de ese alimento.
        if (product != null)
          await rememberChosenProduct(client, homeId, name, product);
      default:
        return null;
    }
    // Elegida a mano: sale siempre para ese alimento (compra y despensa)
    // hasta que se cambie otra vez.
    await FoodPhotoService(
      client,
    ).rememberPhoto(homeId: homeId, name: name, url: url, manual: true);
    return url;
  } catch (e) {
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(friendlyError(e, errorText)),
        backgroundColor: AppColors.expired,
      ),
    );
    return null;
  }
}

/// Precio y envase del producto elegido en el súper: el "≈" de ese alimento
/// pasa a ser su precio, repartido por lo que trae el envase (la malla de
/// 1 kg a 1,99 € son 0,24 € por tomate). Si el catálogo da precio por kg o
/// litro (a granel), se guarda ese.
Future<void> rememberChosenProduct(
  SupabaseClient client,
  String homeId,
  String name,
  SupermarketProduct product,
) async {
  final perUnit = product.unitPrice;
  final byWeight = switch ((product.unit ?? '').toLowerCase()) {
    'kg' => (size: 1000.0, unit: 'g'),
    'l' => (size: 1000.0, unit: 'ml'),
    _ => null,
  };
  final measure =
      parsePackageQuantity(product.quantity) ??
      parsePackageQuantity(product.name);
  final pack = measure == null ? null : packMeasureOf(measure);
  // Sin medida del envase pero con €/kg (a granel): se cuenta por kilo.
  final useWeight = pack == null && byWeight != null && perUnit != null;
  final price = useWeight ? perUnit : product.price;
  if (price == null) return;
  await PriceMemory(client).rememberCatalogPrice(homeId, name, price);
  // Solo para lo que se cuenta en piezas o a peso (fruta, verdura, a
  // granel): ahí el precio se reparte por kilo. Un envase de 2 coulants
  // guardado como 180 g haría que En casa contara gramos en vez de coulants.
  final chosen = useWeight ? byWeight : pack;
  if (chosen == null || (!useWeight && pieceGrams(name) == null)) return;
  await CountPrefs(
    client,
  ).rememberPack(homeId, name, chosen, loose: looseProduceGrams(name) != null);
}

/// 1 kg → 1000 g, 1,5 litros → 1500 ml.
PackMeasure? packMeasureOf(({double quantity, String unit}) m) =>
    switch (m.unit) {
      'g' => (size: m.quantity, unit: 'g'),
      'kg' => (size: m.quantity * 1000, unit: 'g'),
      'ml' => (size: m.quantity, unit: 'ml'),
      'litros' => (size: m.quantity * 1000, unit: 'ml'),
      _ => null,
    };
