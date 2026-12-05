import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/privacy_screen.dart';

void main() {
  test('la copia de la app es igual que docs/privacidad.md', () {
    final app = File('assets/legal/privacidad.md').readAsStringSync();
    final docs = File('../../docs/privacidad.md').readAsStringSync();
    expect(app, docs);
  });

  test('privacyBlocks separa títulos, listas y párrafos', () {
    final blocks = privacyBlocks(
      '# Título\n\nUn párrafo\nen dos líneas.\n\n## Sección\n\n'
      '- **Uno:** primero\n  sigue\n- Dos\n',
    );
    expect(blocks.map((b) => b.kind), ['h1', 'p', 'h2', 'li', 'li']);
    expect(blocks[1].text, 'Un párrafo en dos líneas.');
    expect(blocks[3].text, '**Uno:** primero sigue');
  });
}
