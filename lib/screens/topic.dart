// The topic stage screen: every topic has five mandatory
// stages, shown in order with their done states. The lesson
// comes first, then a deep dive, a guided practice run, a
// standard practice run, and a real life scenario. A topic
// is complete only when all five stages are done.
// All user facing text avoids dashes, per the family rule.

import 'package:flutter/material.dart';

import '../animation/builders.dart';
import '../animation/player.dart';
import '../content/all.dart';
import '../encouragement/encouragement_store.dart';
import '../encouragement/encouragement_types.dart';
import '../encouragement/encouragement_view.dart';
import '../content/scenarios.dart';
import '../models.dart';
import '../services.dart';
import '../speech.dart';
import '../theme/game_theme.dart';
import 'lesson.dart';
import 'practice.dart';

const String topicCompleteText = 'Topic complete. Every stage is done.';
const String topicStagesIntro =
    'Finish all five stages to complete this topic.';
const String markAsReadLabel = 'Mark as read';
const String startQuestionsLabel = 'Start the questions';
const String noScenarioText = 'No scenario here yet.';
const String noDeepDiveText =
    'No deep dive text here yet. Watch this second way to solve the lesson example instead.';
const String deepDiveTitle = 'Deep dive';
const String scenarioTitle = 'Real life scenario';

/// Stage descriptions, one per stage, in stage order.
String topicStageDescription(TopicStage stage) {
  switch (stage) {
    case TopicStage.lesson:
      return 'Learn how this topic works.';
    case TopicStage.deepDive:
      return 'A second method and a deeper look.';
    case TopicStage.guided:
      return 'Five questions with the hint shown and steps to peek at.';
    case TopicStage.standardRun:
      return 'Ten questions. Get at least 8 right to finish this stage.';
    case TopicStage.scenario:
      return 'Use this skill in a real life story. Get every question right.';
  }
}

/// Every user facing string here, for the no dash test.
List<String> allTopicStageStrings() {
  return [
    topicCompleteText,
    topicStagesIntro,
    markAsReadLabel,
    startQuestionsLabel,
    noScenarioText,
    noDeepDiveText,
    deepDiveTitle,
    scenarioTitle,
    for (final stage in TopicStage.values) topicStageDescription(stage),
    for (final stage in TopicStage.values) stage.label,
  ];
}

class TopicScreen extends StatefulWidget {
  final Profile profile;
  final ProgressService progress;
  final Strand strand;
  final Lesson lesson;

  const TopicScreen({
    super.key,
    required this.profile,
    required this.progress,
    required this.strand,
    required this.lesson,
  });

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  Profile get _profile =>
      widget.profile.copyWith(grade: widget.lesson.grade);

  // Encouragement: a quiet line may greet the child on
  // arrival, and returning from a stage that just finished
  // can present a milestone naming the topic and strategy.
  EncouragementRunner? _encRunner;
  EncMoment? _encMoment;

  EncouragementRunner get _enc =>
      _encRunner ??= EncouragementRunner.forProfile(widget.progress);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final moment = _enc.arrival(EncPlace.topicArrival);
      if (moment != null) setState(() => _encMoment = moment);
    });
  }

  /// The strategy wording a finished stage is credited
  /// with, so milestone lines name the specific effort.
  String _stageStrategy(TopicStage stage) {
    switch (stage) {
      case TopicStage.lesson:
        return 'working through the lesson';
      case TopicStage.deepDive:
        return 'studying a second method';
      case TopicStage.guided:
        return 'using the guided practice support';
      case TopicStage.standardRun:
        return 'completing a full practice run';
      case TopicStage.scenario:
        return 'applying the skill in a real life story';
    }
  }

  Future<void> _openStage(TopicStage stage) async {
    final lesson = widget.lesson;
    final progress = widget.progress;
    final statesBefore = progress.topicStageStates(lesson.grade, lesson.topic);
    final completeBefore = progress.isTopicComplete(lesson.grade, lesson.topic);
    Widget? screen;
    switch (stage) {
      case TopicStage.lesson:
        screen = LessonScreen(
          profile: widget.profile,
          progress: progress,
          strand: widget.strand,
          lesson: lesson,
        );
      case TopicStage.deepDive:
        screen = DeepDiveScreen(progress: progress, lesson: lesson);
      case TopicStage.guided:
        screen = DrillScreen(
          profile: _profile,
          progress: progress,
          strand: widget.strand,
          topic: lesson.topic,
          guided: true,
          runLengthOverride: 5,
          onRunFinished: (correct, total) {
            progress.recordRunFinished(
              lesson.grade,
              lesson.topic,
              correct,
              total,
              guided: true,
            );
          },
        );
      case TopicStage.standardRun:
        screen = DrillScreen(
          profile: _profile,
          progress: progress,
          strand: widget.strand,
          topic: lesson.topic,
          onRunFinished: (correct, total) {
            progress.recordRunFinished(
              lesson.grade,
              lesson.topic,
              correct,
              total,
              guided: false,
            );
          },
        );
      case TopicStage.scenario:
        screen = ScenarioScreen(
          profile: _profile,
          progress: progress,
          strand: widget.strand,
          lesson: lesson,
        );
    }
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => screen!));
    if (!mounted) return;
    // Stage completion return: name the newly finished
    // stage, or the whole topic when this visit completed
    // it, in a milestone moment.
    EncMoment? moment;
    if (!completeBefore &&
        progress.isTopicComplete(lesson.grade, lesson.topic)) {
      moment = _enc.stageReturned(
        milestoneSubkind: 'topic',
        topic: lesson.topic,
        strategy: _stageStrategy(stage),
      );
    } else {
      final statesAfter = progress.topicStageStates(
        lesson.grade,
        lesson.topic,
      );
      for (final s in TopicStage.values) {
        if (statesBefore[s] == false && statesAfter[s] == true) {
          moment = _enc.stageReturned(
            milestoneSubkind: 'stage',
            topic: lesson.topic,
            strategy: _stageStrategy(s),
          );
          break;
        }
      }
    }
    setState(() {
      if (moment != null) _encMoment = moment;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final states = widget.progress.topicStageStates(lesson.grade, lesson.topic);
    final complete = widget.progress.isTopicComplete(
      lesson.grade,
      lesson.topic,
    );
    return Scaffold(
      appBar: AppBar(title: Text(lesson.topic)),
      body: AnimatedBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '${lesson.grade.label} • ${widget.strand.label}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              topicStagesIntro,
              style: TextStyle(color: GamePalette.textSecondary, fontSize: 15),
            ),
            if (_encMoment != null) ...[
              const SizedBox(height: 12),
              EncouragementView(
                key: ValueKey('enc-topic-${_encMoment!.line.id}'),
                moment: _encMoment!,
                sprite: widget.progress.companionSprite,
                onDismiss: () => setState(() => _encMoment = null),
                soundOn: _encRunner?.store.soundOn ?? false,
                speechSpeed: widget.progress.speechSpeed,
              ),
            ],
            if (complete) ...[
              const SizedBox(height: 12),
              const GameCard(
                accent: GamePalette.neonGreen,
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: GamePalette.neonGreen),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        topicCompleteText,
                        style: TextStyle(
                          color: GamePalette.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            for (var i = 0; i < TopicStage.values.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GameCard(
                  accent: states[TopicStage.values[i]]!
                      ? GamePalette.neonGreen
                      : GamePalette.neonCyan,
                  onTap: () => _openStage(TopicStage.values[i]),
                  child: Row(
                    children: [
                      Icon(
                        states[TopicStage.values[i]]!
                            ? Icons.check_circle
                            : Icons.circle_outlined,
                        size: 30,
                        color: states[TopicStage.values[i]]!
                            ? GamePalette.neonGreen
                            : GamePalette.textSecondary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Stage ${i + 1}: ${TopicStage.values[i].label}',
                              style: const TextStyle(
                                color: GamePalette.textPrimary,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              topicStageDescription(TopicStage.values[i]),
                              style: const TextStyle(
                                color: GamePalette.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: GamePalette.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The deep dive stage: the topic's deep dive text with a
/// completion button. When no text exists yet, the second
/// animated worked example from the lesson stands in and
/// the stage can still be completed.
class DeepDiveScreen extends StatelessWidget {
  final ProgressService progress;
  final Lesson lesson;

  const DeepDiveScreen({
    super.key,
    required this.progress,
    required this.lesson,
  });

  @override
  Widget build(BuildContext context) {
    final text = deepDiveFor(lesson.grade, lesson.topic);
    final example = lessonExample(lesson);
    return Scaffold(
      appBar: AppBar(title: const Text(deepDiveTitle)),
      body: AnimatedBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: SpeakButton(
                text: '${lesson.topic}. ${text ?? noDeepDiveText}',
                speed: progress.speechSpeed,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              lesson.topic,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (text != null)
              GameCard(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    color: GamePalette.textPrimary,
                    height: 1.4,
                  ),
                ),
              )
            else ...[
              const GameCard(
                child: Text(
                  noDeepDiveText,
                  style: TextStyle(
                    fontSize: 16,
                    color: GamePalette.textPrimary,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              WorkedExamplePlayer(
                example: buildSecondAnimation(example),
                question: example.question,
                title: 'Another way to solve it',
              ),
            ],
            const SizedBox(height: 24),
            GlowButton(
              onPressed: () async {
                await progress.recordStageDone(
                  lesson.grade,
                  lesson.topic,
                  TopicStage.deepDive,
                );
                if (context.mounted) Navigator.of(context).pop();
              },
              child: const Text(markAsReadLabel),
            ),
          ],
        ),
      ),
    );
  }
}

/// The scenario stage: the set's title and story, then its
/// questions in a drill run built from the set's own pool.
class ScenarioScreen extends StatelessWidget {
  final Profile profile;
  final ProgressService progress;
  final Strand strand;
  final Lesson lesson;

  const ScenarioScreen({
    super.key,
    required this.profile,
    required this.progress,
    required this.strand,
    required this.lesson,
  });

  @override
  Widget build(BuildContext context) {
    final set = scenarioFor(lesson.grade, lesson.topic);
    return Scaffold(
      appBar: AppBar(title: const Text(scenarioTitle)),
      body: AnimatedBackground(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (set == null)
              const GameCard(
                child: Text(
                  noScenarioText,
                  style: TextStyle(
                    fontSize: 16,
                    color: GamePalette.textPrimary,
                  ),
                ),
              )
            else ...[
              Align(
                alignment: Alignment.centerRight,
                child: SpeakButton(
                  text: '${set.title}. ${set.story}',
                  speed: progress.speechSpeed,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                set.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              GameCard(
                child: Text(
                  set.story,
                  style: const TextStyle(
                    fontSize: 16,
                    color: GamePalette.textPrimary,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              GlowButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => DrillScreen(
                      profile: profile,
                      progress: progress,
                      strand: strand,
                      topic: lesson.topic,
                      poolOverride: set.questions,
                      runLengthOverride: set.questions.length,
                    ),
                  ),
                ),
                child: const Text(startQuestionsLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
