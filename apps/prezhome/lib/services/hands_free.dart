import 'dart:async';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../l10n/l10n.dart';
import '../utils/cook_voice.dart';

/// Manos libres del modo cocina: lee en voz alta y escucha órdenes
/// ("siguiente", "repite", "temporizador"...). Mientras habla no escucha, para
/// no oírse a sí misma; al terminar vuelve a escuchar sola.
class HandsFree {
  HandsFree({required this.onCommand});

  /// La orden y lo que se ha oído, por si lleva algo más ("de 10 minutos").
  final void Function(CookCommand command, String heard) onCommand;

  final _tts = FlutterTts();
  final _stt = SpeechToText();
  bool _active = false;
  bool _speaking = false;
  String? _locale;

  /// Orden que puede seguir ("temporizador… de 10 minutos").
  Timer? _waiting;

  /// Idioma de la app: la voz habla y escucha en él.
  String get _lang => appL10n.localeName;
  String get _tag => switch (_lang) {
    'en' => 'en-US',
    'de' => 'de-DE',
    'fr' => 'fr-FR',
    'it' => 'it-IT',
    'pt' => 'pt-PT',
    'bs' => 'bs-BA',
    'ca' => 'ca-ES',
    _ => 'es-ES',
  };

  bool get active => _active;

  /// Pide permiso de micrófono y prepara la voz. false si no se puede.
  Future<bool> start() async {
    try {
      final ok = await _stt.initialize(
        onStatus: (s) {
          if (s == 'done' || s == 'notListening') _relisten();
        },
        onError: (_) => _relisten(),
      );
      if (!ok) return false;
      final ids = (await _stt.locales()).map((l) => l.localeId).toList();
      _locale = ids.firstWhere(
        (id) =>
            id.toLowerCase().replaceAll('-', '_') ==
            _tag.replaceAll('-', '_').toLowerCase(),
        orElse: () => ids.firstWhere(
          (id) => id.startsWith(_lang),
          orElse: () => _tag.replaceAll('-', '_'),
        ),
      );
      await _tts.setLanguage(_tag);
      await _tts.awaitSpeakCompletion(true);
      // iOS: hablar y escuchar comparten la sesión de audio.
      await _tts.setSharedInstance(true);
      await _tts
          .setIosAudioCategory(IosTextToSpeechAudioCategory.playAndRecord, [
            IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
            IosTextToSpeechAudioCategoryOptions.allowBluetooth,
            IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
            IosTextToSpeechAudioCategoryOptions.mixWithOthers,
          ], IosTextToSpeechAudioMode.voicePrompt);
    } catch (_) {
      return false;
    }
    _active = true;
    _listen();
    return true;
  }

  Future<void> stop() async {
    _active = false;
    _waiting?.cancel();
    try {
      await _stt.cancel();
      await _tts.stop();
    } catch (_) {}
  }

  /// Lee [text] y después vuelve a escuchar.
  Future<void> say(String text) async {
    if (!_active) return;
    _speaking = true;
    try {
      await _stt.cancel();
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
    _speaking = false;
    _listen();
  }

  void _relisten() {
    // Pequeña pausa: el reconocedor tarda en soltar el micrófono.
    Future<void>.delayed(const Duration(milliseconds: 400), _listen);
  }

  void _listen() {
    if (!_active || _speaking || _stt.isListening) return;
    _stt
        .listen(
          onResult: (r) {
            final command = parseCookCommand(r.recognizedWords, _lang);
            if (command == null) return;
            _waiting?.cancel();
            void run() {
              if (!_active) return;
              _stt.cancel();
              onCommand(command, r.recognizedWords);
            }

            // Estas órdenes suelen llevar algo detrás: se espera a oírlo.
            final open =
                command == CookCommand.startTimer ||
                command == CookCommand.howMuch;
            open && !r.finalResult
                ? _waiting = Timer(const Duration(milliseconds: 1100), run)
                : run();
          },
          listenOptions: SpeechListenOptions(
            localeId: _locale,
            listenFor: const Duration(minutes: 1),
            pauseFor: const Duration(seconds: 6),
            partialResults: true,
            cancelOnError: false,
            listenMode: ListenMode.dictation,
          ),
        )
        .catchError((_) => _relisten());
  }
}
