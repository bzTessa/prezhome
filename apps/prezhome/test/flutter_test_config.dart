import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Carga la letra de la app antes de los tests, como hace main.dart. Si se
/// carga a mitad de un test, desde Flutter 3.50 queda un callback pendiente
/// al cerrarlo y el test falla con "An animation is still running".
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final w in FontWeight.values.sublist(3, 8)) {
    GoogleFonts.plusJakartaSans(fontWeight: w);
  }
  for (final w in const [FontWeight.w500, FontWeight.w600, FontWeight.w700]) {
    GoogleFonts.fraunces(fontWeight: w);
  }
  // Las familias de pubspec.yaml no se cargan solas en los tests.
  for (final (family, files) in const [
    (
      'Figtree',
      ['Figtree-Regular', 'Figtree-Medium', 'Figtree-SemiBold', 'Figtree-Bold'],
    ),
    (
      'Bricolage',
      [
        'BricolageGrotesque-Medium',
        'BricolageGrotesque-Bold',
        'BricolageGrotesque-ExtraBold',
      ],
    ),
  ]) {
    final loader = FontLoader(family);
    for (final f in files) {
      loader.addFont(rootBundle.load('google_fonts/$f.ttf'));
    }
    await loader.load();
  }
  await GoogleFonts.pendingFonts().then((_) {}, onError: (_) {});
  await testMain();
}
