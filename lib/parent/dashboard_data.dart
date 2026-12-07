// Dashboard data assembly for the parent zone. Pure reads
// over a child's ProgressService: nothing here writes to the
// child's progress.
//
// Sources, stated plainly so the numbers can be trusted:
// * Topics completed uses the engine topic stage API: a
//   topic counts only when all five stages are done, checked
//   with ProgressService.isTopicComplete against the grade
//   topic list from the lessons.
// * Accuracy comes from the per strand correct and total
//   counters in ProgressService.
// * Practice minutes are an ESTIMATE. The app counts how
//   many questions were answered on each day, and the
//   estimate allows 45 seconds per answered question. The
//   dashboard and the weekly report both label the number
//   as an estimate.
// * Struggle spots come from the stored attempted and
//   correct exercise id sets: a topic appears when at least
//   three of its questions were missed and not every
//   attempted question in it is correct yet.
// * Encouragement numbers come from existing progress data:
//   practice days, the best run, the comeback counter, and
//   the saved unfinished run. If the encouragement system
//   later persists its own stats, this is the place that
//   would read them; none are persisted yet.

import '../content/all.dart';
import '../content/lessons.dart';
import '../models.dart';
import '../services.dart';

/// Seconds allowed per answered question in the practice
/// time estimate.
const int estimateSecondsPerQuestion = 45;

class StrandAccuracy {
  final Strand strand;
  final int correct;
  final int total;

  const StrandAccuracy(this.strand, this.correct, this.total);

  double get fraction => total == 0 ? 0 : correct / total;
  int get percent => (fraction * 100).round();
}

class StruggleSpot {
  final GradeLevel grade;
  final String topic;
  final int attempted;
  final int correct;

  const StruggleSpot(this.grade, this.topic, this.attempted, this.correct);

  int get missed => attempted - correct;
}

class ChildDashboard {
  final String profileId;
  final String childName;
  final GradeLevel grade;
  final DateTime weekStart;

  final int topicsCompleted;
  final int topicsTotal;
  final List<StrandAccuracy> strandAccuracy;
  final int totalCorrect;
  final int totalAttempted;

  final int practiceDaysThisWeek;
  final int practiceDaysTotal;
  final int questionsThisWeek;

  /// Estimated practice minutes this week. Always labelled
  /// as an estimate wherever it is shown.
  final int estimatedMinutesThisWeek;

  final int dayStreak;
  final int bestRun;
  final int currentRun;

  final int spritesEarned;
  final String? mostRecentSpriteName;
  final int bossesBeaten;
  final Map<AgeBand, int> bossesBeatenByBand;

  final List<StruggleSpot> struggleSpots;

  /// Topic of a saved run the child left unfinished, or null.
  final String? unfinishedRunTopic;

  final int comebacks;

  /// Topics fully completed even though the child missed
  /// questions in them along the way.
  final int topicsPushedThrough;

  final int wordProblemsSolved;
  final int wordProblemsTotal;

  const ChildDashboard({
    required this.profileId,
    required this.childName,
    required this.grade,
    required this.weekStart,
    required this.topicsCompleted,
    required this.topicsTotal,
    required this.strandAccuracy,
    required this.totalCorrect,
    required this.totalAttempted,
    required this.practiceDaysThisWeek,
    required this.practiceDaysTotal,
    required this.questionsThisWeek,
    required this.estimatedMinutesThisWeek,
    required this.dayStreak,
    required this.bestRun,
    required this.currentRun,
    required this.spritesEarned,
    required this.mostRecentSpriteName,
    required this.bossesBeaten,
    required this.bossesBeatenByBand,
    required this.struggleSpots,
    required this.unfinishedRunTopic,
    required this.comebacks,
    required this.topicsPushedThrough,
    required this.wordProblemsSolved,
    required this.wordProblemsTotal,
  });

  double get overallFraction =>
      totalAttempted == 0 ? 0 : totalCorrect / totalAttempted;
  int get overallPercent => (overallFraction * 100).round();

  /// Sessions this week, counted as practice days this week.
  /// A day with any practice counts as one session day; the
  /// app does not record separate sittings within a day.
  int get sessionsThisWeek => practiceDaysThisWeek;

  List<String> get earlyQuitTopics =>
      unfinishedRunTopic == null ? const [] : [unfinishedRunTopic!];
}

/// The Monday that starts the week containing [day].
DateTime weekStartFor(DateTime day) {
  final date = DateTime(day.year, day.month, day.day);
  return date.subtract(Duration(days: date.weekday - DateTime.monday));
}

DateTime? _parseDayKey(String key) {
  final parts = key.split('-');
  if (parts.length != 3) return null;
  final year = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final day = int.tryParse(parts[2]);
  if (year == null || month == null || day == null) return null;
  return DateTime(year, month, day);
}

Map<String, MathExercise>? _exerciseByIdCache;

Map<String, MathExercise> get _exerciseById {
  return _exerciseByIdCache ??= {
    for (final e in allExercisesAnyProvince) e.id: e,
  };
}

/// Every topic in the child's grade, in lesson order.
List<String> gradeTopics(GradeLevel grade, {String provinceId = 'ontario'}) {
  final seen = <String>{};
  final out = <String>[];
  for (final lesson in allLessons) {
    if (lesson.grade != grade) continue;
    if (seen.add(lesson.topic)) out.add(lesson.topic);
  }
  if (out.isNotEmpty || provinceId == 'alberta') return out;
  return out;
}

/// Assemble the full dashboard for one child profile.
ChildDashboard buildDashboard({
  required String profileId,
  required ProgressService progress,
  DateTime? now,
}) {
  final clock = now ?? DateTime.now();
  final weekStart = weekStartFor(clock);
  final weekEnd = weekStart.add(const Duration(days: 7));
  bool inWeek(DateTime? day) =>
      day != null && !day.isBefore(weekStart) && day.isBefore(weekEnd);

  final profile = progress.profile;
  final grade = profile.grade;

  // Topics completed against the grade topic list, using
  // the topic stage API.
  final topics = gradeTopics(grade, provinceId: profile.provinceId);
  var completed = 0;
  for (final topic in topics) {
    if (progress.isTopicComplete(grade, topic)) completed++;
  }

  final strandAccuracy = [
    for (final strand in Strand.values)
      StrandAccuracy(
        strand,
        progress.correctFor(strand.key),
        progress.totalFor(strand.key),
      ),
  ];
  var totalCorrect = 0;
  var totalAttempted = 0;
  for (final row in strandAccuracy) {
    totalCorrect += row.correct;
    totalAttempted += row.total;
  }

  final practiceDays = progress.practiceDayKeys
      .map(_parseDayKey)
      .whereType<DateTime>()
      .toList();
  final daysThisWeek = practiceDays.where(inWeek).length;

  var questionsThisWeek = 0;
  for (final entry in progress.activityByDayEntries) {
    final parts = entry.split('|');
    if (parts.length != 2) continue;
    if (inWeek(_parseDayKey(parts[0]))) {
      questionsThisWeek += int.tryParse(parts[1]) ?? 0;
    }
  }
  final estimatedMinutes =
      (questionsThisWeek * estimateSecondsPerQuestion / 60).round();

  // Struggle spots and pushed through topics, grouped by
  // grade and topic from the stored id sets.
  final attemptedByTopic = <String, Set<String>>{};
  final correctByTopic = <String, Set<String>>{};
  final topicGrade = <String, GradeLevel>{};
  for (final id in progress.attemptedIdsSnapshot) {
    final exercise = _exerciseById[id];
    if (exercise == null) continue;
    final key = '${exercise.grade.number}|${exercise.topic}';
    attemptedByTopic.putIfAbsent(key, () => {}).add(id);
    topicGrade[key] = exercise.grade;
  }
  for (final id in progress.correctIdsSnapshot) {
    final exercise = _exerciseById[id];
    if (exercise == null) continue;
    final key = '${exercise.grade.number}|${exercise.topic}';
    correctByTopic.putIfAbsent(key, () => {}).add(id);
  }
  final struggles = <StruggleSpot>[];
  var pushedThrough = 0;
  attemptedByTopic.forEach((key, attempted) {
    final correct = correctByTopic[key]?.length ?? 0;
    final topic = key.split('|').skip(1).join('|');
    final missed = attempted.length - correct;
    if (missed >= 3 && correct < attempted.length) {
      struggles.add(
        StruggleSpot(topicGrade[key]!, topic, attempted.length, correct),
      );
    }
    final topicGradeLevel = topicGrade[key]!;
    if (missed > 0 && progress.isTopicComplete(topicGradeLevel, topic)) {
      pushedThrough++;
    }
  });
  struggles.sort((a, b) => b.missed.compareTo(a.missed));

  final wordProblems = progress.wordProblemProgress(grade);
  final snapshot = progress.runSnapshot;

  return ChildDashboard(
    profileId: profileId,
    childName: profile.name,
    grade: grade,
    weekStart: weekStart,
    topicsCompleted: completed,
    topicsTotal: topics.length,
    strandAccuracy: strandAccuracy,
    totalCorrect: totalCorrect,
    totalAttempted: totalAttempted,
    practiceDaysThisWeek: daysThisWeek,
    practiceDaysTotal: practiceDays.length,
    questionsThisWeek: questionsThisWeek,
    estimatedMinutesThisWeek: estimatedMinutes,
    dayStreak: progress.streakDays,
    bestRun: progress.bestRunCount,
    currentRun: progress.currentRunCount,
    spritesEarned: progress.unlockedCount,
    mostRecentSpriteName: progress.mostRecentUnlock?.name,
    bossesBeaten: progress.battleWins,
    bossesBeatenByBand: {
      for (final band in AgeBand.values)
        band: progress.battleWinsForBand(band),
    },
    struggleSpots: struggles,
    unfinishedRunTopic: snapshot?.displayTopic,
    comebacks: progress.comebacksCount,
    topicsPushedThrough: pushedThrough,
    wordProblemsSolved: wordProblems.solved,
    wordProblemsTotal: wordProblems.total,
  );
}
