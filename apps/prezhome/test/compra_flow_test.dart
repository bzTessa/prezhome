// Recorre la compra como una persona (añadir, marcar, carro, Guardar en
// casa) sin red y saca capturas de la lista y de la cuadrícula. Las capturas
// solo se escriben con --update-goldens (no se comparan en CI).

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/painting.dart' as painting;
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/local_store.dart';
import 'package:prezhome/services/offline_provider.dart';
import 'package:prezhome/services/offline_repository.dart';
import 'package:prezhome/shopping_list_screen.dart';
import 'package:prezhome/theme/app_theme.dart';
import 'package:prezhome/utils/shopping_quick_add.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _Offline implements RemoteSender {
  @override
  Future<void> sendInsert(String t, Map<String, dynamic> p) async => throw 'x';
  @override
  Future<void> sendUpdate(String t, Map<String, dynamic> p, String id) async =>
      throw 'x';
  @override
  Future<void> sendDelete(String t, String id) async => throw 'x';
  @override
  Future<List<Map<String, dynamic>>> fetch(String t) async => throw 'x';
}

/// Sirve las fotos de test/fixtures/compra por su nombre ("x/leche.webp").
class _Photos implements HttpClient {
  @override
  bool autoUncompress = true;
  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _Req(url);
  @override
  dynamic noSuchMethod(Invocation i) => null;
}

class _Req implements HttpClientRequest {
  _Req(this.url);
  final Uri url;
  @override
  Future<HttpClientResponse> close() async {
    final f = File('test/fixtures/compra/${url.pathSegments.last}');
    return _Res(f.existsSync() ? f.readAsBytesSync() : <int>[]);
  }

  @override
  dynamic noSuchMethod(Invocation i) => null;
}

class _Res extends Stream<List<int>> implements HttpClientResponse {
  _Res(this.bytes);
  final List<int> bytes;
  @override
  int get statusCode => bytes.isEmpty ? 404 : 200;
  @override
  int get contentLength => bytes.length;
  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;
  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream.value(bytes).listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );
  @override
  dynamic noSuchMethod(Invocation i) => null;
}

const _home = 'home-1';

Map<String, dynamic> _row(int i, String name, String photo, num q, String? u) =>
    {
      'id': '00000000-0000-0000-0000-00000000000$i',
      'home_id': _home,
      'name': name,
      'quantity': q,
      'unit': u,
      'checked': false,
      'source': 'manual',
      'image_url': 'https://fotos.test/$photo.webp',
      'created_at': DateTime(2026, 1, 1, 0, i).toIso8601String(),
      'updated_at': DateTime(2026, 1, 1, 0, i).toIso8601String(),
    };

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future.delayed(const Duration(milliseconds: 80)),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }
}

Future<InMemoryLocalStore> _open(
  WidgetTester tester, {
  bool grid = false,
}) async {
  SharedPreferences.setMockInitialValues({});
  await tester.runAsync(
    () => Supabase.initialize(
      url: 'http://127.0.0.1:9',
      publishableKey: 'k',
      authOptions: const FlutterAuthClientOptions(detectSessionInUri: false),
    ),
  );
  painting.debugNetworkImageHttpClientProvider = _Photos.new;
  addTearDown(() => painting.debugNetworkImageHttpClientProvider = null);
  final store = InMemoryLocalStore();
  await store.write(
    'cache:shopping_list_items:$_home',
    jsonEncode([
      _row(1, 'Tomate pera', 'tomate', 1, 'kg'),
      _row(2, 'Manzana golden', 'manzana', 1, 'kg'),
      _row(3, 'Leche entera', 'leche', 6, 'L'),
      _row(4, 'Pan de molde', 'pan', 1, null),
      _row(5, 'Pechuga de pollo', 'pollo', 500, 'g'),
      _row(6, 'Aceite de oliva virgen extra', 'aceite', 1, 'L'),
    ]),
  );
  await store.write(
    ShoppingViewPrefs.storageKey,
    ShoppingViewPrefs(grid: grid).encode(),
  );
  OfflineProvider.instance.configureForTest(
    store: store,
    sender: _Offline(),
    homeId: _home,
  );
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.625;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    Builder(
      builder: (context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(context),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: const Scaffold(
          body: SafeArea(child: ShoppingListScreen(embedded: true)),
        ),
      ),
    ),
  );
  await _settle(tester);
  return store;
}

void main() {
  testWidgets('lista: añadir, marcar, carro y Guardar en casa', (tester) async {
    try {
      final store = await _open(tester);

      // Añadir: la fila aparece al momento.
      await tester.enterText(find.byType(TextField).first, 'Yogur natural');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Yogur natural'), findsOneWidget);
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump(const Duration(milliseconds: 300));

      // Marcar tres: se tachan en su sitio y aparece el carro.
      for (final n in ['Tomate pera', 'Leche entera', 'Pechuga de pollo']) {
        await tester.ensureVisible(find.text(n));
        await tester.pump(const Duration(milliseconds: 300));
        final y = tester.getTopLeft(find.text(n)).dy;
        await tester.tap(find.text(n));
        await tester.pump(const Duration(milliseconds: 400));
        expect(tester.getTopLeft(find.text(n)).dy, y, reason: n);
      }
      await _settle(tester);
      expect(find.text('3 en el carro'), findsOneWidget);
      await _shot('compra-lista');

      // Guardar en casa: lo marcado sale de la lista y entra en la despensa.
      await tester.tap(find.text('Guardar en casa'));
      await _settle(tester);
      expect(find.text('Tomate pera'), findsNothing);
      expect(find.text('Manzana golden'), findsOneWidget);
      final pantry = await store.read('cache:inventory_items:$_home') ?? '';
      expect(pantry, contains('Leche entera'));
      await tester.pump(const Duration(seconds: 8));
    } finally {
      painting.debugNetworkImageHttpClientProvider = null;
    }
  });

  testWidgets('cuadrícula: marcar apaga la ficha en su sitio', (tester) async {
    try {
      await _open(tester, grid: true);
      for (final n in ['Tomate pera', 'Leche entera', 'Pechuga de pollo']) {
        await tester.ensureVisible(find.text(n));
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text(n));
        await tester.pump(const Duration(milliseconds: 400));
      }
      await _settle(tester);
      await _shot('compra-cuadricula');
      await tester.pump(const Duration(seconds: 8));
    } finally {
      painting.debugNetworkImageHttpClientProvider = null;
    }
  });
}

/// Solo con --update-goldens: las capturas son para enseñar, no para CI.
Future<void> _shot(String name) async {
  if (!autoUpdateGoldenFiles) return;
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('shots/$name.png'),
  );
}
