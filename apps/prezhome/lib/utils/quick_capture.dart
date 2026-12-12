/// Dónde va lo que se apunta rápido desde el "+" global.
enum CaptureTarget {
  shopping,
  pantry,
  task,

  /// A la bandeja: se apunta ya y se decide luego qué es.
  note,
}

/// Acceso directo destacado dentro de la hoja "+".
enum QuickCaptureShortcut { meal, ticket, barcode, recipe }

/// Destino por defecto del "+" según la pestaña ([tabName]) y sub-pestaña
/// activa ([subTab]).
CaptureTarget defaultCaptureTargetFor({
  required String tabName,
  int subTab = 0,
}) => switch (tabName) {
  'tareas' => CaptureTarget.task,
  'compra' when subTab == 1 => CaptureTarget.pantry,
  'compra' => CaptureTarget.shopping,
  'comidas' => CaptureTarget.shopping,
  _ => CaptureTarget.shopping,
};

/// Atajo contextual que conviene poner primero según la pestaña activa.
QuickCaptureShortcut? preferredShortcutFor({
  required String tabName,
  int subTab = 0,
}) => switch (tabName) {
  'comidas' when subTab == 2 => QuickCaptureShortcut.meal,
  'comidas' => QuickCaptureShortcut.recipe,
  'compra' when subTab == 1 => QuickCaptureShortcut.barcode,
  'compra' => QuickCaptureShortcut.ticket,
  _ => null,
};

/// Parte lo escrito en cosas sueltas: "leche, pan y huevos" son tres.
/// Las tareas no se parten: "Llamar al fontanero y al seguro" es una sola.
List<String> splitCapture(String text, CaptureTarget target) {
  final t = text.trim();
  if (t.isEmpty) return const [];
  if (target == CaptureTarget.task || target == CaptureTarget.note) return [t];
  return [
    for (final part in t.split(RegExp(r',|;|\n|\s+y\s+')))
      if (part.trim().isNotEmpty) _capitalize(part.trim()),
  ];
}

String _capitalize(String s) => s[0].toUpperCase() + s.substring(1);
