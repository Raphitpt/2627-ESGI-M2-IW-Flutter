// Hors web : l'IA intégrée à Chrome n'existe pas (on utilise Gemma 4).
Future<bool> chromeAiAvailable() async => false;

Stream<String> chromeAiGenerate(
  String prompt, {
  void Function(int percent)? onProgress,
}) => const Stream.empty();
