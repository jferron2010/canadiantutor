// Pool depth gate: the permanent guard against shallow
// topics. A parent reported live that a grade 6 run served
// the same question again and again: most topic pools held
// only 8 drills built from one or two templates, so a 10
// question run had to repeat. These tests make that class of
// defect fail the suite if it ever ships again.
//
// For every Ontario topic, drills only:
// 1. The pool holds at least 20 distinct questions, where
//    distinct is measured after blanking story names
//    (questionNameKey): two questions that differ only by a
//    name, or by a single word around the same numbers,
//    count as one question, not two.
// 2. The pool uses at least 5 distinct question shapes,
//    measured by skeleton (numbers and names blanked), and
//    no single shape makes up more than 40 percent of the
//    pool. The December 2026 audit raised this bar from 3
//    shapes: pools passed the old gate while one template
//    still dominated, and children felt the repetition
//    within a week of daily practice.
// 3. Simulated standard runs of 10, built with the same
//    textOf and shapeOf the practice screens pass, never
//    repeat a question text.

import 'dart:math';

import 'package:canadian_tutor_app/content/all.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/practice_run.dart';
import 'package:flutter_test/flutter_test.dart';

/// Topics that legitimately cannot reach 3 shapes, keyed by
/// 'grade|strand|topic', each with the reason recorded. Keep
/// this list empty unless a topic truly supports fewer
/// shapes; padding a topic with clones to fake a shape is
/// worse than an honest exemption.
const Map<String, String> shapeExemptions = {};

void main() {
  group('pool depth gate', () {
    final byTopic = <String, List<MathExercise>>{};
    for (final e in allExercises.where((e) => e.isDrill)) {
      final key = '${e.grade.number}|${e.strand.key}|${e.topic}';
      byTopic.putIfAbsent(key, () => []).add(e);
    }

    test('every topic pool has at least 20 distinct questions', () {
      expect(byTopic.length, greaterThan(250));
      for (final entry in byTopic.entries) {
        final distinct =
            entry.value.map((e) => questionNameKey(e.question)).toSet();
        expect(
          distinct.length,
          greaterThanOrEqualTo(20),
          reason:
              '${entry.key} has ${distinct.length} distinct questions in a pool of ${entry.value.length}',
        );
      }
    });

    test('every topic pool uses at least 5 question shapes', () {
      for (final entry in byTopic.entries) {
        if (shapeExemptions.containsKey(entry.key)) continue;
        final shapes =
            entry.value.map((e) => questionSkeleton(e.question)).toSet();
        expect(
          shapes.length,
          greaterThanOrEqualTo(5),
          reason:
              '${entry.key} uses ${shapes.length} shapes: ${shapes.join(' || ')}',
        );
      }
    });

    test('no single shape exceeds 40 percent of a topic pool', () {
      for (final entry in byTopic.entries) {
        if (shapeExemptions.containsKey(entry.key)) continue;
        final counts = <String, int>{};
        for (final e in entry.value) {
          final shape = questionSkeleton(e.question);
          counts[shape] = (counts[shape] ?? 0) + 1;
        }
        final top = counts.values.reduce((a, b) => a > b ? a : b);
        expect(
          top / entry.value.length,
          lessThanOrEqualTo(0.40),
          reason:
              '${entry.key} has one shape at $top of ${entry.value.length} questions',
        );
      }
    });

    test('shape exemptions are documented and still deep', () {
      for (final key in shapeExemptions.keys) {
        expect(byTopic.containsKey(key), isTrue, reason: 'stale exemption $key');
        final distinct =
            byTopic[key]!.map((e) => questionNameKey(e.question)).toSet();
        expect(distinct.length, greaterThanOrEqualTo(20), reason: key);
      }
    });

    test('simulated runs of 10 never repeat a question text', () {
      for (final entry in byTopic.entries) {
        for (var seed = 0; seed < 10; seed++) {
          final run = buildRun(
            entry.value,
            random: Random(seed),
            textOf: (e) => e.question,
            shapeOf: (e) => questionSkeleton(e.question),
          );
          expect(run.length, 10, reason: entry.key);
          final texts = run.map((e) => e.question).toSet();
          expect(
            texts.length,
            10,
            reason: '${entry.key} seed $seed repeated a question',
          );
        }
      }
    });
  });
}
