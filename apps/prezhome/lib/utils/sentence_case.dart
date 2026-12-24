/// Primera letra en mayúscula y el resto como venga. Las etiquetas de la app
/// se escriben así: nunca enteras en mayúsculas ni empezando en minúscula.
extension SentenceCase on String {
  String get sentenceCase =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
