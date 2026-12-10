// All exercises in one place, plus every user facing string
// for the no dash test. Ontario is the full pack, grades 1 to
// 12. Alberta is a separate sample pack: it never mixes into
// Ontario pools, and the province aware lookups below pick
// the right list from the profile.

import '../animation/builders.dart';
import '../models.dart';
import 'alberta.dart';
import 'drills5.dart';
import 'grade5_more.dart';
import 'drills6.dart';
import 'grade6_more.dart';
import 'drills7.dart';
import 'grade7_more.dart';
import 'grade1.dart';
import 'grade1_more.dart';
import 'grade10.dart';
import 'grade10_more.dart';
import 'grade11.dart';
import 'grade11_more.dart';
import 'grade12.dart';
import 'grade12_more.dart';
import 'grade2.dart';
import 'grade2_more.dart';
import 'grade3.dart';
import 'grade3_more.dart';
import 'grade4.dart';
import 'grade4_more.dart';
import 'grade8.dart';
import 'grade8_more.dart';
import 'grade9.dart';
import 'grade9_more.dart';
import 'grade_fills.dart';
import 'diverse_a.dart';
import 'diverse_b.dart';
import 'diverse_c.dart';
import 'lessons.dart';
import 'scenarios.dart';
import 'videos.dart';
import 'word_extra_a.dart';
import 'word_extra_b.dart';
import 'word_extra_c.dart';
import 'word_problems.dart';

/// Ontario exercises only: every grade, drills and word
/// problems. This stays the default pool for lookups, search,
/// and sprite logic, exactly as before the province packs.
List<MathExercise> get allExercises => [
      ...grade1Drills,
      ...grade1MoreDrills,
      ...grade1WordProblems,
      ...grade2Drills,
      ...grade2MoreDrills,
      ...grade2WordProblems,
      ...grade3Drills,
      ...grade3MoreDrills,
      ...grade3WordProblems,
      ...grade4Drills,
      ...grade4MoreDrills,
      ...grade4WordProblems,
      ...grade5Drills,
      ...grade5MoreDrills,
      ...grade6Drills,
      ...grade6MoreDrills,
      ...grade7Drills,
      ...grade7MoreDrills,
      ...grade8Drills,
      ...grade8MoreDrills,
      ...grade8WordProblems,
      ...grade9Drills,
      ...grade9MoreDrills,
      ...grade9WordProblems,
      ...grade10Drills,
      ...grade10MoreDrills,
      ...grade10WordProblems,
      ...grade11Drills,
      ...grade11MoreDrills,
      ...grade11WordProblems,
      ...grade12Drills,
      ...grade12MoreDrills,
      ...grade12WordProblems,
      ...grade10FillDrills,
      ...grade11FillDrills,
      ...grade12FillDrills,
      ...wordProblems,
      ...diverseADrills,
      ...diverseBDrills,
      ...diverseCDrills,
      ...wordProblemsExtraA,
      ...wordProblemsExtraB,
      ...wordProblemsExtraC,
    ];

/// Every exercise in every shipped pack, for id lookups when
/// restoring a saved run from any province.
List<MathExercise> get allExercisesAnyProvince => [
      ...allExercises,
      ...albertaExercises,
    ];

List<MathExercise> _poolFor(String provinceId) =>
    provinceId == 'alberta' ? albertaExercises : allExercises;

List<MathExercise> exercisesFor(
  GradeLevel grade,
  Strand strand, {
  String provinceId = 'ontario',
}) {
  return _poolFor(provinceId)
      .where((e) => e.grade == grade && e.strand == strand)
      .toList();
}

List<MathExercise> wordProblemsFor(
  GradeLevel grade, {
  String provinceId = 'ontario',
}) {
  return _poolFor(provinceId)
      .where((e) => e.grade == grade && !e.isDrill)
      .toList();
}

/// Topics for a grade and strand, in first appearance order, with
/// the number of drills in each, for the topic picker.
List<({String topic, int count})> topicsFor(
  GradeLevel grade,
  Strand strand, {
  String provinceId = 'ontario',
}) {
  final seen = <String, int>{};
  final order = <String>[];
  for (final e in exercisesFor(
    grade,
    strand,
    provinceId: provinceId,
  ).where((e) => e.isDrill)) {
    if (seen.containsKey(e.topic)) {
      seen[e.topic] = seen[e.topic]! + 1;
    } else {
      seen[e.topic] = 1;
      order.add(e.topic);
    }
  }
  return [for (final t in order) (topic: t, count: seen[t]!)];
}

/// The worked example for a lesson: the first drill of its topic.
/// Its steps come from the same builders as the drills, so the
/// working is always correct.
MathExercise lessonExample(Lesson lesson) {
  return allExercises.firstWhere(
    (e) =>
        e.isDrill && e.grade == lesson.grade && e.topic == lesson.topic,
  );
}

/// Every user facing string in the content, for the no dash test.
List<String> allContentStrings() {
  final out = <String>[];
  for (final e in allExercisesAnyProvince) {
    out.add(e.topic);
    out.add(e.question);
    out.add(e.answer);
    out.addAll(e.options);
    out.addAll(e.steps);
    out.add(e.hint);
  }
  out.addAll(allLessonStrings());
  out.addAll(allScenarioStrings());
  out.addAll(allDeepDiveStrings());
  out.addAll(allAnimationStrings(allLessons, lessonExample));
  out.addAll(allVideoStrings());
  return out;
}
