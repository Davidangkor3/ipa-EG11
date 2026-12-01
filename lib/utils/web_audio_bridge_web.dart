import 'dart:async';
import 'dart:js_interop';

@JS('eg11Audio.speak')
external void _jsSpeak(
  JSString text,
  JSString gender,
  JSFunction? onDone,
);

@JS('eg11Audio.stop')
external void _jsStop();

@JS('eg11Audio.playEffect')
external void _jsPlayEffect(JSString effect);

Future<bool> webSpeakAloud(
  String text, {
  String? gender,
  bool awaitCompletion = false,
}) async {
  try {
    if (!awaitCompletion) {
      _jsSpeak(text.toJS, (gender ?? '').toJS, null);
      return true;
    }
    final completer = Completer<bool>();
    final callback = ((JSBoolean finished) {
      if (!completer.isCompleted) {
        completer.complete(finished.toDart);
      }
    }).toJS;
    _jsSpeak(text.toJS, (gender ?? '').toJS, callback);
    return await completer.future.timeout(
      const Duration(seconds: 90),
      onTimeout: () => true,
    );
  } catch (_) {
    return false;
  }
}

void webStopSpeaking() {
  try {
    _jsStop();
  } catch (_) {}
}

@JS('window.open')
external JSAny? _jsWindowOpen(JSString url, JSString target);

void webPlaySoundEffect(String effect) {
  try {
    _jsPlayEffect(effect.toJS);
  } catch (_) {}
}

bool webOpenExternalUrl(String url) {
  try {
    _jsWindowOpen(url.toJS, '_blank'.toJS);
    return true;
  } catch (_) {
    return false;
  }
}
