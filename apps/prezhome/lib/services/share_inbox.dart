import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _channel = MethodChannel('prezhome/share');

/// Texto compartido a PrezHome desde otra app (menú Compartir). Android:
/// MainActivity.kt; iOS: la extensión ios/ShareExtension abre la app con
/// com.prezhome.app://share?text=... [onShared] recibe lo que se compartió:
/// al abrir la app con él y cada vez que llegue con la app ya abierta.
Future<void> listenSharedText(void Function(String text) onShared) async {
  if (kIsWeb) return;
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    // El stream trae también el enlace con el que se abrió la app.
    AppLinks().uriLinkStream.listen((uri) {
      final text = sharedTextFromLink(uri);
      if (text != null) onShared(text);
    });
    return;
  }
  if (defaultTargetPlatform != TargetPlatform.android) return;
  _channel.setMethodCallHandler((call) async {
    if (call.method == 'shared' && call.arguments is String) {
      onShared(call.arguments as String);
    }
  });
  try {
    final first = await _channel.invokeMethod<String>('initial');
    if (first != null && first.trim().isNotEmpty) onShared(first);
  } on PlatformException catch (_) {}
}

/// Texto de un enlace com.prezhome.app://share?text=..., o null si es otro
/// enlace (p. ej. la vuelta del login).
String? sharedTextFromLink(Uri uri) {
  if (uri.scheme != 'com.prezhome.app' || uri.host != 'share') return null;
  final text = uri.queryParameters['text']?.trim();
  return text == null || text.isEmpty ? null : text;
}

/// Primer enlace http(s) del texto compartido (TikTok manda "Mira este
/// vídeo… https://vm.tiktok.com/…"), o null.
String? firstUrl(String text) =>
    RegExp(r'https?://\S+').firstMatch(text)?.group(0);

const _pendingKey = 'share.pending';

/// Recetas guardadas con "Guardar en PrezHome" sin salir de TikTok/Instagram
/// (Android: SaveShareActivity.kt; iOS: ShareExtension con App Group). Se
/// recogen del lado nativo y se guardan aquí hasta que se importan o quitan.
Future<List<String>> pendingShares() async {
  final prefs = await SharedPreferences.getInstance();
  final list = prefs.getStringList(_pendingKey) ?? <String>[];
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS)) {
    try {
      final fresh = await _channel.invokeListMethod<String>('pending');
      if (fresh != null && fresh.isNotEmpty) {
        list.addAll(
          fresh.where((t) => t.trim().isNotEmpty && !list.contains(t)),
        );
        await prefs.setStringList(_pendingKey, list);
      }
    } on PlatformException catch (_) {
    } on MissingPluginException catch (_) {}
  }
  return list;
}

/// Apunta una receta para importarla luego (p. ej. compartida sin sesión).
Future<void> addPendingShare(String text) async {
  final prefs = await SharedPreferences.getInstance();
  final list = prefs.getStringList(_pendingKey) ?? <String>[];
  if (!list.contains(text)) list.add(text);
  await prefs.setStringList(_pendingKey, list);
}

Future<void> removePendingShare(String text) async {
  final prefs = await SharedPreferences.getInstance();
  final list = prefs.getStringList(_pendingKey) ?? <String>[];
  list.remove(text);
  await prefs.setStringList(_pendingKey, list);
}

/// De dónde viene lo compartido, para la lista: "TikTok", "Instagram"...
String shareSourceLabel(String text) {
  final host = Uri.tryParse(firstUrl(text) ?? '')?.host.toLowerCase() ?? '';
  if (host.contains('tiktok')) return 'TikTok';
  if (host.contains('instagram') || host.contains('instagr.am')) {
    return 'Instagram';
  }
  if (host.contains('youtu')) return 'YouTube';
  if (host.contains('pinterest') || host.contains('pin.it')) return 'Pinterest';
  if (host.isEmpty) return '';
  return host.startsWith('www.') ? host.substring(4) : host;
}
