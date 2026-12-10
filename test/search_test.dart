// Search tests: matching by title, partial word, keyword,
// strand, and grade, plus the search screen flow from home
// to a lesson.

import 'package:canadian_tutor_app/main.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/content/lessons.dart';
import 'package:canadian_tutor_app/topic_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<String> _names(List<TopicEntry> entries) => [
  for (final e in entries) '${e.grade.label} ${e.topic}',
];

/// Dismiss any sprite celebration dialogs now showing. The
/// dialog sprite animates, so frames are pumped by hand
/// instead of settling while it is up.
Future<void> _dismissSprites(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  while (find.text('Keep going').evaluate().isNotEmpty) {
    await tester.tap(find.text('Keep going'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }
  await _pumpFrames(tester);
}

/// Pump frames by hand: the game theme animates forever.
Future<void> _pumpFrames(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump(const Duration(milliseconds: 350));
}

void main() {
  // Build the search index once and pass it to every query.
  // Rebuilding it per query made this file pathologically
  // slow: the exhaustive exact name test below issues one
  // query per topic.
  final pool = allTopicEntries();
  List<TopicEntry> searchTopicsQ(String query) => searchTopics(query, pool);

  group('search matching', () {
    test('covers all lesson topics plus word problem topics', () {
      final entries = allTopicEntries();
      expect(entries.where((e) => !e.isWordProblem).length, allLessons.length);
      expect(entries.where((e) => e.isWordProblem).length, greaterThan(24));
    });

    test('every lesson topic is findable by its exact name', () {
      for (final entry in allTopicEntries().where((e) => !e.isWordProblem)) {
        final results = searchTopicsQ(entry.topic);
        expect(
          results.any((r) => r.grade == entry.grade && r.topic == entry.topic),
          isTrue,
          reason: 'not found: ${entry.grade.label} ${entry.topic}',
        );
      }
    });

    test('exact title ranks its own topic first', () {
      final results = searchTopicsQ('Multiplication facts');
      expect(results.first.topic, 'Multiplication facts');
      expect(results.first.grade, GradeLevel.four);
    });

    test('partial words count', () {
      final results = searchTopicsQ('frac');
      expect(results, isNotEmpty);
      expect(
        results.any((e) => e.topic == 'Fractions with like denominators'),
        isTrue,
      );
    });

    test('keywords and synonyms find their topics', () {
      final times = searchTopicsQ('times');
      expect(times.any((e) => e.topic == 'Multiplication facts'), isTrue);
      expect(
        times.any((e) => e.topic == 'Multiplying 2 digit numbers'),
        isTrue,
      );

      final multiply = searchTopicsQ('multiply');
      expect(multiply.any((e) => e.topic == 'Multiplying fractions'), isTrue);

      final money = searchTopicsQ('money');
      expect(money.any((e) => e.topic == 'Budgets'), isTrue);
      expect(money.any((e) => e.topic == 'Cost with tax'), isTrue);
      expect(money.first.topic, 'Adding money in cents');

      final chance = searchTopicsQ('chance');
      expect(chance.any((e) => e.topic == 'Probability'), isTrue);

      final bedmas = searchTopicsQ('bedmas');
      expect(bedmas.first.topic, 'Order of operations');

      final average = searchTopicsQ('average');
      expect(average.any((e) => e.topic == 'Mean average'), isTrue);
      expect(average.any((e) => e.topic == 'Mean, median, and mode'), isTrue);
    });

    test('bigger number topics are findable by teacher words', () {
      final longDivision = searchTopicsQ('long division');
      expect(longDivision.first.topic, 'Long division');
      expect(longDivision.first.grade, GradeLevel.six);

      final fourDigit = searchTopicsQ('4 digit');
      expect(
        fourDigit.any((e) => e.topic == 'Multiplying 4 digit numbers'),
        isTrue,
      );

      final fourWords = searchTopicsQ('four digit');
      expect(
        fourWords.any((e) => e.topic == 'Multiplying 4 digit numbers'),
        isTrue,
      );

      final threeDigit = searchTopicsQ('3 digit');
      expect(
        threeDigit.any((e) => e.topic == 'Multiplying 3 digit numbers'),
        isTrue,
      );

      final threeWords = searchTopicsQ('three digit');
      expect(
        threeWords.any((e) => e.topic == 'Multiplying 3 digit numbers'),
        isTrue,
      );

      final longMult = searchTopicsQ('long multiplication');
      expect(
        longMult.any((e) => e.topic == 'Multiplying 3 digit numbers'),
        isTrue,
      );
      expect(
        longMult.any((e) => e.topic == 'Multiplying 4 digit numbers'),
        isTrue,
      );

      final bigMult = searchTopicsQ('big multiplication');
      expect(
        bigMult.any((e) => e.topic == 'Multiplying 4 digit numbers'),
        isTrue,
      );

      final bigDiv = searchTopicsQ('big division');
      expect(bigDiv.any((e) => e.topic == 'Long division'), isTrue);
    });

    test('strand name finds only that strand', () {
      final results = searchTopicsQ('algebra');
      expect(results, isNotEmpty);
      expect(results.every((e) => e.strand == Strand.algebra), isTrue);
      expect(results.any((e) => e.topic == 'One step equations'), isTrue);
    });

    test('grade terms narrow to that grade', () {
      final grade6 = searchTopicsQ('grade 6');
      expect(grade6, isNotEmpty);
      expect(grade6.every((e) => e.grade == GradeLevel.six), isTrue);

      final grade7Fractions = searchTopicsQ('grade 7 fractions');
      expect(grade7Fractions, isNotEmpty);
      expect(grade7Fractions.every((e) => e.grade == GradeLevel.seven), isTrue);
      expect(
        grade7Fractions.any((e) => e.topic == 'Multiplying fractions'),
        isTrue,
      );
    });

    test('word problem topics are searchable', () {
      final results = searchTopicsQ('story');
      expect(results, isNotEmpty);
      expect(results.every((e) => e.isWordProblem), isTrue);

      final wordProblems = searchTopicsQ('word problems');
      expect(wordProblems, isNotEmpty);
      expect(wordProblems.every((e) => e.isWordProblem), isTrue);
    });

    test('matching ignores case', () {
      expect(
        _names(searchTopicsQ('FRACTIONS')),
        _names(searchTopicsQ('fractions')),
      );
    });

    test('no match returns an empty list', () {
      expect(searchTopicsQ('banana'), isEmpty);
      expect(searchTopicsQ(''), isEmpty);
      expect(searchTopicsQ('   '), isEmpty);
    });

    test('results carry grade and strand in the subtitle', () {
      final results = searchTopicsQ('Adding integers');
      final entry = results.firstWhere((e) => e.topic == 'Adding integers');
      expect(entry.subtitle, contains('Grade 6'));
      expect(entry.subtitle, contains('Number'));
    });
  });

  group('search screen', () {
    Future<void> pumpHome(WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({
        'hasProfile': true,
        'name': 'Cobus',
        'grade': 5,
      });
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        MathTutorApp(
          initialProgress: ProgressService(prefs),
          initialId: 'test',
        ),
      );
      await _pumpFrames(tester);
    }

    Future<void> openSearch(WidgetTester tester) async {
      await tester.tap(find.text('Search topics').first);
      await _pumpFrames(tester);
      expect(find.text('Try fractions, angles, or money'), findsOneWidget);
    }

    testWidgets('search finds a topic and opens its lesson', (tester) async {
      await pumpHome(tester);
      await openSearch(tester);

      await tester.enterText(find.byType(TextField), 'fraction');
      await _pumpFrames(tester);

      expect(find.text('Fractions with like denominators'), findsWidgets);
      expect(find.textContaining('Grade 5 • Number'), findsWidgets);

      await tester.tap(find.text('Fractions with like denominators').first);
      await _pumpFrames(tester);

      // Phase 2: the topic stage screen opens first, and its
      // first stage is the lesson.
      expect(find.text('Stage 1: Lesson'), findsOneWidget);
      await tester.tap(find.text('Stage 1: Lesson'));
      await _pumpFrames(tester);

      expect(find.text('How it works'), findsOneWidget);
      expect(find.text('Watch how it works'), findsOneWidget);
      expect(find.text('Another way to solve it'), findsOneWidget);
    });

    testWidgets('no results shows the empty state and clear resets', (
      tester,
    ) async {
      await pumpHome(tester);
      await openSearch(tester);

      await tester.enterText(find.byType(TextField), 'banana');
      await _pumpFrames(tester);
      expect(find.text('No topics found. Try another word.'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await _pumpFrames(tester);
      expect(find.text('No topics found. Try another word.'), findsNothing);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
    });

    testWidgets('a topic from another grade practises that grade', (
      tester,
    ) async {
      await pumpHome(tester);
      await openSearch(tester);

      // Profile is grade 5. Adding integers is a grade 6 topic.
      await tester.enterText(find.byType(TextField), 'Adding integers');
      await _pumpFrames(tester);
      await tester.tap(find.widgetWithText(ListTile, 'Adding integers'));
      await _pumpFrames(tester);

      // Phase 2: open the lesson through the topic stage screen.
      expect(find.text('Stage 1: Lesson'), findsOneWidget);
      await tester.tap(find.text('Stage 1: Lesson'));
      await _pumpFrames(tester);
      expect(find.text('How it works'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.textContaining('Practise this topic'),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.textContaining('Practise this topic'));
      await _dismissSprites(tester);

      // Grade 6 drills load instead of an empty grade 5 list.
      expect(find.textContaining('Question 1 of'), findsOneWidget);
      expect(find.text('Adding integers'), findsOneWidget);
    });

    testWidgets('a word problem result opens at that topic', (tester) async {
      await pumpHome(tester);
      await openSearch(tester);

      await tester.enterText(find.byType(TextField), 'Money in a story');
      await _pumpFrames(tester);
      await tester.tap(find.widgetWithText(ListTile, 'Money in a story').first);
      await _pumpFrames(tester);

      expect(find.text('Word Problems'), findsOneWidget);
      expect(find.textContaining('Money in a story'), findsOneWidget);
    });
  });
}
