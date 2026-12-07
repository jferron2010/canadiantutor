// Scenario and deep dive registry: the four band lists and
// maps in one place, with lookups by grade and topic. The
// topic string, grade, and strand of a set match its lesson
// exactly, so a lookup by lesson identity always lines up.
// All user facing text avoids dashes, per the family rule.

import '../models.dart';
import 'deepdives_early.dart';
import 'deepdives_junior.dart';
import 'deepdives_middle.dart';
import 'deepdives_senior.dart';
import 'scenarios_early.dart';
import 'scenarios_junior.dart';
import 'scenarios_middle.dart';
import 'scenarios_senior.dart';

/// Every scenario set in every band, band order first.
List<ScenarioSet> get allScenarioSets => [
  ...earlyScenarios,
  ...middleScenarios,
  ...juniorScenarios,
  ...seniorScenarios,
];

/// The scenario set for one grade and topic, or null when
/// the topic has no set yet.
ScenarioSet? scenarioFor(GradeLevel grade, String topic) {
  for (final set in allScenarioSets) {
    if (set.grade == grade && set.topic == topic) return set;
  }
  return null;
}

/// Whether a scenario set is complete: every question in it
/// answered correctly at least once.
bool scenarioSetDone(ScenarioSet set, Set<String> correctIds) {
  return set.questions.isNotEmpty &&
      set.questions.every((q) => correctIds.contains(q.id));
}

/// Every deep dive text, keyed by grade number and topic.
Map<String, String> get allDeepDives => {
  ...earlyDeepDives,
  ...middleDeepDives,
  ...juniorDeepDives,
  ...seniorDeepDives,
};

/// The storage and lookup key for one topic's deep dive.
String deepDiveKey(GradeLevel grade, String topic) =>
    '${grade.number}|$topic';

/// The deep dive text for one grade and topic, or null when
/// the topic has no deep dive yet.
String? deepDiveFor(GradeLevel grade, String topic) {
  return allDeepDives[deepDiveKey(grade, topic)];
}

/// Every user facing string in the scenario sets, for the
/// no dash test.
List<String> allScenarioStrings() {
  final out = <String>[];
  for (final set in allScenarioSets) {
    out.add(set.title);
    out.add(set.story);
    for (final q in set.questions) {
      out.add(q.topic);
      out.add(q.question);
      out.add(q.answer);
      out.addAll(q.options);
      out.addAll(q.steps);
      out.add(q.hint);
    }
  }
  return out;
}

/// Every deep dive text, for the no dash test.
List<String> allDeepDiveStrings() {
  return allDeepDives.values.toList();
}
