// Read aloud tests: voice ranking, speech rates, the per
// profile speed setting and its grade defaults, narration
// text building (questions and choices, never the answer
// or the working), the speech service against a fake
// engine, and the listen button on every target screen
// against a mocked flutter_tts channel.

import 'package:canadian_tutor_app/answer_check.dart';
import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/content/lessons.dart';
import 'package:canadian_tutor_app/content/multiplication.dart';
import 'package:canadian_tutor_app/content/scenarios.dart';
import 'package:canadian_tutor_app/encouragement/encouragement_types.dart';
import 'package:canadian_tutor_app/encouragement/encouragement_view.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/screens/lesson.dart';
import 'package:canadian_tutor_app/screens/multiplication.dart';
import 'package:canadian_tutor_app/screens/practice.dart';
import 'package:canadian_tutor_app/screens/topic.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/speech.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A fake speech engine that records everything and never
/// touches the platform.
class FakeSpeechEngine implements SpeechEngine {
  List<dynamic> voiceList = [
    {'name': 'Google US English', 'locale': 'en-US'},
  ];
  bool languageAvailable = true;
  final List<String> spoken = [];
  final List<String> calls = [];
  int stopCalls = 0;
  double? lastRate;
  Map<String, String>? lastVoice;

  @override
  void Function()? onFinished;

  @override
  Future<List<dynamic>> voices() async => voiceList;

  @override
  Future<bool> isLanguageAvailable(String language) async =>
      languageAvailable;

  @override
  Future<void> setLanguage(String language) async {
    calls.add('setLanguage:$language');
  }

  @override
  Future<void> setPitch(double pitch) async {
    calls.add('setPitch');
  }

  @override
  Future<void> setVoice(Map<String, String> voice) async {
    lastVoice = voice;
    calls.add('setVoice');
  }

  @override
  Future<void> setSpeechRate(double rate) async {
    lastRate = rate;
    calls.add('setSpeechRate');
  }

  @override
  Future<void> speak(String text) async {
    spoken.add(text);
    calls.add('speak');
  }

  @override
  Future<void> stop() async {
    stopCalls++;
    calls.add('stop');
  }

  /// Simulate the engine reporting the utterance ended.
  void finish() => onFinished?.call();
}

Future<ProgressService> _service(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  final prefs = await SharedPreferences.getInstance();
  return ProgressService(prefs);
}

void main() {
  group('selectEnglishVoice', () {
    test('prefers a natural English voice over the default', () {
      final voices = [
        {'name': 'Google US English', 'locale': 'en-US'},
        {
          'name': 'Microsoft Ava Online (Natural) - English (United States)',
          'locale': 'en-US',
        },
        {'name': 'Samantha', 'locale': 'en-US'},
      ];
      final picked = selectEnglishVoice(voices);
      expect(picked, isNotNull);
      expect(picked!['name'], contains('Natural'));
    });

    test('prefers an enhanced voice when no natural voice exists', () {
      final voices = [
        {'name': 'Google US English', 'locale': 'en-US'},
        {'name': 'English Enhanced Voice', 'locale': 'en-US'},
      ];
      expect(selectEnglishVoice(voices)!['name'], contains('Enhanced'));
    });

    test('prefers a Google or Microsoft voice over an unnamed one', () {
      final voices = [
        {'name': 'en-US-language', 'locale': 'en-US'},
        {'name': 'Google US English', 'locale': 'en-US'},
      ];
      expect(selectEnglishVoice(voices)!['name'], contains('Google'));
    });

    test('prefers Canadian English over US English, all else equal', () {
      final voices = [
        {'name': 'Voice A', 'locale': 'en-US'},
        {'name': 'Voice B', 'locale': 'en-CA'},
      ];
      expect(selectEnglishVoice(voices)!['locale'], 'en-CA');
    });

    test('ignores other languages and returns null without English', () {
      final voices = [
        {'name': 'Google français', 'locale': 'fr-FR'},
        {'name': 'Google Deutsch', 'locale': 'de-DE'},
      ];
      expect(selectEnglishVoice(voices), isNull);
      expect(selectEnglishVoice([]), isNull);
    });

    test('ignores non map entries', () {
      final voices = [
        'en-US',
        {'name': 'Google US English', 'locale': 'en-US'},
      ];
      expect(selectEnglishVoice(voices)!['name'], contains('Google'));
    });
  });

  group('speech rate', () {
    test('slow is clearly slower than normal on both platforms', () {
      expect(
        speechRateFor(SpeechSpeed.slow, isWeb: false),
        lessThan(speechRateFor(SpeechSpeed.normal, isWeb: false)),
      );
      expect(
        speechRateFor(SpeechSpeed.slow, isWeb: true),
        lessThan(speechRateFor(SpeechSpeed.normal, isWeb: true)),
      );
      // Android: the plugin doubles the Dart rate, so slow
      // must land well under normal system speed.
      expect(speechRateFor(SpeechSpeed.slow, isWeb: false) * 2.0, lessThan(1.0));
    });

    test('normal is normal speed on both platforms', () {
      expect(speechRateFor(SpeechSpeed.normal, isWeb: false), 0.5);
      expect(speechRateFor(SpeechSpeed.normal, isWeb: true), 1.0);
    });
  });

  group('speed defaults and the stored choice', () {
    test('grades 1 to 3 default to slow, grade 4 up to normal', () {
      for (final grade in GradeLevel.values) {
        expect(
          defaultSpeechSpeedFor(grade),
          grade.number < 4 ? SpeechSpeed.slow : SpeechSpeed.normal,
          reason: 'grade ${grade.number}',
        );
      }
    });

    test('a grade 2 profile starts slow with no stored choice', () async {
      final progress = await _service({'grade': 2});
      expect(progress.speechSpeedChoice, isNull);
      expect(progress.speechSpeed, SpeechSpeed.slow);
    });

    test('a grade 7 profile starts normal with no stored choice', () async {
      final progress = await _service({'grade': 7});
      expect(progress.speechSpeed, SpeechSpeed.normal);
    });

    test('a stored choice wins over the grade default and persists',
        () async {
      final progress = await _service({'grade': 2});
      await progress.saveSpeechSpeed(SpeechSpeed.normal);
      expect(progress.speechSpeed, SpeechSpeed.normal);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('speechSpeed'), 'normal');
      final reloaded = ProgressService(prefs);
      expect(reloaded.speechSpeed, SpeechSpeed.normal);
    });

    test('the choice is stored per profile, not shared', () async {
      SharedPreferences.setMockInitialValues({});
      final first = await ProgressService.loadFor('childA');
      final second = await ProgressService.loadFor('childB');
      await first.saveSpeechSpeed(SpeechSpeed.normal);
      expect(first.speechSpeed, SpeechSpeed.normal);
      // Child B never chose, so the grade default applies.
      expect(second.speechSpeedChoice, isNull);
    });
  });

  group('speech friendly text', () {
    test('symbols become words', () {
      expect(
        speechFriendlyText('What is 9 \u2212 4?'),
        'What is 9 minus 4?',
      );
      expect(speechFriendlyText('3 \u00D7 5'), '3 times 5');
      expect(speechFriendlyText('12 \u00F7 3'), '12 divided by 3');
    });
  });

  group('narration text for a question', () {
    test('a typed question narrates the question only', () {
      final pool = [
        for (final strand in Strand.values)
          ...exercisesFor(GradeLevel.five, strand),
      ];
      final typed = pool.firstWhere(
        (e) => answerModeFor(e) == AnswerMode.typed,
      );
      expect(speechTextForExercise(typed), typed.question);
    });

    test('a choice question narrates the question and its choices', () {
      final pool = [
        for (final strand in Strand.values)
          ...exercisesFor(GradeLevel.five, strand),
      ];
      final choice = pool.firstWhere(
        (e) =>
            answerModeFor(e) == AnswerMode.multipleChoice &&
            e.options.length > 1 &&
            e.steps.isNotEmpty,
      );
      final text = speechTextForExercise(choice);
      expect(text, startsWith(choice.question));
      for (final option in choice.options) {
        expect(text, contains(option));
      }
      // The working and the hint would give the question
      // away, so neither is ever narrated before answering.
      expect(text, isNot(contains(choice.steps.first)));
      expect(text, isNot(contains(choice.hint)));
    });
  });

  group('speech service against a fake engine', () {
    test('speak configures the engine, then speaks friendly text',
        () async {
      final engine = FakeSpeechEngine();
      final service = SpeechService(engine: engine);
      final ok = await service.speak(
        'What is 9 \u2212 4?',
        speed: SpeechSpeed.slow,
      );
      expect(ok, isTrue);
      expect(engine.spoken, ['What is 9 minus 4?']);
      expect(engine.lastVoice?['name'], 'Google US English');
      expect(engine.lastRate, speechRateFor(SpeechSpeed.slow, isWeb: false));
      // The rate is set after the voice, so a voice change
      // can never reset the speed.
      expect(
        engine.calls.indexOf('setSpeechRate'),
        greaterThan(engine.calls.indexOf('setVoice')),
      );
      expect(service.isSpeaking, isTrue);
      expect(service.currentText, 'What is 9 \u2212 4?');
    });

    test('the finish signal clears the speaking state', () async {
      final engine = FakeSpeechEngine();
      final service = SpeechService(engine: engine);
      await service.speak('Hello', speed: SpeechSpeed.normal);
      expect(service.isSpeaking, isTrue);
      engine.finish();
      expect(service.isSpeaking, isFalse);
      expect(service.currentText, isNull);
    });

    test('stop clears state and stops the engine', () async {
      final engine = FakeSpeechEngine();
      final service = SpeechService(engine: engine);
      await service.speak('Hello', speed: SpeechSpeed.normal);
      final stopsBefore = engine.stopCalls;
      await service.stop();
      expect(engine.stopCalls, greaterThan(stopsBefore));
      expect(service.isSpeaking, isFalse);
    });

    test('a new narration stops the one before it', () async {
      final engine = FakeSpeechEngine();
      final service = SpeechService(engine: engine);
      await service.speak('First', speed: SpeechSpeed.normal);
      final stopsBefore = engine.stopCalls;
      await service.speak('Second', speed: SpeechSpeed.normal);
      expect(engine.stopCalls, greaterThan(stopsBefore));
      expect(service.currentText, 'Second');
    });

    test('availability follows the voices on offer', () async {
      final withVoice = SpeechService(engine: FakeSpeechEngine());
      expect(await withVoice.available, isTrue);
      final empty = FakeSpeechEngine()
        ..voiceList = []
        ..languageAvailable = false;
      final without = SpeechService(engine: empty);
      expect(await without.available, isFalse);
    });
  });

  group('listen button with a fake engine', () {
    Future<(FakeSpeechEngine, SpeechService)> pumpButton(
      WidgetTester tester, {
      String text = 'What is 2 plus 2?',
      SpeechService? service,
    }) async {
      final engine = FakeSpeechEngine();
      final svc = service ?? SpeechService(engine: engine);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.topRight,
              child: SpeakButton(
                text: text,
                speed: SpeechSpeed.slow,
                service: svc,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      return (engine, svc);
    }

    testWidgets('renders large, labelled Listen, and speaks on tap',
        (tester) async {
      final (engine, _) = await pumpButton(tester);
      expect(find.bySemanticsLabel(listenLabel), findsOneWidget);
      expect(tester.getSize(find.byType(SpeakButton)), const Size(56, 56));
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      expect(engine.spoken, ['What is 2 plus 2?']);
      expect(find.bySemanticsLabel(stopListeningLabel), findsOneWidget);
    });

    testWidgets('a second tap stops the reading', (tester) async {
      final (engine, _) = await pumpButton(tester);
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      final stopsBefore = engine.stopCalls;
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      expect(engine.stopCalls, greaterThan(stopsBefore));
      expect(find.bySemanticsLabel(listenLabel), findsOneWidget);
    });

    testWidgets('a new question stops the old reading', (tester) async {
      final (engine, service) = await pumpButton(tester);
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      expect(service.isSpeaking, isTrue);
      await pumpButton(tester, text: 'What is 3 plus 3?', service: service);
      expect(service.isSpeaking, isFalse);
      expect(engine.stopCalls, greaterThan(0));
    });

    testWidgets('leaving the screen stops the reading', (tester) async {
      final (engine, service) = await pumpButton(tester);
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      expect(service.isSpeaking, isTrue);
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      expect(service.isSpeaking, isFalse);
      expect(engine.stopCalls, greaterThan(0));
    });

    testWidgets('no voice swaps the button for a quiet notice',
        (tester) async {
      final engine = FakeSpeechEngine()
        ..voiceList = []
        ..languageAvailable = false;
      final service = SpeechService(engine: engine);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SpeakButton(
              text: 'Hello',
              speed: SpeechSpeed.slow,
              service: service,
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text(speechUnavailableText), findsOneWidget);
      expect(find.bySemanticsLabel(listenLabel), findsNothing);
    });
  });

  group('encouragement listen button', () {
    const line = EncLine(
      id: 'test_line',
      band: AgeBand.middle,
      theme: 'any',
      kind: EncKind.heater,
      level: 1,
      subkind: '',
      text: 'Three in a row. You are on a heater.',
    );
    const moment = EncMoment(
      kind: EncKind.heater,
      level: 1,
      line: line,
      text: 'Three in a row. You are on a heater.',
      place: EncPlace.betweenQuestions,
    );

    testWidgets('shows with sound on and reads the line', (tester) async {
      final engine = FakeSpeechEngine();
      final service = SpeechService(engine: engine);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EncouragementView(
              moment: moment,
              onDismiss: () {},
              soundOn: true,
              speechSpeed: SpeechSpeed.normal,
              speechService: service,
              autoDismissAfter: const Duration(minutes: 1),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(SpeakButton), findsOneWidget);
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      expect(engine.spoken, ['Three in a row. You are on a heater.']);
    });

    testWidgets('hidden when the sound setting is off', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: EncouragementView(
              moment: moment,
              onDismiss: () {},
              soundOn: false,
              speechSpeed: SpeechSpeed.normal,
              autoDismissAfter: const Duration(minutes: 1),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(SpeakButton), findsNothing);
    });
  });

  group('listen button on the target screens', () {
    final speakCalls = <String>[];
    var stopCalls = 0;

    setUp(() {
      speakCalls.clear();
      stopCalls = 0;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(const MethodChannel('flutter_tts'), (
            call,
          ) async {
            switch (call.method) {
              case 'getVoices':
                return [
                  {'name': 'Google US English', 'locale': 'en-US'},
                ];
              case 'isLanguageAvailable':
                return true;
              case 'speak':
                speakCalls.add(call.arguments.toString());
                return 1;
              case 'stop':
                stopCalls++;
                return 1;
              default:
                return 1;
            }
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(const MethodChannel('flutter_tts'), null);
    });

    Future<ProgressService> screenService() {
      return _service({
        'hasProfile': true,
        'name': 'Kid',
        'grade': 5,
        'spritesSeeded': true,
      });
    }

    Future<void> expectButton(WidgetTester tester, Widget screen) async {
      await tester.pumpWidget(MaterialApp(home: screen));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull);
      expect(find.byType(SpeakButton), findsOneWidget);
      expect(find.bySemanticsLabel(listenLabel), findsOneWidget);
    }

    testWidgets('lesson screen', (tester) async {
      final progress = await screenService();
      final lesson = allLessons.firstWhere((l) => l.grade == GradeLevel.five);
      await expectButton(
        tester,
        LessonScreen(
          profile: progress.profile,
          progress: progress,
          strand: lesson.strand,
          lesson: lesson,
        ),
      );
    });

    testWidgets('deep dive screen', (tester) async {
      final progress = await screenService();
      final lesson = allLessons.firstWhere((l) => l.grade == GradeLevel.five);
      await expectButton(
        tester,
        DeepDiveScreen(progress: progress, lesson: lesson),
      );
    });

    testWidgets('scenario screen and its questions', (tester) async {
      final progress = await screenService();
      final set = allScenarioSets.firstWhere(
        (s) => s.grade == GradeLevel.five,
      );
      final lesson = allLessons.firstWhere(
        (l) => l.grade == GradeLevel.five && l.topic == set.topic,
      );
      await expectButton(
        tester,
        ScenarioScreen(
          profile: progress.profile,
          progress: progress,
          strand: lesson.strand,
          lesson: lesson,
        ),
      );
      // Into the scenario questions: a drill run on the set.
      await tester.tap(find.text(startQuestionsLabel));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(SpeakButton), findsWidgets);
    });

    testWidgets('drill screen speaks its question, leaving stops it',
        (tester) async {
      final progress = await screenService();
      await expectButton(
        tester,
        DrillScreen(
          profile: progress.profile,
          progress: progress,
          strand: Strand.number,
          topic: 'Multiplication facts',
        ),
      );
      await tester.tap(find.byType(SpeakButton));
      await tester.pump();
      expect(speakCalls, isNotEmpty);
      expect(speakCalls.first, isNotEmpty);
      final stopsBefore = stopCalls;
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      await tester.pump();
      expect(stopCalls, greaterThan(stopsBefore));
    });

    testWidgets('guided practice screen', (tester) async {
      final progress = await screenService();
      await expectButton(
        tester,
        DrillScreen(
          profile: progress.profile,
          progress: progress,
          strand: Strand.number,
          topic: 'Multiplication facts',
          guided: true,
          runLengthOverride: 5,
        ),
      );
    });

    testWidgets('word problem screen', (tester) async {
      final progress = await screenService();
      await expectButton(
        tester,
        WordProblemScreen(profile: progress.profile, progress: progress),
      );
    });

    testWidgets('multiplication run screen', (tester) async {
      final progress = await screenService();
      await expectButton(
        tester,
        MultiplicationRunScreen(
          progress: progress,
          level: multLevels.first,
          timed: true,
        ),
      );
    });
  });

  group('speech strings carry no dashes', () {
    test('button strings', () {
      for (final s in allSpeechStrings()) {
        expect(s.contains('\u2014'), isFalse, reason: s);
        expect(s.contains('\u2013'), isFalse, reason: s);
        expect(s.contains(' - '), isFalse, reason: s);
      }
    });
  });
}
