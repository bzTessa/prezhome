import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'l10n/l10n.dart';
import 'theme/app_theme.dart';

/// Política de privacidad (o condiciones de uso) dentro de la app:
/// assets/legal/privacidad.md y condiciones.md, copias de docs/. Entiende lo justo del markdown: títulos «#» y
/// «##», listas «- » y negritas «**...**».
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key}) : terms = false;

  /// Condiciones de uso (assets/legal/condiciones.md).
  const PrivacyScreen.terms({super.key}) : terms = true;

  final bool terms;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(terms ? context.l.stTerms : context.l.stPrivacy),
        backgroundColor: AppColors.cream,
        elevation: 0,
      ),
      body: FutureBuilder<String>(
        future: rootBundle.loadString(
          terms ? 'assets/legal/condiciones.md' : 'assets/legal/privacidad.md',
        ),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return SelectionArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [for (final b in privacyBlocks(snap.data!)) _block(b)],
            ),
          );
        },
      ),
    );
  }

  Widget _block(({String kind, String text}) b) {
    switch (b.kind) {
      case 'h1':
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            b.text,
            style: AppFonts.serif(fontSize: 28, color: AppColors.ink),
          ),
        );
      case 'h2':
        return Padding(
          padding: const EdgeInsets.only(top: 18, bottom: 6),
          child: Text(
            b.text,
            style: AppFonts.serif(fontSize: 21, color: AppColors.ink),
          ),
        );
      case 'li':
        return Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 10),
                child: Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.terracotta,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Expanded(child: _rich(b.text)),
            ],
          ),
        );
      default:
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _rich(b.text),
        );
    }
  }

  /// Texto con «**negritas**».
  Widget _rich(String text) {
    final parts = text.split('**');
    return Text.rich(
      TextSpan(
        children: [
          for (var i = 0; i < parts.length; i++)
            TextSpan(
              text: parts[i],
              style: i.isOdd
                  ? const TextStyle(fontWeight: FontWeight.w700)
                  : null,
            ),
        ],
      ),
      style: TextStyle(fontSize: 15, height: 1.45, color: AppColors.ink),
    );
  }
}

/// Bloques del markdown: título, subtítulo, punto de lista o párrafo. Las
/// líneas seguidas (y las sangradas de una lista) se unen en un bloque.
List<({String kind, String text})> privacyBlocks(String md) {
  final out = <({String kind, String text})>[];
  String? kind;
  final buf = StringBuffer();
  void flush() {
    final k = kind;
    if (k != null && buf.isNotEmpty) {
      out.add((kind: k, text: buf.toString().trim()));
    }
    kind = null;
    buf.clear();
  }

  for (final raw in md.split('\n')) {
    final line = raw.trimRight();
    if (line.trim().isEmpty) {
      flush();
    } else if (line.startsWith('## ')) {
      flush();
      out.add((kind: 'h2', text: line.substring(3).trim()));
    } else if (line.startsWith('# ')) {
      flush();
      out.add((kind: 'h1', text: line.substring(2).trim()));
    } else if (line.startsWith('- ')) {
      flush();
      kind = 'li';
      buf.write(line.substring(2));
    } else {
      kind ??= 'p';
      buf.write(' ${line.trim()}');
    }
  }
  flush();
  return out;
}
