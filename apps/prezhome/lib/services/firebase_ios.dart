import 'package:firebase_core/firebase_core.dart';

/// Datos de la app de iPhone en el proyecto de Firebase prezhome-da083
/// (Configuración del proyecto > Tus apps > iOS, o
/// `firebase apps:sdkconfig IOS`). No son secretos: van dentro de la app,
/// como el google-services.json de Android. Mientras [appId] esté vacío,
/// el iPhone no se apunta a los avisos push y la app sigue igual.
class FirebaseIos {
  FirebaseIos._();

  static const apiKey = '';
  static const appId = '';
  static const messagingSenderId = '253425842520';
  static const projectId = 'prezhome-da083';
  static const storageBucket = 'prezhome-da083.firebasestorage.app';
  static const bundleId = 'com.prezhome.app';

  static bool get configured => apiKey.isNotEmpty && appId.isNotEmpty;

  static const options = FirebaseOptions(
    apiKey: apiKey,
    appId: appId,
    messagingSenderId: messagingSenderId,
    projectId: projectId,
    storageBucket: storageBucket,
    iosBundleId: bundleId,
  );
}
