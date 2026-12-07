// All lessons, plus lookup by grade and topic.

import '../models.dart';
import 'grade_fills.dart';
import 'lessons1.dart';
import 'lessons10.dart';
import 'lessons11.dart';
import 'lessons12.dart';
import 'lessons2.dart';
import 'lessons3.dart';
import 'lessons4.dart';
import 'lessons5.dart';
import 'lessons6.dart';
import 'lessons7.dart';
import 'lessons8.dart';
import 'lessons9.dart';

List<Lesson> get allLessons => [
      ...grade1Lessons,
      ...grade2Lessons,
      ...grade3Lessons,
      ...grade4Lessons,
      ...grade5Lessons,
      ...grade6Lessons,
      ...grade7Lessons,
      ...grade8Lessons,
      ...grade9Lessons,
      ...grade10Lessons,
      ...grade11Lessons,
      ...grade12Lessons,
      ...fillLessons,
    ];

/// The lesson for a grade and topic, or null when there is none.
/// Topic names are unique within a grade.
Lesson? lessonFor(GradeLevel grade, String topic) {
  for (final lesson in allLessons) {
    if (lesson.grade == grade && lesson.topic == topic) return lesson;
  }
  return null;
}

/// Every user facing string in the lessons, for the no dash test.
List<String> allLessonStrings() {
  final out = <String>[];
  for (final lesson in allLessons) {
    out.add(lesson.topic);
    out.add(lesson.explanation);
  }
  return out;
}
