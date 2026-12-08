// Read aloud: the device speech engine speaks lessons and
// questions for children who cannot read well yet. The
// approach mirrors the French Writing Tutor, where it is
// proven: rank the voices the device offers and pick the
// clearest English one, set the rate after the voice on
// every call, and keep two speeds, Slow and Normal.
//
// Everything runs on the device engine, so speech works
// fully offline wherever voice data is installed. On the
// web it uses the browser speech synthesis. When no English
// voice exists at all, the listen button swaps itself for a
// quiet notice instead of failing.
//
// Narration never autoplays: it only ever starts from a
// tap on the listen button.
// All user facing text avoids dashes, per the family rule.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'answer_check.dart';
import 'models.dart';
import 'theme/game_theme.dart';

/// The two listening speeds, with the storage keys and the
/// labels the settings screens show.
enum SpeechSpeed { slow, normal }

extension SpeechSpeedInfo on SpeechSpeed {
  String get key => this == SpeechSpeed.slow ? 'slow' : 'normal';

  String get label => this == SpeechSpeed.slow ? 'Slow' : 'Normal';

  static SpeechSpeed? fromKey(String? raw) {
    for (final speed in SpeechSpeed.values) {
      if (speed.key == raw) return speed;
    }
    return null;
  }
}

/// The speed a profile starts with before anyone chooses:
/// Slow for grades 1 to 3, whose readers are the youngest,
/// and Normal from grade 4 up.
SpeechSpeed defaultSpeechSpeedFor(GradeLevel grade) =>
    grade.number < 4 ? SpeechSpeed.slow : SpeechSpeed.normal;

/// Pick the clearest English voice from the list the device
/// or browser offers. Natural and enhanced voices come
/// first, then Google and Microsoft voices, then any other
/// English voice. Canadian English wins a small bonus, then
/// US English. Returns null when no English voice exists.
/// Each voice is a map with name and locale keys, as
/// returned by flutter_tts getVoices.
Map<String, String>? selectEnglishVoice(List<dynamic> voices) {
  Map<String, String>? best;
  var bestScore = -1;
  for (final voice in voices) {
    if (voice is! Map) continue;
    final name = voice['name']?.toString() ?? '';
    final locale = voice['locale']?.toString() ?? '';
    if (!locale.toLowerCase().startsWith('en')) continue;
    final lowerName = name.toLowerCase();
    var score = 0;
    if (lowerName.contains('natural')) score += 100;
    if (lowerName.contains('enhanced')) score += 80;
    if (lowerName.contains('neural')) score += 80;
    if (lowerName.contains('google')) score += 30;
    if (lowerName.contains('microsoft')) score += 30;
    if (lowerName.contains('online')) score += 10;
    final lowerLocale = locale.toLowerCase().replaceAll('_', '-');
    if (lowerLocale == 'en-ca') score += 10;
    if (lowerLocale == 'en-us') score += 5;
    if (score > bestScore) {
      bestScore = score;
      best = {'name': name, 'locale': locale};
    }
  }
  return best;
}

/// Speech rate per platform, because flutter_tts uses a
/// different scale on each one. On Android the plugin
/// multiplies the Dart rate by 2.0 before handing it to the
/// system, so Dart 0.5 is normal speed there. On the web
/// the rate goes straight to the browser, where 1.0 is
/// normal. The same values as the French Writing Tutor.
double speechRateFor(SpeechSpeed speed, {required bool isWeb}) {
  switch (speed) {
    case SpeechSpeed.slow:
      return isWeb ? 0.65 : 0.35;
    case SpeechSpeed.normal:
      return isWeb ? 1.0 : 0.5;
  }
}

/// Make written maths friendly to a speech engine: the
/// Unicode minus becomes the word minus, and the times and
/// divide signs become words, because engines read the bare
/// symbols unreliably or skip them. Bullets and stray
/// spacing are tidied.
String speechFriendlyText(String text) {
  var out = text;
  out = out.replaceAll('\u2212', ' minus ');
  out = out.replaceAll('-', ' minus ');
  out = out.replaceAll('\u00D7', ' times ');
  out = out.replaceAll('\u00F7', ' divided by ');
  out = out.replaceAll('\u2022', ' ');
  out = out.replaceAll(RegExp(r'\s+'), ' ').trim();
  return out;
}

/// The text a question screen narrates: the question, and
/// its answer choices when the question has choices. Never
/// the answer, the hint, or the worked steps, because those
/// would give the question away before the child answers.
String speechTextForExercise(MathExercise exercise) {
  if (answerModeFor(exercise) == AnswerMode.multipleChoice &&
      exercise.options.isNotEmpty) {
    return '${exercise.question} Your choices are: '
        '${exercise.options.join(', ')}.';
  }
  return exercise.question;
}

/// The platform speech engine behind an interface, so the
/// service can be tested with a fake and the real engine
/// stays a thin wrapper over flutter_tts.
abstract class SpeechEngine {
  Future<List<dynamic>> voices();
  Future<bool> isLanguageAvailable(String language);
  Future<void> setLanguage(String language);
  Future<void> setPitch(double pitch);
  Future<void> setVoice(Map<String, String> voice);
  Future<void> setSpeechRate(double rate);
  Future<void> speak(String text);
  Future<void> stop();

  /// Called whenever speech ends on its own, is cancelled,
  /// or fails, so the service can clear its speaking state.
  set onFinished(void Function()? handler);
}

/// The real engine: flutter_tts on the device or browser.
class FlutterTtsEngine implements SpeechEngine {
  final FlutterTts _tts = FlutterTts();
  void Function()? _onFinished;

  FlutterTtsEngine() {
    _tts.setCompletionHandler(() => _onFinished?.call());
    _tts.setCancelHandler(() => _onFinished?.call());
    _tts.setErrorHandler((_) => _onFinished?.call());
  }

  @override
  set onFinished(void Function()? handler) => _onFinished = handler;

  @override
  Future<List<dynamic>> voices() async {
    final result = await _tts.getVoices;
    return result is List ? result : const [];
  }

  @override
  Future<bool> isLanguageAvailable(String language) async {
    final result = await _tts.isLanguageAvailable(language);
    return result == true || result == 1;
  }

  @override
  Future<void> setLanguage(String language) async {
    await _tts.setLanguage(language);
  }

  @override
  Future<void> setPitch(double pitch) async {
    await _tts.setPitch(pitch);
  }

  @override
  Future<void> setVoice(Map<String, String> voice) async {
    await _tts.setVoice(voice);
  }

  @override
  Future<void> setSpeechRate(double rate) async {
    await _tts.setSpeechRate(rate);
  }

  @override
  Future<void> speak(String text) async {
    await _tts.speak(text);
  }

  @override
  Future<void> stop() async {
    await _tts.stop();
  }
}

/// The shared speech service: owns the one narration at a
/// time, so starting a new narration stops the current one,
/// and every listen button can show whether its own text is
/// the one being spoken.
class SpeechService extends ChangeNotifier {
  final SpeechEngine _engine;
  bool _isSpeaking = false;
  String? _currentText;
  int _session = 0;
  Future<bool>? _availableFuture;

  SpeechService({SpeechEngine? engine})
    : _engine = engine ?? FlutterTtsEngine() {
    _engine.onFinished = _handleFinished;
  }

  bool get isSpeaking => _isSpeaking;

  /// The text of the narration in progress, exactly as the
  /// caller passed it, so a listen button can tell whether
  /// its own text is the one being read.
  String? get currentText => _currentText;

  void _handleFinished() {
    if (!_isSpeaking) return;
    _isSpeaking = false;
    _currentText = null;
    notifyListeners();
  }

  /// Whether an English voice is available on this device
  /// or browser. The answer is cached: voices do not come
  /// and go while the app runs. On the web the browser loads
  /// its voices a moment after the page opens, so the check
  /// polls briefly before concluding English is missing.
  /// This future never completes with an error.
  Future<bool> get available => _availableFuture ??= _checkAvailable();

  Future<bool> _checkAvailable() async {
    final attempts = kIsWeb ? 8 : 1;
    for (var attempt = 0; attempt < attempts; attempt++) {
      if (await _hasEnglishVoice()) return true;
      if (attempt + 1 < attempts) {
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }
    }
    for (final language in const ['en-US', 'en-CA']) {
      try {
        if (await _engine.isLanguageAvailable(language)) return true;
      } catch (_) {
        // Keep checking; availability is best effort.
      }
    }
    return false;
  }

  Future<bool> _hasEnglishVoice() async {
    try {
      final voices = await _engine.voices();
      return selectEnglishVoice(voices) != null;
    } catch (_) {
      return false;
    }
  }

  /// Speak one text. Any narration already in progress is
  /// stopped first. Returns true when speech started.
  Future<bool> speak(String text, {required SpeechSpeed speed}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    final token = ++_session;
    try {
      await _engine.stop();
      // Set the language and pitch first, then pick the
      // voice, and set the rate AFTER the voice on every
      // call, so a voice change can never silently reset
      // the speed back to normal.
      await _engine.setLanguage('en-US');
      await _engine.setPitch(1.0);
      try {
        final voices = await _engine.voices();
        final voice = selectEnglishVoice(voices);
        if (voice != null) await _engine.setVoice(voice);
      } catch (_) {
        // Speaking still works with the default voice.
      }
      await _engine.setSpeechRate(speechRateFor(speed, isWeb: kIsWeb));
      if (token != _session) return false;
      _currentText = trimmed;
      _isSpeaking = true;
      notifyListeners();
      await _engine.speak(speechFriendlyText(trimmed));
      return true;
    } catch (_) {
      if (token == _session) {
        _isSpeaking = false;
        _currentText = null;
        notifyListeners();
      }
      return false;
    }
  }

  /// Stop the narration in progress, if any.
  Future<void> stop() async {
    _session++;
    if (_isSpeaking) {
      _isSpeaking = false;
      _currentText = null;
      notifyListeners();
    }
    try {
      await _engine.stop();
    } catch (_) {
      // Ignore, speech is best effort.
    }
  }
}

/// The app wide speech service. Created lazily on first
/// use, so importing this file never touches the platform
/// speech engine.
final SpeechService speechService = SpeechService();

const String listenLabel = 'Listen';
const String stopListeningLabel = 'Stop listening';
const String speechUnavailableText =
    'Listening is not available on this device.';

/// Every user facing string here, for the no dash test.
List<String> allSpeechStrings() {
  return [listenLabel, stopListeningLabel, speechUnavailableText];
}

/// The listen button: one big round button in the same
/// corner (top right of the body) on every screen that has
/// one. A tap speaks its text; a tap while its own text is
/// being read stops the reading. Leaving the screen, or the
/// text changing to a new question, stops the reading too.
/// When no English voice is available, the button swaps
/// itself for a quiet notice in the same spot.
class SpeakButton extends StatefulWidget {
  /// The text to read aloud, exactly as shown on screen.
  final String text;

  /// The listening speed to read at.
  final SpeechSpeed speed;

  /// Test seam: the service to drive. Null means the shared
  /// app wide service.
  final SpeechService? service;

  /// Compact form for tight spots such as the encouragement
  /// card: 48 wide instead of 56, with a smaller icon.
  final bool compact;

  const SpeakButton({
    super.key,
    required this.text,
    required this.speed,
    this.service,
    this.compact = false,
  });

  @override
  State<SpeakButton> createState() => _SpeakButtonState();
}

class _SpeakButtonState extends State<SpeakButton> {
  bool? _available;
  late SpeechService _service;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? speechService;
    _service.addListener(_onServiceChanged);
    _checkAvailable();
  }

  void _checkAvailable() {
    _service.available.then((value) {
      if (mounted) setState(() => _available = value);
    });
  }

  @override
  void didUpdateWidget(SpeakButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.service ?? speechService;
    if (!identical(next, _service)) {
      _service.removeListener(_onServiceChanged);
      _service = next;
      _service.addListener(_onServiceChanged);
      _available = null;
      _checkAvailable();
    }
    // A new question replaces the old one: stop reading the
    // old text, it belongs to a question that is gone.
    if (oldWidget.text != widget.text &&
        _service.currentText == oldWidget.text) {
      _service.stop();
    }
  }

  @override
  void dispose() {
    _service.removeListener(_onServiceChanged);
    // Leaving the screen stops its narration.
    if (_service.currentText == widget.text) {
      _service.stop();
    }
    super.dispose();
  }

  void _onServiceChanged() {
    if (mounted) setState(() {});
  }

  bool get _mine =>
      _service.isSpeaking && _service.currentText == widget.text;

  Future<void> _toggle() async {
    if (_mine) {
      await _service.stop();
    } else {
      await _service.speak(widget.text, speed: widget.speed);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_available == false) {
      return Semantics(
        label: speechUnavailableText,
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.volume_off, size: 18, color: GamePalette.textMuted),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                speechUnavailableText,
                style: TextStyle(color: GamePalette.textMuted, fontSize: 13),
              ),
            ),
          ],
        ),
      );
    }
    final size = widget.compact ? 48.0 : 56.0;
    final iconSize = widget.compact ? 24.0 : 30.0;
    return Semantics(
      label: _mine ? stopListeningLabel : listenLabel,
      button: true,
      child: SizedBox(
        width: size,
        height: size,
        child: Material(
          color: _mine ? GamePalette.gold : GamePalette.neonCyan,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: _toggle,
            child: Icon(
              _mine ? Icons.stop : Icons.volume_up,
              size: iconSize,
              color: GamePalette.background,
            ),
          ),
        ),
      ),
    );
  }
}
