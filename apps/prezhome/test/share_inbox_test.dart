import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/share_inbox.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('lee el texto que manda la extensión de iOS', () {
    // Lo que genera ShareViewController.appUrl (todo menos -._~ codificado).
    final uri = Uri.parse(
      'com.prezhome.app://share?text=https%3A%2F%2Fwww.instagram.com'
      '%2Freel%2FABC%2F%3Figsh%3Dx%26a%3D1%2B2',
    );
    expect(
      sharedTextFromLink(uri),
      'https://www.instagram.com/reel/ABC/?igsh=x&a=1+2',
    );
  });

  test('ignora la vuelta del login y textos vacíos', () {
    expect(
      sharedTextFromLink(Uri.parse('com.prezhome.app://login-callback?code=1')),
      isNull,
    );
    expect(
      sharedTextFromLink(Uri.parse('com.prezhome.app://share?text=%20')),
      isNull,
    );
  });

  test('nombra la app de origen de lo guardado', () {
    expect(
      shareSourceLabel('Mira este vídeo https://vm.tiktok.com/ZNabc/'),
      'TikTok',
    );
    expect(shareSourceLabel('https://www.instagram.com/reel/X/'), 'Instagram');
    expect(shareSourceLabel('https://youtu.be/abc'), 'YouTube');
    expect(
      shareSourceLabel('https://www.recetasderechupete.com/x'),
      'recetasderechupete.com',
    );
    expect(shareSourceLabel('solo texto'), '');
  });

  test('guarda y quita recetas pendientes sin repetir', () async {
    SharedPreferences.setMockInitialValues({});
    await addPendingShare('https://vm.tiktok.com/A/');
    await addPendingShare('https://vm.tiktok.com/A/');
    await addPendingShare('https://youtu.be/B');
    expect(await pendingShares(), [
      'https://vm.tiktok.com/A/',
      'https://youtu.be/B',
    ]);
    await removePendingShare('https://vm.tiktok.com/A/');
    expect(await pendingShares(), ['https://youtu.be/B']);
  });
}
