// Accomplishments that earn sprites, and the stats they read.
//
// Stats come from stored progress: correct totals, the set of
// exercises answered correctly at least once, the set
// attempted, retry comebacks, the best run of correct answers
// in a row, lessons finished, video topics opened, and
// distinct practice days. A topic is mastered when every
// drill in it has been answered correctly at least once,
// first try or retry. Practice days only ever add up: missing
// a day never takes anything away.

import '../content/all.dart';
import '../content/scenarios.dart';
import '../models.dart';
import 'accomplishments_bands.dart';

/// Plain words explaining mastery, shown on the collection
/// screen.
const String masteryExplanation =
    'Master a topic by getting every question in it right.';

/// One accomplishment: what to do, and the same thing said in
/// the past tense for the moment it is earned.
class Accomplishment {
  final String id;

  /// Shown while the sprite is locked: what to do.
  final String hint;

  /// Shown when the sprite is earned.
  final String earnedText;

  final bool Function(SpriteStats stats) isEarned;

  const Accomplishment({
    required this.id,
    required this.hint,
    required this.earnedText,
    required this.isEarned,
  });
}

/// The numbers accomplishments read.
class SpriteStats {
  final int totalCorrect;
  final int bestRun;
  final int comebacks;
  final int masteredTopics;
  final bool masteredStrand;
  final bool masteredGrade;
  final bool masteredLongDivision;
  final bool masteredMult4;
  final bool attemptedFullTopic;
  final int wordProblemsSolved;
  final int lessonsFinished;
  final int videoTopics;
  final int practiceDays;
  final int battleWins;

  /// Per band counters, keyed by age band. A missing band
  /// counts as zero.
  final Map<AgeBand, int> bandCorrectCounts;
  final Map<AgeBand, int> bandBossWinCounts;
  final Map<AgeBand, int> bandMasteredCounts;
  final Map<AgeBand, int> bandScenarioCounts;
  final Map<AgeBand, int> bandTopicCounts;

  /// Scenario sets completed across every band.
  final int scenariosDone;

  /// Topics fully completed (all five stages) across every band.
  final int topicsCompleted;

  const SpriteStats({
    this.totalCorrect = 0,
    this.bestRun = 0,
    this.comebacks = 0,
    this.masteredTopics = 0,
    this.masteredStrand = false,
    this.masteredGrade = false,
    this.masteredLongDivision = false,
    this.masteredMult4 = false,
    this.attemptedFullTopic = false,
    this.wordProblemsSolved = 0,
    this.lessonsFinished = 0,
    this.videoTopics = 0,
    this.practiceDays = 0,
    this.battleWins = 0,
    this.bandCorrectCounts = const {},
    this.bandBossWinCounts = const {},
    this.bandMasteredCounts = const {},
    this.bandScenarioCounts = const {},
    this.bandTopicCounts = const {},
    this.scenariosDone = 0,
    this.topicsCompleted = 0,
  });

  int bandCorrectCount(AgeBand b) => bandCorrectCounts[b] ?? 0;
  int bandBossWinCount(AgeBand b) => bandBossWinCounts[b] ?? 0;
  int bandMasteredCount(AgeBand b) => bandMasteredCounts[b] ?? 0;
  int bandScenarioCount(AgeBand b) => bandScenarioCounts[b] ?? 0;
  int bandTopicCount(AgeBand b) => bandTopicCounts[b] ?? 0;
}

/// Topic identity for mastery: grade, strand, and topic name.
String topicMasteryKey(MathExercise e) =>
    '${e.grade.number}|${e.strand.key}|${e.topic}';

/// Build stats from stored progress sets and the content.
SpriteStats computeSpriteStats({
  required int totalCorrect,
  required Set<String> correctIds,
  required Set<String> attemptedIds,
  required int bestRun,
  required int comebacks,
  required int lessonsFinished,
  required int videoTopics,
  required int practiceDays,
  int battleWins = 0,
  List<MathExercise>? exercises,
  Map<AgeBand, int> bandCorrectCounts = const {},
  Map<AgeBand, int> bandBossWinCounts = const {},
  Set<String> topicStageEntries = const {},
  List<ScenarioSet>? scenarioSets,
}) {
  final all = exercises ?? allExercises;
  final byTopic = <String, List<String>>{};
  final topicGrade = <String, int>{};
  final topicStrand = <String, String>{};
  for (final e in all.where((e) => e.isDrill)) {
    final key = topicMasteryKey(e);
    byTopic.putIfAbsent(key, () => []).add(e.id);
    topicGrade[key] = e.grade.number;
    topicStrand[key] = '${e.grade.number}|${e.strand.key}';
  }
  final mastered = <String>{};
  var attemptedFullTopic = false;
  byTopic.forEach((key, ids) {
    if (ids.every(correctIds.contains)) mastered.add(key);
    if (ids.every(attemptedIds.contains)) attemptedFullTopic = true;
  });
  final strandTopics = <String, List<String>>{};
  topicStrand.forEach(
    (key, gradeStrand) =>
        strandTopics.putIfAbsent(gradeStrand, () => []).add(key),
  );
  final masteredStrand = strandTopics.values.any(
    (topics) => topics.every(mastered.contains),
  );
  final gradeTopics = <int, List<String>>{};
  topicGrade.forEach(
    (key, grade) => gradeTopics.putIfAbsent(grade, () => []).add(key),
  );
  final masteredGrade = gradeTopics.values.any(
    (topics) => topics.every(mastered.contains),
  );
  bool masteredNamed(int grade, String topic) {
    return mastered.any(
      (key) => key.startsWith('$grade|') && key.endsWith('|$topic'),
    );
  }

  final wordProblemsSolved = all
      .where((e) => !e.isDrill && correctIds.contains(e.id))
      .length;

  // Band mastery: count mastered topics by the band of the
  // grade in each topic mastery key.
  final bandMasteredCounts = <AgeBand, int>{};
  for (final key in mastered) {
    final gradeNumber = int.tryParse(key.split('|').first);
    if (gradeNumber == null) continue;
    final band = bandForGrade(gradeFromNumber(gradeNumber));
    bandMasteredCounts[band] = (bandMasteredCounts[band] ?? 0) + 1;
  }

  // Scenario completion is derived: a set is done when every
  // one of its questions has been answered correctly at least
  // once.
  final sets = scenarioSets ?? allScenarioSets;
  final bandScenarioCounts = <AgeBand, int>{};
  final scenarioDoneTopics = <String>{};
  var scenariosDone = 0;
  for (final set in sets) {
    if (set.questions.isEmpty) continue;
    if (!set.questions.every((q) => correctIds.contains(q.id))) continue;
    scenariosDone++;
    final band = bandForGrade(set.grade);
    bandScenarioCounts[band] = (bandScenarioCounts[band] ?? 0) + 1;
    scenarioDoneTopics.add('${set.grade.number}|${set.topic}');
  }

  // Topic completion: the four stored stages plus the derived
  // scenario stage, grouped by grade and topic from the stage
  // storage entries.
  final storedStages = <String, Set<String>>{};
  for (final entry in topicStageEntries) {
    final parts = entry.split('|');
    if (parts.length != 3) continue;
    storedStages
        .putIfAbsent('${parts[0]}|${parts[1]}', () => {})
        .add(parts[2]);
  }
  const storedStageKeys = {'lesson', 'deepDive', 'guided', 'standardRun'};
  final bandTopicCounts = <AgeBand, int>{};
  var topicsCompleted = 0;
  storedStages.forEach((topicKey, stages) {
    if (!stages.containsAll(storedStageKeys)) return;
    if (!scenarioDoneTopics.contains(topicKey)) return;
    topicsCompleted++;
    final gradeNumber = int.tryParse(topicKey.split('|').first);
    if (gradeNumber == null) return;
    final band = bandForGrade(gradeFromNumber(gradeNumber));
    bandTopicCounts[band] = (bandTopicCounts[band] ?? 0) + 1;
  });

  return SpriteStats(
    totalCorrect: totalCorrect,
    bestRun: bestRun,
    comebacks: comebacks,
    masteredTopics: mastered.length,
    masteredStrand: masteredStrand,
    masteredGrade: masteredGrade,
    masteredLongDivision: masteredNamed(6, 'Long division'),
    masteredMult4: masteredNamed(7, 'Multiplying 4 digit numbers'),
    attemptedFullTopic: attemptedFullTopic,
    wordProblemsSolved: wordProblemsSolved,
    lessonsFinished: lessonsFinished,
    videoTopics: videoTopics,
    practiceDays: practiceDays,
    battleWins: battleWins,
    bandCorrectCounts: bandCorrectCounts,
    bandBossWinCounts: bandBossWinCounts,
    bandMasteredCounts: bandMasteredCounts,
    bandScenarioCounts: bandScenarioCounts,
    bandTopicCounts: bandTopicCounts,
    scenariosDone: scenariosDone,
    topicsCompleted: topicsCompleted,
  );
}

/// Every accomplishment, in catalog order. Each one earns
/// exactly one sprite.
final List<Accomplishment> accomplishments = [
  // Common
  Accomplishment(
    id: 'firstCorrect',
    hint: 'Answer your first question correctly.',
    earnedText: 'You answered your first question correctly.',
    isEarned: (s) => s.totalCorrect >= 1,
  ),
  Accomplishment(
    id: 'firstLesson',
    hint: 'Finish your first lesson.',
    earnedText: 'You finished your first lesson.',
    isEarned: (s) => s.lessonsFinished >= 1,
  ),
  Accomplishment(
    id: 'correct10',
    hint: 'Answer 10 questions correctly.',
    earnedText: 'You answered 10 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 10,
  ),
  Accomplishment(
    id: 'run3',
    hint: 'Answer 3 questions correctly in a row.',
    earnedText: 'You answered 3 questions correctly in a row.',
    isEarned: (s) => s.bestRun >= 3,
  ),
  Accomplishment(
    id: 'firstWordProblem',
    hint: 'Solve your first word problem.',
    earnedText: 'You solved your first word problem.',
    isEarned: (s) => s.wordProblemsSolved >= 1,
  ),
  Accomplishment(
    id: 'firstVideo',
    hint: 'Open a video help screen.',
    earnedText: 'You opened a video help screen.',
    isEarned: (s) => s.videoTopics >= 1,
  ),
  Accomplishment(
    id: 'firstComeback',
    hint: 'Get a question right on your retry.',
    earnedText: 'You got a question right on your retry.',
    isEarned: (s) => s.comebacks >= 1,
  ),
  Accomplishment(
    id: 'attemptTopic',
    hint: 'Try every question in one topic.',
    earnedText: 'You tried every question in one topic.',
    isEarned: (s) => s.attemptedFullTopic,
  ),
  // Rare
  Accomplishment(
    id: 'correct50',
    hint: 'Answer 50 questions correctly.',
    earnedText: 'You answered 50 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 50,
  ),
  Accomplishment(
    id: 'run5',
    hint: 'Answer 5 questions correctly in a row.',
    earnedText: 'You answered 5 questions correctly in a row.',
    isEarned: (s) => s.bestRun >= 5,
  ),
  Accomplishment(
    id: 'master1',
    hint: 'Master your first topic.',
    earnedText: 'You mastered your first topic.',
    isEarned: (s) => s.masteredTopics >= 1,
  ),
  Accomplishment(
    id: 'master3',
    hint: 'Master 3 topics.',
    earnedText: 'You mastered 3 topics.',
    isEarned: (s) => s.masteredTopics >= 3,
  ),
  Accomplishment(
    id: 'word6',
    hint: 'Solve 6 word problems.',
    earnedText: 'You solved 6 word problems.',
    isEarned: (s) => s.wordProblemsSolved >= 6,
  ),
  Accomplishment(
    id: 'comebacks5',
    hint: 'Get 5 questions right on your retry.',
    earnedText: 'You got 5 questions right on your retry.',
    isEarned: (s) => s.comebacks >= 5,
  ),
  Accomplishment(
    id: 'days3',
    hint: 'Practise on 3 different days.',
    earnedText: 'You practised on 3 different days.',
    isEarned: (s) => s.practiceDays >= 3,
  ),
  Accomplishment(
    id: 'videos3',
    hint: 'Open videos in 3 different topics.',
    earnedText: 'You opened videos in 3 different topics.',
    isEarned: (s) => s.videoTopics >= 3,
  ),
  // Epic
  Accomplishment(
    id: 'correct150',
    hint: 'Answer 150 questions correctly.',
    earnedText: 'You answered 150 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 150,
  ),
  Accomplishment(
    id: 'run10',
    hint: 'Answer 10 questions correctly in a row.',
    earnedText: 'You answered 10 questions correctly in a row.',
    isEarned: (s) => s.bestRun >= 10,
  ),
  Accomplishment(
    id: 'master8',
    hint: 'Master 8 topics.',
    earnedText: 'You mastered 8 topics.',
    isEarned: (s) => s.masteredTopics >= 8,
  ),
  Accomplishment(
    id: 'masterStrand',
    hint: 'Master every topic in one strand.',
    earnedText: 'You mastered every topic in one strand.',
    isEarned: (s) => s.masteredStrand,
  ),
  Accomplishment(
    id: 'word12',
    hint: 'Solve 12 word problems.',
    earnedText: 'You solved 12 word problems.',
    isEarned: (s) => s.wordProblemsSolved >= 12,
  ),
  Accomplishment(
    id: 'masterLongDivision',
    hint: 'Master Long division.',
    earnedText: 'You mastered Long division.',
    isEarned: (s) => s.masteredLongDivision,
  ),
  Accomplishment(
    id: 'masterMult4',
    hint: 'Master Multiplying 4 digit numbers.',
    earnedText: 'You mastered Multiplying 4 digit numbers.',
    isEarned: (s) => s.masteredMult4,
  ),
  // Legendary
  Accomplishment(
    id: 'correct300',
    hint: 'Answer 300 questions correctly.',
    earnedText: 'You answered 300 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 300,
  ),
  Accomplishment(
    id: 'master15',
    hint: 'Master 15 topics.',
    earnedText: 'You mastered 15 topics.',
    isEarned: (s) => s.masteredTopics >= 15,
  ),
  Accomplishment(
    id: 'masterGrade',
    hint: 'Master every topic in one grade.',
    earnedText: 'You mastered every topic in one grade.',
    isEarned: (s) => s.masteredGrade,
  ),
  Accomplishment(
    id: 'word24',
    hint: 'Solve all 24 word problems.',
    earnedText: 'You solved all 24 word problems.',
    isEarned: (s) => s.wordProblemsSolved >= 24,
  ),
  Accomplishment(
    id: 'days10',
    hint: 'Practise on 10 different days.',
    earnedText: 'You practised on 10 different days.',
    isEarned: (s) => s.practiceDays >= 10,
  ),

  // Extended runway
  Accomplishment(
    id: 'master5',
    hint: 'Master 5 topics.',
    earnedText: 'You mastered 5 topics.',
    isEarned: (s) => s.masteredTopics >= 5,
  ),
  Accomplishment(
    id: 'days14',
    hint: 'Practise on 14 different days.',
    earnedText: 'You practised on 14 different days.',
    isEarned: (s) => s.practiceDays >= 14,
  ),
  Accomplishment(
    id: 'bossWin3',
    hint: 'Beat 3 bosses.',
    earnedText: 'You beat 3 bosses.',
    isEarned: (s) => s.battleWins >= 3,
  ),
  Accomplishment(
    id: 'correct400',
    hint: 'Answer 400 questions correctly.',
    earnedText: 'You answered 400 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 400,
  ),
  Accomplishment(
    id: 'master10',
    hint: 'Master 10 topics.',
    earnedText: 'You mastered 10 topics.',
    isEarned: (s) => s.masteredTopics >= 10,
  ),
  Accomplishment(
    id: 'bossWin5',
    hint: 'Beat 5 bosses.',
    earnedText: 'You beat 5 bosses.',
    isEarned: (s) => s.battleWins >= 5,
  ),
  Accomplishment(
    id: 'run15',
    hint: 'Answer 15 questions correctly in a row.',
    earnedText: 'You answered 15 questions correctly in a row.',
    isEarned: (s) => s.bestRun >= 15,
  ),
  Accomplishment(
    id: 'correct500',
    hint: 'Answer 500 questions correctly.',
    earnedText: 'You answered 500 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 500,
  ),
  Accomplishment(
    id: 'correct750',
    hint: 'Answer 750 questions correctly.',
    earnedText: 'You answered 750 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 750,
  ),
  Accomplishment(
    id: 'days30',
    hint: 'Practise on 30 different days.',
    earnedText: 'You practised on 30 different days.',
    isEarned: (s) => s.practiceDays >= 30,
  ),
  Accomplishment(
    id: 'correct1000',
    hint: 'Answer 1000 questions correctly.',
    earnedText: 'You answered 1000 questions correctly.',
    isEarned: (s) => s.totalCorrect >= 1000,
  ),
  Accomplishment(
    id: 'bossWin8',
    hint: 'Beat 8 bosses.',
    earnedText: 'You beat 8 bosses.',
    isEarned: (s) => s.battleWins >= 8,
  ),
];

/// Every accomplishment: the original list first, in its
/// original order, then the band accomplishments, then the
/// extended core accomplishments.
List<Accomplishment> get allAccomplishments => [
  ...accomplishments,
  ...bandAccomplishments,
  ...extendedAccomplishments,
];

Accomplishment accomplishmentById(String id) =>
    allAccomplishments.firstWhere((a) => a.id == id);

/// Ids of every accomplishment the stats have earned.
List<String> earnedAccomplishmentIds(SpriteStats stats) {
  return [
    for (final a in allAccomplishments)
      if (a.isEarned(stats)) a.id,
  ];
}

/// Every user facing string here, for the no dash test.
List<String> allAccomplishmentStrings() {
  final out = <String>[masteryExplanation];
  for (final a in allAccomplishments) {
    out.add(a.hint);
    out.add(a.earnedText);
  }
  return out;
}
