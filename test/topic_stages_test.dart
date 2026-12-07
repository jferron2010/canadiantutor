// Phase 2 topic stage tests: stage recording, ordering
// independence, topic completion, the derived scenario
// stage, and band stats.

import 'package:canadian_tutor_app/content/scenarios.dart';
import 'package:canadian_tutor_app/models.dart';
import 'package:canadian_tutor_app/services.dart';
import 'package:canadian_tutor_app/sprites/accomplishments.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProgressService> freshProgress() async {
    SharedPreferences.setMockInitialValues({});
    final raw = await SharedPreferences.getInstance();
    return ProgressService(raw, keyPrefix: 'profile.test.');
  }

  group('topic stages', () {
    test('stages record independently of order', () async {
      final progress = await freshProgress();
      const grade = GradeLevel.five;
      const topic = 'Adding fractions';
      expect(progress.isStageDone(grade, topic, TopicStage.standardRun), isFalse);
      await progress.recordStageDone(grade, topic, TopicStage.standardRun);
      await progress.recordStageDone(grade, topic, TopicStage.deepDive);
      final states = progress.topicStageStates(grade, topic);
      expect(states[TopicStage.standardRun], isTrue);
      expect(states[TopicStage.deepDive], isTrue);
      expect(states[TopicStage.lesson], isFalse);
      expect(states[TopicStage.guided], isFalse);
      expect(progress.isTopicComplete(grade, topic), isFalse);
    });

    test('finishing a lesson marks the lesson stage', () async {
      final progress = await freshProgress();
      await progress.recordLessonFinished(GradeLevel.three, 'Counting');
      expect(
        progress.isStageDone(GradeLevel.three, 'Counting', TopicStage.lesson),
        isTrue,
      );
    });

    test('guided runs mark guided at any score, standard runs need 8', () async {
      final progress = await freshProgress();
      const grade = GradeLevel.six;
      const topic = 'Long division';
      await progress.recordRunFinished(grade, topic, 1, 5, guided: true);
      expect(progress.isStageDone(grade, topic, TopicStage.guided), isTrue);
      expect(
        progress.isStageDone(grade, topic, TopicStage.standardRun),
        isFalse,
      );
      await progress.recordRunFinished(grade, topic, 7, 10, guided: false);
      expect(
        progress.isStageDone(grade, topic, TopicStage.standardRun),
        isFalse,
      );
      await progress.recordRunFinished(grade, topic, 8, 10, guided: false);
      expect(
        progress.isStageDone(grade, topic, TopicStage.standardRun),
        isTrue,
      );
    });

    test('the scenario stage is derived from correct ids', () async {
      final progress = await freshProgress();
      expect(allScenarioSets, isNotEmpty);
      final set = allScenarioSets.first;
      expect(
        progress.isStageDone(set.grade, set.topic, TopicStage.scenario),
        isFalse,
      );
      for (final q in set.questions.take(4)) {
        await progress.recordOutcome(
          exercise: q,
          correct: true,
          comeback: false,
        );
      }
      expect(
        progress.isStageDone(set.grade, set.topic, TopicStage.scenario),
        isFalse,
      );
      await progress.recordOutcome(
        exercise: set.questions.last,
        correct: true,
        comeback: false,
      );
      expect(
        progress.isStageDone(set.grade, set.topic, TopicStage.scenario),
        isTrue,
      );
    });

    test('a topic completes only when all five stages are done', () async {
      final progress = await freshProgress();
      final set = allScenarioSets.first;
      for (final q in set.questions) {
        await progress.recordOutcome(
          exercise: q,
          correct: true,
          comeback: false,
        );
      }
      expect(progress.isTopicComplete(set.grade, set.topic), isFalse);
      await progress.recordLessonFinished(set.grade, set.topic);
      await progress.recordStageDone(
        set.grade,
        set.topic,
        TopicStage.deepDive,
      );
      await progress.recordRunFinished(
        set.grade,
        set.topic,
        5,
        5,
        guided: true,
      );
      expect(progress.isTopicComplete(set.grade, set.topic), isFalse);
      await progress.recordRunFinished(
        set.grade,
        set.topic,
        9,
        10,
        guided: false,
      );
      expect(progress.isTopicComplete(set.grade, set.topic), isTrue);
    });
  });

  group('band stats', () {
    MathExercise fake(String id, String topic) {
      return MathExercise(
        id: id,
        grade: GradeLevel.two,
        strand: Strand.number,
        kind: ExerciseKind.wordProblem,
        topic: topic,
        question: 'How many?',
        options: const [],
        answer: '4',
        answerValue: 4,
        steps: const ['The answer is 4.'],
        hint: 'Count up.',
      );
    }

    test('band counters read back with zero defaults', () {
      final stats = computeSpriteStats(
        totalCorrect: 0,
        correctIds: const {},
        attemptedIds: const {},
        bestRun: 0,
        comebacks: 0,
        lessonsFinished: 0,
        videoTopics: 0,
        practiceDays: 0,
        bandCorrectCounts: const {AgeBand.early: 7},
        bandBossWinCounts: const {AgeBand.senior: 2},
      );
      expect(stats.bandCorrectCount(AgeBand.early), 7);
      expect(stats.bandCorrectCount(AgeBand.middle), 0);
      expect(stats.bandBossWinCount(AgeBand.senior), 2);
      expect(stats.bandBossWinCount(AgeBand.junior), 0);
      expect(stats.scenariosDone, 0);
      expect(stats.topicsCompleted, 0);
    });

    test('scenario and topic completion count by band', () {
      final questions = [for (var i = 1; i <= 5; i++) fake('fake$i', 'Topic A')];
      final set = ScenarioSet(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Topic A',
        title: 'A Day Out',
        story: 'Sam counts shells at the beach.',
        questions: questions,
      );
      final stats = computeSpriteStats(
        totalCorrect: 5,
        correctIds: questions.map((q) => q.id).toSet(),
        attemptedIds: const {},
        bestRun: 0,
        comebacks: 0,
        lessonsFinished: 0,
        videoTopics: 0,
        practiceDays: 0,
        scenarioSets: [set],
        topicStageEntries: const {
          '2|Topic A|lesson',
          '2|Topic A|deepDive',
          '2|Topic A|guided',
          '2|Topic A|standardRun',
        },
      );
      expect(stats.scenariosDone, 1);
      expect(stats.bandScenarioCount(AgeBand.early), 1);
      expect(stats.bandScenarioCount(AgeBand.middle), 0);
      expect(stats.topicsCompleted, 1);
      expect(stats.bandTopicCount(AgeBand.early), 1);
    });

    test('an incomplete scenario set completes nothing', () {
      final questions = [for (var i = 1; i <= 5; i++) fake('part$i', 'Topic B')];
      final set = ScenarioSet(
        grade: GradeLevel.eleven,
        strand: Strand.number,
        topic: 'Topic B',
        title: 'Saving Up',
        story: 'Jo saves coins in a jar.',
        questions: questions,
      );
      final stats = computeSpriteStats(
        totalCorrect: 4,
        correctIds: questions.take(4).map((q) => q.id).toSet(),
        attemptedIds: const {},
        bestRun: 0,
        comebacks: 0,
        lessonsFinished: 0,
        videoTopics: 0,
        practiceDays: 0,
        scenarioSets: [set],
        topicStageEntries: const {
          '11|Topic B|lesson',
          '11|Topic B|deepDive',
          '11|Topic B|guided',
          '11|Topic B|standardRun',
        },
      );
      expect(stats.scenariosDone, 0);
      expect(stats.topicsCompleted, 0);
      expect(stats.bandTopicCount(AgeBand.senior), 0);
    });

    test('band correct counters increment by exercise grade band', () async {
      final progress = await freshProgress();
      final set = allScenarioSets.first;
      await progress.recordOutcome(
        exercise: set.questions.first,
        correct: true,
        comeback: false,
      );
      final band = bandForGrade(set.grade);
      expect(progress.bandCorrectFor(band), 1);
      expect(progress.spriteStats.bandCorrectCount(band), 1);
    });
  });
}
