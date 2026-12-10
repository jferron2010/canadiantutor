// Content tests: every exercise is solvable, the answer is in
// the options, the worked solution ends at the answer, coverage
// for every grade and strand, and no user facing string may
// contain a dash.

import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/content/lessons.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('no dashes anywhere in user facing content', () {
    test('no em dash, en dash, or spaced hyphen', () {
      for (final s in allContentStrings()) {
        expect(s.contains('\u2014'), isFalse, reason: 'em dash in: $s');
        expect(s.contains('\u2013'), isFalse, reason: 'en dash in: $s');
        expect(s.contains(' - '), isFalse, reason: 'spaced hyphen in: $s');
      }
    });
  });

  group('content integrity', () {
    test('unique ids', () {
      final ids = allExercises.map((e) => e.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('drills have four unique options including the answer', () {
      for (final e in allExercises.where((e) => e.isDrill)) {
        expect(e.options.length, 4, reason: e.id);
        expect(e.options.toSet().length, 4, reason: e.id);
        expect(e.options, contains(e.answer), reason: e.id);
      }
    });

    test('word problems take a typed answer, not options', () {
      for (final e in allExercises.where(
        (e) => e.kind == ExerciseKind.wordProblem,
      )) {
        expect(e.options, isEmpty, reason: e.id);
      }
    });

    test('every worked solution ends at the answer', () {
      for (final e in allExercises) {
        expect(e.steps, isNotEmpty, reason: e.id);
        expect(
          e.steps.last.contains(e.answer),
          isTrue,
          reason:
              '${e.id}: last step "${e.steps.last}" does not state "${e.answer}"',
        );
        expect(e.hint, isNotEmpty, reason: e.id);
      }
    });

    test('word problem answers parse to their numeric value', () {
      for (final e in allExercises.where(
        (e) => e.kind == ExerciseKind.wordProblem,
      )) {
        final cleaned = e.answer.replaceAll(minus, '-').replaceAll('\$', '');
        final match = RegExp(r'-?[0-9]+(\.[0-9]+)?').firstMatch(cleaned);
        expect(match, isNotNull, reason: 'no number in answer: ${e.answer}');
        expect(
          double.parse(match!.group(0)!),
          closeTo(e.answerValue, 0.01),
          reason: e.id,
        );
      }
    });

    // Counts updated for the pool depth fix: the ported grades
    // were deepened to at least 20 unique drills per topic, so
    // the v1.6.0 totals no longer apply. These are the verified
    // totals after that fix, updated again for the December
    // 2026 audit fix pass, which added new question shapes to
    // the below standard topics in these grades.
    test('ported grades keep their exact drill counts', () {
      const drillCounts = {
        GradeLevel.five: 837,
        GradeLevel.six: 1200,
        GradeLevel.seven: 999,
      };
      for (final entry in drillCounts.entries) {
        expect(
          allExercises.where((e) => e.grade == entry.key && e.isDrill).length,
          entry.value,
          reason: entry.key.label,
        );
      }
    });

    test('every grade 1 to 12 has real coverage', () {
      for (final grade in GradeLevel.values) {
        final drills = allExercises
            .where((e) => e.grade == grade && e.isDrill)
            .length;
        final problems = wordProblemsFor(grade).length;
        expect(drills, greaterThanOrEqualTo(100), reason: grade.label);
        expect(problems, greaterThanOrEqualTo(8), reason: grade.label);
        for (final strand in Strand.values) {
          expect(
            topicsFor(grade, strand),
            isNotEmpty,
            reason: '${grade.label} ${strand.label}',
          );
        }
      }
    });

    test('every topic has a lesson', () {
      for (final grade in GradeLevel.values) {
        for (final strand in Strand.values) {
          for (final t in topicsFor(grade, strand)) {
            expect(
              lessonFor(grade, t.topic),
              isNotNull,
              reason: '${grade.label} ${t.topic}',
            );
          }
        }
      }
    });

    test('alberta sample pack loads beside ontario', () {
      final topics = topicsFor(
        GradeLevel.five,
        Strand.number,
        provinceId: 'alberta',
      );
      expect(topics, isNotEmpty);
      final drills = exercisesFor(
        GradeLevel.six,
        Strand.number,
        provinceId: 'alberta',
      );
      expect(drills, isNotEmpty);
      // The Ontario pool never contains Alberta ids.
      expect(allExercises.where((e) => e.id.startsWith('ab')), isEmpty);
    });

    test('every topic has at least 8 drills', () {
      final counts = <String, int>{};
      for (final e in allExercises.where(
        (e) => e.isDrill && e.grade.number >= 5 && e.grade.number <= 7,
      )) {
        final key = '${e.grade.label} ${e.topic}';
        counts[key] = (counts[key] ?? 0) + 1;
      }
      expect(counts, isNotEmpty);
      for (final entry in counts.entries) {
        expect(entry.value, greaterThanOrEqualTo(8), reason: entry.key);
      }
    });

    test(
      'multiplication, division, and fraction topics have at least 12 drills',
      () {
        const twelvePlus = {
          'Multiplication facts',
          'Division facts',
          'Fractions with like denominators',
          'Fractions with unlike denominators',
          'Multiplying 2 digit numbers',
          'Multiplying 3 digit numbers',
          'Multiplying 4 digit numbers',
          'Dividing 3 digit numbers',
          'Long division',
          'Multiplying and dividing by unit fractions',
          'Equivalent fractions',
          'Comparing fractions',
          'Fractions of a set',
          'Multiplying fractions by a whole number',
          'Fraction of a whole number',
          'Dividing by a fraction',
          'Multiplying fractions',
          'Dividing fractions',
        };
        final counts = <String, int>{};
        for (final e in allExercises.where(
          (e) => e.isDrill && e.grade.number >= 5 && e.grade.number <= 7,
        )) {
          final key = '${e.grade.label} ${e.topic}';
          counts[key] = (counts[key] ?? 0) + 1;
        }
        var found = 0;
        for (final entry in counts.entries) {
          final topic = entry.key.split(' ').skip(2).join(' ');
          if (twelvePlus.contains(topic)) {
            found++;
            expect(entry.value, greaterThanOrEqualTo(12), reason: entry.key);
          }
        }
        expect(found, greaterThan(0));
      },
    );

    test('every grade and strand has at least 8 drills', () {
      for (final grade in GradeLevel.values) {
        for (final strand in Strand.values) {
          expect(
            exercisesFor(grade, strand).where((e) => e.isDrill).length,
            greaterThanOrEqualTo(8),
            reason: '${grade.label} ${strand.label}',
          );
        }
      }
    });

    test('total exercise count', () {
      expect(allExercises.length, 8134);
    });
  });

  group('lessons', () {
    test('every topic has exactly one lesson', () {
      var count = 0;
      for (final grade in GradeLevel.values) {
        for (final strand in Strand.values) {
          for (final t in topicsFor(grade, strand)) {
            count++;
            final lesson = lessonFor(grade, t.topic);
            expect(lesson, isNotNull, reason: '${grade.label} ${t.topic}');
            expect(lesson!.strand, strand, reason: t.topic);
          }
        }
      }
      expect(count, allLessons.length);
      expect(allLessons.length, greaterThan(250));
      final keys = allLessons
          .map((l) => '${l.grade.label} ${l.topic}')
          .toList();
      expect(keys.toSet().length, keys.length);
    });

    test('every lesson has a plain explanation and a worked example', () {
      for (final lesson in allLessons) {
        expect(lesson.explanation.trim(), isNotEmpty, reason: lesson.topic);
        expect(
          lesson.explanation.length,
          greaterThan(40),
          reason: lesson.topic,
        );
        final example = lessonExample(lesson);
        expect(example.isDrill, isTrue, reason: lesson.topic);
        expect(example.grade, lesson.grade, reason: lesson.topic);
        expect(example.topic, lesson.topic, reason: lesson.topic);
        expect(example.steps, isNotEmpty, reason: lesson.topic);
        expect(
          example.steps.last.contains(example.answer),
          isTrue,
          reason:
              '${lesson.topic}: example last step "${example.steps.last}" does not state "${example.answer}"',
        );
      }
    });
  });

  group('bigger number topics, v1.6.0', () {
    List<MathExercise> drillsOf(GradeLevel grade, String topic) {
      return allExercises
          .where((e) => e.isDrill && e.grade == grade && e.topic == topic)
          .toList();
    }

    (int, int) operandsOf(MathExercise e) {
      final match = RegExp(r'What is (\d+) [×÷] (\d+)\?')
          .firstMatch(e.question);
      expect(match, isNotNull, reason: e.id);
      return (int.parse(match!.group(1)!), int.parse(match.group(2)!));
    }

    test('multiplying 3 digit numbers recomputes and stays in range', () {
      final allDrills = drillsOf(GradeLevel.six, 'Multiplying 3 digit numbers');
      expect(allDrills.length, 40);
      // The pool depth fix added story, missing factor, and error
      // spotting forms; the recompute checks below cover the
      // original direct form only.
      final drills = allDrills
          .where((e) => RegExp(r'^What is \d+ × \d+\?$').hasMatch(e.question))
          .toList();
      expect(drills.length, 15);
      var threeByTwo = 0;
      var threeByThree = 0;
      for (final e in drills) {
        final (a, b) = operandsOf(e);
        expect(a, inInclusiveRange(100, 999), reason: e.id);
        expect(b, inInclusiveRange(10, 999), reason: e.id);
        if (b < 100) {
          threeByTwo++;
        } else {
          threeByThree++;
        }
        expect(e.answerValue, (a * b).toDouble(), reason: e.id);
        expect(e.answer, '${a * b}', reason: e.id);
        expect(e.options.where((o) => o == e.answer).length, 1, reason: e.id);
        expect(e.steps.length, greaterThanOrEqualTo(3), reason: e.id);
      }
      expect(threeByTwo, greaterThanOrEqualTo(6));
      expect(threeByThree, greaterThanOrEqualTo(6));
    });

    test('multiplying 4 digit numbers recomputes and stays in range', () {
      final allDrills = drillsOf(
        GradeLevel.seven,
        'Multiplying 4 digit numbers',
      );
      expect(allDrills.length, 41);
      // The pool depth fix added story, missing factor, and error
      // spotting forms; the recompute checks below cover the
      // original direct form only.
      final drills = allDrills
          .where((e) => RegExp(r'^What is \d+ × \d+\?$').hasMatch(e.question))
          .toList();
      expect(drills.length, 16);
      var fourByTwo = 0;
      var fourByThree = 0;
      for (final e in drills) {
        final (a, b) = operandsOf(e);
        expect(a, inInclusiveRange(1000, 9999), reason: e.id);
        expect(b, inInclusiveRange(10, 999), reason: e.id);
        if (b < 100) {
          fourByTwo++;
        } else {
          fourByThree++;
        }
        expect(e.answerValue, (a * b).toDouble(), reason: e.id);
        expect(e.answer, '${a * b}', reason: e.id);
        expect(e.options.where((o) => o == e.answer).length, 1, reason: e.id);
        expect(e.steps.length, greaterThanOrEqualTo(3), reason: e.id);
      }
      expect(fourByTwo, greaterThanOrEqualTo(6));
      expect(fourByThree, greaterThanOrEqualTo(6));
      // Justin's example size is in the topic.
      expect(drills.any((e) => e.question == 'What is 3176 × 249?'), isTrue);
    });

    test('long division recomputes quotients and remainders', () {
      final allDrills = drillsOf(GradeLevel.six, 'Long division');
      expect(allDrills.length, 40);
      // The pool depth fix added story, missing dividend, and
      // error spotting forms; the recompute checks below cover
      // the original direct form only.
      final drills = allDrills
          .where((e) => RegExp(r'^What is \d+ ÷ \d+\?$').hasMatch(e.question))
          .toList();
      expect(drills.length, 15);
      var exact = 0;
      var withRemainder = 0;
      var threeDigit = 0;
      var fourDigit = 0;
      for (final e in drills) {
        final (a, b) = operandsOf(e);
        expect(a, inInclusiveRange(100, 9999), reason: e.id);
        expect(b, inInclusiveRange(10, 99), reason: e.id);
        if (a < 1000) {
          threeDigit++;
        } else {
          fourDigit++;
        }
        final q = a ~/ b;
        final r = a % b;
        expect(e.answerValue, q.toDouble(), reason: e.id);
        if (r == 0) {
          exact++;
          expect(e.answer, '$q', reason: e.id);
        } else {
          withRemainder++;
          expect(e.answer, '$q remainder $r', reason: e.id);
        }
        expect(e.options.where((o) => o == e.answer).length, 1, reason: e.id);
        expect(e.steps.length, greaterThanOrEqualTo(4), reason: e.id);
      }
      expect(threeDigit, greaterThanOrEqualTo(6));
      expect(fourDigit, greaterThanOrEqualTo(6));
      expect(exact, greaterThan(0));
      expect(withRemainder, greaterThan(0));
      // Justin's example size is in the topic.
      expect(drills.any((e) => e.question == 'What is 8355 ÷ 68?'), isTrue);
    });

    test('new topics have lessons with big number examples', () {
      final mult3 = lessonExample(
        lessonFor(GradeLevel.six, 'Multiplying 3 digit numbers')!,
      );
      expect(mult3.question, 'What is 486 × 37?');
      final mult4 = lessonExample(
        lessonFor(GradeLevel.seven, 'Multiplying 4 digit numbers')!,
      );
      expect(mult4.question, 'What is 3176 × 249?');
      final longDiv = lessonExample(
        lessonFor(GradeLevel.six, 'Long division')!,
      );
      expect(longDiv.question, 'What is 5472 ÷ 36?');
    });
  });

  group('number formatting', () {
    test('fmtNum writes whole numbers without a decimal point', () {
      expect(fmtNum(9.0), '9');
      expect(fmtNum(3.5), '3.5');
      expect(fmtNum(0.25), '0.25');
      expect(fmtNum(-4.0), '−4');
    });
  });
}
