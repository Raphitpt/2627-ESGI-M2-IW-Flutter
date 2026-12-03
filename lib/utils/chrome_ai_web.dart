import 'dart:js_interop';
import 'dart:js_interop_unsafe';

/// Vrai si Chrome expose son modèle intégré (Prompt API / Gemini Nano).
Future<bool> chromeAiAvailable() async {
  if (!globalContext.has('LanguageModel')) return false;
  final lm = globalContext['LanguageModel'] as JSObject;
  final status =
      await (lm.callMethod('availability'.toJS) as JSPromise<JSString>).toDart;
  return status.toDart != 'unavailable';
}

/// Génère du texte avec le modèle intégré de Chrome, token par token.
Stream<String> chromeAiGenerate(
  String prompt, {
  void Function(int percent)? onProgress,
}) async* {
  final lm = globalContext['LanguageModel'] as JSObject;

  final options = JSObject();
  options['monitor'] = ((JSObject monitor) {
    monitor.callMethod(
      'addEventListener'.toJS,
      'downloadprogress'.toJS,
      ((JSObject e) {
        final loaded = (e['loaded'] as JSNumber).toDartDouble;
        onProgress?.call((loaded * 100).round());
      }).toJS,
    );
  }).toJS;

  final session = await (lm.callMethod(
    'create'.toJS,
    options,
  ) as JSPromise<JSObject>).toDart;
  try {
    final stream =
        session.callMethod('promptStreaming'.toJS, prompt.toJS) as JSObject;
    final reader = stream.callMethod('getReader'.toJS) as JSObject;
    while (true) {
      final result =
          await (reader.callMethod('read'.toJS) as JSPromise<JSObject>).toDart;
      if ((result['done'] as JSBoolean).toDart) break;
      yield (result['value'] as JSString).toDart;
    }
  } finally {
    session.callMethod('destroy'.toJS);
  }
}
