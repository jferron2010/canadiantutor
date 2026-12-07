// Phase 2 scenario registry tests. Coverage assertions are
// soft while the band content streams land: every set that
// is present must be well formed, and registry lookups must
// round trip.

import 'package:canadian_tutor_app/content/scenarios.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('scenario registry', () {
    test('lookups round trip and misses return null', () {
      expect(allScenarioSets, isNotEmpty);
      final set = allScenarioSets.first;
      final found = scenarioFor(set.grade, set.topic);
      expect(found, isNotNull);
      expect(found!.title, set.title);
      expect(found.grade, set.grade);
      expect(found.strand, set.strand);
      expect(scenarioFor(set.grade, 'No topic with this name'), isNull);
    });

    test('every set present has exactly 5 well formed questions', () {
      final ids = <String>{};
      for (final set in allScenarioSets) {
        expect(set.questions.length, 5, reason: set.title);
        expect(set.title, isNotEmpty, reason: set.topic);
        expect(set.story, isNotEmpty, reason: set.topic);
        for (final q in set.questions) {
          expect(ids.add(q.id), isTrue, reason: 'duplicate id ${q.id}');
          expect(q.grade, set.grade, reason: q.id);
          expect(q.topic, set.topic, reason: q.id);
          expect(q.steps, isNotEmpty, reason: q.id);
          // Money answers may be stated in prose in the last
          // step (60 dollars for $60), so compare with the
          // currency marks and commas removed from both sides.
          String plain(String s) =>
              s.replaceAll('\$', '').replaceAll(',', '');
          expect(
            plain(q.steps.last).contains(plain(q.answer)),
            isTrue,
            reason: '${q.id}: last step does not state the answer',
          );
          expect(q.hint, isNotEmpty, reason: q.id);
        }
      }
    });

    test('deep dive keys parse as grade and topic', () {
      for (final key in allDeepDives.keys) {
        final parts = key.split('|');
        expect(parts.length, 2, reason: key);
        final grade = int.tryParse(parts.first);
        expect(grade, isNotNull, reason: key);
        expect(grade, inInclusiveRange(1, 12), reason: key);
        expect(parts.last, isNotEmpty, reason: key);
      }
      for (final entry in allDeepDives.entries) {
        final grade = gradeFromNumber(int.parse(entry.key.split('|').first));
        expect(deepDiveFor(grade, entry.key.split('|').last), entry.value);
      }
    });

    test('scenario strings are collected for the no dash test', () {
      final strings = allScenarioStrings();
      expect(strings.length, greaterThan(allScenarioSets.length));
      for (final set in allScenarioSets) {
        expect(strings, contains(set.title));
        expect(strings, contains(set.story));
      }
    });
  });
}
