import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/drawn_icons.dart';
import '../widgets/product_icons.dart';
import 'food_photo_service.dart';
import 'home_country.dart';
import 'home_supermarkets.dart';
import 'product_search_service.dart';

/// Elige la URL de foto a usar en el alta por nombre, respetando la prioridad:
/// catálogo/OFF ([catalog]) manda, luego el banco de fotos recipe-photo
/// ([fallback]) y, en último término, la foto previa del item ([previous]).
/// Las cadenas vacías se tratan como null para no pintar un hueco. Devuelve
/// null solo si no hay ninguna foto por ninguna vía. Función PURA, sin efectos.
String? pickImageUrl({String? catalog, String? fallback, String? previous}) {
  String? clean(String? url) => (url == null || url.isEmpty) ? null : url;
  return clean(catalog) ?? clean(fallback) ?? clean(previous);
}

/// Fotos que no se han podido cargar en este móvil (la web del súper falla o
/// la bloquea): se buscan otras en su lugar. Lo rellena [FoodImage].
final Set<String> brokenPhotos = {};

final _workingConsumPhoto = RegExp(
  r'_\d+\.(?:jpg|jpeg|png|webp)(?:\?|$)',
  caseSensitive: false,
);

/// Si [url] no se puede enseñar: falló en este móvil o es una URL antigua de
/// Consum (las buenas llevan sufijo `_001.jpg`).
bool isBrokenPhoto(String? url) =>
    url != null &&
    (brokenPhotos.contains(url) ||
        (url.contains('cdn-consum.') && !_workingConsumPhoto.hasMatch(url)));

/// Foto de banco de imágenes (Unsplash, Pexels): en la compra salen
/// demasiado al azar, así que no se usan para productos.
bool isStockPhoto(String? url) {
  if (url == null || url.isEmpty) return false;
  final host = Uri.tryParse(url)?.host ?? '';
  return host.contains('unsplash.com') || host.contains('pexels.com');
}

/// Solo las fotos de Open Food Facts se comparten entre hogares (misma regla
/// que el check de `product_photo_shared`); nunca una foto de la persona.
bool isSharablePhoto(String url) =>
    RegExp(r'^https://images\.openfoodfacts\.(org|net)/').hasMatch(url);

/// Foto de producto hecha por alguien con el móvil (bucket recipe-images,
/// `<hogar>/shop_<n>`): nunca gana a la del catálogo de un súper.
bool isCommunityPhoto(String? url) =>
    url != null &&
    RegExp(r'/recipe-images/[0-9a-f-]{36}/shop_\d+\.(jpg|png)$').hasMatch(url);

/// Clave en `product_photo_shared` de las fotos elegidas con la regla nueva;
/// las filas antiguas (sin prefijo) se ignoran.
String sharedPhotoKey(String key) => 'v2|$key';

/// Decide qué foto guardar al revisar una ya puesta: [current] es la actual y
/// [resolved] la que acaba de devolver la búsqueda. Devuelve la URL a escribir
/// o null si NO hay que tocar nada. Lógica PURA.
///
/// Regla clave (bug de la foto que desaparece): NUNCA se borra una foto buena
/// escribiendo null. Si la búsqueda no encuentra nada ([resolved] == null) se
/// deja la que había, aunque se sospeche que no es exactamente ese producto:
/// una foto real aunque sea aproximada es mejor que un hueco en blanco, y la
/// persona siempre puede cambiarla a mano. Solo se actualiza cuando hay una
/// foto nueva distinta de la actual.
String? photoUpdateOrNull(String? current, String? resolved) {
  if (resolved == null || resolved.isEmpty) return null;
  if (resolved == (current ?? '')) return null;
  return resolved;
}

/// Foto de producto para la compra: la del envase en Open Food Facts (del
/// súper principal si lo hay), solo si el producto es claramente lo buscado.
/// Las fotos ya guardadas se comprueban antes de reutilizarlas. Lo encontrado se guarda por hogar y se
/// reutiliza. Si no hay producto, null: se ve la ilustración del alimento.
class ProductPhotoResolver {
  ProductPhotoResolver(
    this._client, {
    ProductSearchService? search,
    FoodPhotoService? photos,
    Duration throttleWait = const Duration(seconds: 8),
  }) : _search = search ?? ProductSearchService(),
       _photos = photos ?? FoodPhotoService(_client),
       _throttleWait = throttleWait;

  final SupabaseClient _client;
  final ProductSearchService _search;
  final FoodPhotoService _photos;
  final Duration _throttleWait;

  /// Decide la foto del alta POR NOMBRE combinando las tres vías con su
  /// prioridad real (la misma que ejercía el `else if` de la pantalla): el
  /// catálogo/OFF de [resolveWithPrice] manda; si no da foto se cae al banco de
  /// fotos recipe-photo ([FoodPhotoService.resolvePhotoUrl], modo 'ingredient')
  /// y, en último recurso, se conserva la foto [previous] del item. Devuelve la
  /// URL elegida (o null) y el precio real de catálogo para recordarlo.
  ///
  /// El respaldo al banco SOLO se consulta cuando el catálogo/OFF no trae foto,
  /// así un producto con foto oficial nunca dispara la segunda búsqueda ni se
  /// la pisa el banco. Este método concentra el CABLEADO (antes inline en la
  /// pantalla) para poder probarlo sin montar Supabase: un test puede verificar
  /// que, sin foto de catálogo, acaba ganando la del banco.
  Future<({String? imageUrl, double? price})> resolveAddByNamePhoto({
    required String homeId,
    required String name,
    String? supermarketKey,
    String? previous,
  }) async {
    // La despensa resuelve con el `background` por defecto (true) de
    // [resolveWithPrice]: se deja como el comportamiento de fondo de siempre
    // para no alterar lo que ya funcionaba (PR #260). El catálogo de Mercadona
    // resuelve sin tocar el límite de OFF, así que la foto+precio igualmente
    // llegan; solo si cae a OFF respeta la cuota de fondo.
    final resolved = await resolveWithPrice(
      homeId: homeId,
      name: name,
      supermarketKey: supermarketKey,
    );
    // Si el catálogo/OFF no da foto, caemos al banco de fotos recipe-photo
    // (como antes del PR #259) antes de conservar la previa.
    final fallback = resolved.url == null
        ? await _photos.resolvePhotoUrl(
            homeId: homeId,
            name: name,
            mode: 'ingredient',
          )
        : null;
    return (
      imageUrl: pickImageUrl(
        catalog: resolved.url,
        fallback: fallback,
        previous: previous,
      ),
      price: resolved.price,
    );
  }

  static final Map<String, bool> _checked = {};

  /// Si la foto guardada [url] es de verdad de [name]: las de la galería
  /// siempre; las de OFF se comprueban leyendo el producto por su código de
  /// barras (no gasta búsquedas). Null si no se pudo comprobar (sin red).
  Future<bool?> photoMatches(String name, String url) async {
    // Los dibujos ya no se usan: se cambian por la foto del súper.
    if (DrawnIcons.isDrawn(url)) return false;
    // Lo genérico lleva la foto de frescos del súper: una de OFF sobra.
    if (ProductIcons.isGeneric(name) && isSharablePhoto(url)) return false;
    final code = offBarcodeFromUrl(url);
    if (code == null) return !isSharablePhoto(url) && !isStockPhoto(url);
    final memo = '$name|$code';
    final known = _checked[memo];
    if (known != null) return known;
    final product = await _search.productByCode(code);
    if (product == null) return null;
    return _checked[memo] = isProductFor(name, product);
  }

  /// Busca la foto de [name]. Si Open Food Facts pide esperar, espera y
  /// reintenta (pensado para ir en segundo plano). Nunca lanza. Es una búsqueda
  /// de FONDO (lo usan `fillMissingPhotos` de la lista y el recheck de la
  /// despensa): delega en [resolveWithPrice] con su `background` por defecto
  /// (true) para reservar la cuota de 4/min y no agotar los 8/min del buscador
  /// manual de la persona.
  Future<String?> photoFor({
    required String homeId,
    required String name,
    String? supermarketKey,
  }) async => (await resolveWithPrice(
    homeId: homeId,
    name: name,
    supermarketKey: supermarketKey,
  )).url;

  /// Igual que [photoFor] pero devuelve también el precio real del catálogo
  /// del producto más probable (el mismo que enseña el buscador manual como
  /// "… € aprox."). El precio solo sale de un producto de catálogo
  /// (store != null); para lo genérico y para Open Food Facts es null. Así el
  /// alta por nombre puede poner la foto oficial Y recordar el precio real.
  ///
  /// [background] reparte el límite de Open Food Facts: `true` (por defecto) es
  /// una búsqueda de FONDO, limitada a 4/min, que reserva su cuota para no
  /// agotar los 8/min que necesita el buscador manual de la persona. Lo usan
  /// las rutas que rellenan fotos sin que nadie lo pida ahora mismo
  /// (`fillMissingPhotos` de la lista, recheck de la despensa). Las ACCIONES
  /// DIRECTAS de la persona (añadir por nombre, "Te toca") pasan `false` para
  /// no caer en ese límite de fondo y que la foto+precio lleguen antes del
  /// timeout de 4 s. El límite general de OFF (8/min) se mantiene en ambos
  /// casos; el flag solo cambia el reparto cuando la búsqueda llega a OFF (los
  /// hits de catálogo, como leche/cerveza en Mercadona, no lo tocan).
  Future<({String? url, double? price})> resolveWithPrice({
    required String homeId,
    required String name,
    String? supermarketKey,
    bool background = true,
  }) async {
    final key = FoodPhotoService.cacheKey(name);
    if (key.isEmpty) return (url: null, price: null);
    // Foto guardada que no es del súper (la puso alguien con el móvil): solo
    // vale si ningún catálogo tiene foto de ese producto.
    String? communityFallback;
    try {
      final cached = await _client
          .from('food_photo_cache')
          .select('url,manual')
          .eq('home_id', homeId)
          .eq('name_normalized', key)
          .maybeSingle();
      final url = cached?['url']?.toString() ?? '';
      // La elegida a mano manda siempre, hasta que la persona la cambie.
      if (cached?['manual'] == true &&
          url.isNotEmpty &&
          !DrawnIcons.isDrawn(url)) {
        return (url: url, price: null);
      }
      if (url.isNotEmpty && isCommunityPhoto(url) && !isBrokenPhoto(url)) {
        communityFallback = url;
      } else if (url.isNotEmpty &&
          !isStockPhoto(url) &&
          !isBrokenPhoto(url) &&
          await photoMatches(name, url) != false) {
        // La del súper de la lista manda sobre la guardada de otro súper.
        final own = await _storeCatalogPick(name, supermarketKey);
        if (own != null && own.url != url) {
          await FoodPhotoService(
            _client,
          ).rememberPhoto(homeId: homeId, name: name, url: own.url);
          return (url: own.url, price: own.price);
        }
        return (url: url, price: own?.price);
      }
    } catch (_) {}
    // Lo genérico (cebolla, leche...) lleva la foto de la sección de frescos
    // del súper; si no la hay, se busca en el catálogo como lo demás.
    final generic = ProductIcons.isGeneric(name);
    if (generic) {
      // Frescos del súper de la lista, luego los del hogar; si ninguno tiene
      // catálogo (Carrefour, Alcampo…), los del súper de referencia del país.
      String? url;
      for (final store in [
        ...homeCatalogs(supermarketKey, HomeSupermarkets.lastKeys),
        ?catalogForCountry[HomeCountry.current.value.code],
      ]) {
        url = await _search.freshPhoto(name, store);
        if (url != null && !isBrokenPhoto(url)) break;
      }
      if (url != null && !isBrokenPhoto(url)) {
        await FoodPhotoService(
          _client,
        ).rememberPhoto(homeId: homeId, name: name, url: url);
        // Lo genérico no lleva precio de producto concreto.
        return (url: url, price: null);
      }
    }

    // 1. Catálogos de los súper (el de la lista, los del hogar, el resto del
    //    país): sus fotos siempre van antes que las que sube la gente.
    final catalog = [
      for (final p in await _search.catalogsOnly(
        name,
        supermarketKey: supermarketKey,
      ))
        if (!isBrokenPhoto(p.imageUrl)) p,
    ];
    final fromCatalog = _pickFrom(name, catalog, supermarketKey);
    if (fromCatalog.url != null) {
      await _rememberAndShare(homeId, name, key, fromCatalog.url!);
      return fromCatalog;
    }

    // 2. Foto compartida (de Open Food Facts o hecha por alguien y revisada
    //    por la IA): solo si ningún súper la tiene.
    try {
      final shared = await _client
          .from('product_photo_shared')
          .select('url')
          .eq('name_normalized', sharedPhotoKey(key))
          .maybeSingle();
      final url = shared?['url']?.toString();
      if (url != null &&
          url.isNotEmpty &&
          !isBrokenPhoto(url) &&
          await photoMatches(name, url) == true) {
        await FoodPhotoService(
          _client,
        ).rememberPhoto(homeId: homeId, name: name, url: url);
        return (url: url, price: fromCatalog.price);
      }
    } catch (_) {}
    if (communityFallback != null) {
      return (url: communityFallback, price: fromCatalog.price);
    }

    // 3. Open Food Facts. El reparto de su límite depende de [background]:
    //    las rutas de FONDO (fillMissingPhotos, recheck de la despensa) usan
    //    su cuota de 4/min; las ACCIONES DIRECTAS de la persona (añadir por
    //    nombre, "Te toca") pasan false para que la foto llegue antes del
    //    timeout de 4 s. El límite general de OFF (8/min) se mantiene.
    ProductSearchResult result;
    var tries = 0;
    do {
      result = await _search.search(
        name,
        supermarketKey: supermarketKey,
        background: background,
      );
      if (!result.throttled) break;
      await Future<void>.delayed(_throttleWait);
    } while (++tries < 10);
    final usable = [
      for (final p in result.products)
        if (!isBrokenPhoto(p.imageUrl)) p,
    ];
    final picked = _pickFrom(name, usable, supermarketKey);
    var found = picked.url;
    // Un envase de OFF no sirve para lo genérico (pondría una foto equivocada);
    // la del catálogo del súper sí (isSharablePhoto solo marca las de OFF).
    if (generic && found != null && isSharablePhoto(found)) found = null;
    if (found != null) await _rememberAndShare(homeId, name, key, found);
    return (url: found, price: picked.price ?? fromCatalog.price);
  }

  /// Foto y precio de [products]: primero el súper de la lista y los del
  /// hogar, en su orden ("Cerveza" de otra cadena casaba mejor por nombre que
  /// "Cerveza Amstel" de Mercadona y salía la foto de otra tienda); si
  /// ninguno, cualquiera. El precio, del primer súper del hogar que lo tiene
  /// con un precio que tiene sentido (reciente y no disparatado).
  ({String? url, double? price}) _pickFrom(
    String name,
    List<SupermarketProduct> products,
    String? supermarketKey,
  ) {
    final home = homeCatalogs(supermarketKey, HomeSupermarkets.lastKeys);
    final byHomeStore = [
      for (final s in home)
        [
          for (final p in products)
            if (p.store == s) p,
        ],
    ];
    String? found;
    for (final list in byHomeStore) {
      found = confidentProductPhoto(name, list);
      if (found != null) break;
    }
    found ??= confidentProductPhoto(name, products);
    SupermarketProduct? best;
    for (final list in byHomeStore) {
      final m = bestCatalogMatch(name, [
        for (final p in list)
          if (plausibleCatalogPrice(p)) p,
      ]);
      if (m != null) {
        best = m;
        break;
      }
    }
    best ??= bestCatalogMatch(name, [
      for (final p in products)
        if (p.store != null && plausibleCatalogPrice(p)) p,
    ]);
    return (url: found, price: best?.price);
  }

  /// Foto (y precio) del catálogo del súper de la lista, si lo tiene seguro.
  Future<({String url, double? price})?> _storeCatalogPick(
    String name,
    String? supermarketKey,
  ) async {
    final store = catalogKeyFor(supermarketKey);
    if (store == null) return null;
    final list = [
      for (final p in await _search.catalogOf(name, store))
        if (!isBrokenPhoto(p.imageUrl)) p,
    ];
    final url = confidentProductPhoto(name, list);
    if (url == null) return null;
    final best = bestCatalogMatch(name, [
      for (final p in list)
        if (plausibleCatalogPrice(p)) p,
    ]);
    return (url: url, price: best?.price);
  }

  /// Foto del súper [supermarketKey] para [name] cuando la que tiene el
  /// producto es de otro sitio: null si la persona la eligió a mano o si ese
  /// súper no lo tiene seguro. Solo catálogo, sin gastar Open Food Facts.
  Future<({String url, double? price})?> storePhotoFor({
    required String homeId,
    required String name,
    required String? supermarketKey,
  }) async {
    final key = FoodPhotoService.cacheKey(name);
    if (key.isEmpty) return null;
    try {
      final cached = await _client
          .from('food_photo_cache')
          .select('manual')
          .eq('home_id', homeId)
          .eq('name_normalized', key)
          .maybeSingle();
      if (cached?['manual'] == true) return null;
    } catch (_) {}
    return _storeCatalogPick(name, supermarketKey);
  }

  Future<void> _rememberAndShare(
    String homeId,
    String name,
    String key,
    String url,
  ) async {
    await FoodPhotoService(
      _client,
    ).rememberPhoto(homeId: homeId, name: name, url: url);
    if (isSharablePhoto(url)) {
      try {
        await _client.from('product_photo_shared').upsert({
          'name_normalized': sharedPhotoKey(key),
          'url': url,
        }, ignoreDuplicates: true);
      } catch (_) {}
    }
  }
}
