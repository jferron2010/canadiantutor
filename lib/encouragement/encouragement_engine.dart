// The encouragement engine: a pure, testable decider. It
// consumes the events the game already tracks and decides
// whether a moment fires, of which kind, and at which
// escalation level. It holds no Flutter state and does no
// storage itself: the caller passes in the set of recently
// used line ids and persists the set the engine returns.
//
// Trigger rules
//   Struggle: 2 wrong in a row fires level 1 (normalization).
//   A third wrong in the same run fires level 2 (a strategy
//   nudge). A fourth fires level 3, a real choice among a
//   guided walkthrough, an easier practice set, and a break,
//   with no progress lost whichever is chosen. Each level
//   fires at most once per wrong streak episode.
//   Heater: correct streaks fire at 3 (tier 1, spark), 5
//   (tier 2, named heater), and 8 (tier 3, full applause).
//   Personal best: the moment a run streak passes the stored
//   best streak, a personal best moment fires instead of any
//   heater moment on that question, once per streak.
//   Milestones: stage completions, topic completions, boss
//   wins and losses, and sprite earns fire lines whose
//   templates name the specific topic, boss, sprite, streak,
//   or strategy through slots.
//   Quiet: rare lines that only ever fire at natural pauses
//   (run summary, topic screen arrival, home arrival), gated
//   by a probability roll, and never mid run.
//
// Hard rules
//   Per session caps per kind (see EncouragementConfig).
//   No two moments back to back: after a moment, at least
//   cooldownQuestions further questions must pass before a
//   new moment series can start, and at most one moment may
//   fire at any single pause. Escalating the SAME series
//   (a struggle ladder climbing, a heater tier rising) is
//   one continuing series, not a back to back moment, so it
//   may follow at the next threshold.
//   No line repeats while its id sits in the recently used
//   set the caller persists across sessions.
//   Moments are only produced for delivery between questions
//   or at pauses; question events never produce quiet lines
//   and milestone events are ignored between questions.

import 'dart:math';

import '../models.dart';
import 'encouragement_types.dart';
import 'lines.dart';

/// Tunable limits for the engine.
class EncouragementConfig {
  /// Maximum moments of each kind in one session.
  final Map<EncKind, int> sessionCaps;

  /// Maximum moments of any kind in one session.
  final int totalCap;

  /// Questions that must pass after a moment before a new
  /// moment series may start.
  final int cooldownQuestions;

  /// Sessions a used line id stays in the no repeat window.
  /// The store enforces the window; the engine only reads
  /// and returns the used set.
  final int noRepeatSessions;

  /// Probability that an eligible pause produces a quiet
  /// line. Quiet lines are meant to be rare.
  final double quietChance;

  /// Minimum questions answered in the session before a
  /// quiet line may fire, so quiet lines reward real work.
  final int quietMinQuestions;

  const EncouragementConfig({
    this.sessionCaps = const {
      EncKind.struggle: 3,
      EncKind.heater: 3,
      EncKind.personalBest: 2,
      EncKind.milestone: 6,
      EncKind.quiet: 2,
    },
    this.totalCap = 14,
    this.cooldownQuestions = 2,
    this.noRepeatSessions = 3,
    this.quietChance = 0.35,
    this.quietMinQuestions = 4,
  });

  int capFor(EncKind kind) => sessionCaps[kind] ?? 3;
}

/// One event the game tracks, fed to the engine.
class EncEvent {
  final EncPlace place;

  /// For question events: whether the answer was correct.
  final bool? correct;

  /// Milestone flavour for milestone events: stage, topic,
  /// bossWin, bossLoss, or sprite.
  final String milestoneSubkind;

  final String? topic;
  final String? bossName;
  final String? spriteName;

  /// The strategy the child used, for milestone slots, such
  /// as 'checking the worked steps'.
  final String? strategy;

  /// Current best streak context for milestone slots.
  final int streak;

  const EncEvent._({
    required this.place,
    this.correct,
    this.milestoneSubkind = '',
    this.topic,
    this.bossName,
    this.spriteName,
    this.strategy,
    this.streak = 0,
  });

  /// One resolved question, delivered between questions.
  factory EncEvent.question({
    required bool correct,
    String? topic,
    String? strategy,
  }) => EncEvent._(
    place: EncPlace.betweenQuestions,
    correct: correct,
    topic: topic,
    strategy: strategy,
  );

  /// A run reached its summary screen. When [milestoneSubkind]
  /// names a stage or topic completion, that milestone fires;
  /// otherwise the summary is a quiet line opportunity.
  factory EncEvent.runFinished({
    String milestoneSubkind = '',
    String? topic,
    String? strategy,
    int streak = 0,
  }) => EncEvent._(
    place: EncPlace.runSummary,
    milestoneSubkind: milestoneSubkind,
    topic: topic,
    strategy: strategy,
    streak: streak,
  );

  /// Arrival at a natural pause screen: a quiet opportunity.
  factory EncEvent.arrival(EncPlace place) {
    assert(
      place == EncPlace.topicArrival || place == EncPlace.homeArrival,
    );
    return EncEvent._(place: place);
  }

  /// A stage or topic completion, reported when the child
  /// returns to the topic screen.
  factory EncEvent.stageReturned({
    required String milestoneSubkind,
    required String topic,
    String? strategy,
    int streak = 0,
  }) => EncEvent._(
    place: EncPlace.topicArrival,
    milestoneSubkind: milestoneSubkind,
    topic: topic,
    strategy: strategy,
    streak: streak,
  );

  /// A boss battle ended, reported on the battle summary.
  factory EncEvent.bossResult({
    required bool won,
    required String bossName,
    String? topic,
    String? strategy,
    int streak = 0,
  }) => EncEvent._(
    place: EncPlace.battleSummary,
    milestoneSubkind: won ? 'bossWin' : 'bossLoss',
    bossName: bossName,
    topic: topic,
    strategy: strategy,
    streak: streak,
  );

  /// A sprite was earned, reported at a summary point.
  factory EncEvent.spriteEarned({
    required String spriteName,
    required EncPlace place,
    String? topic,
    String? strategy,
    int streak = 0,
  }) => EncEvent._(
    place: place,
    milestoneSubkind: 'sprite',
    spriteName: spriteName,
    topic: topic,
    strategy: strategy,
    streak: streak,
  );
}

/// The pure encouragement decider for one child and session.
class EncouragementEngine {
  final AgeBand band;
  final String themeId;
  final EncouragementConfig config;
  final double Function() _roll;
  final Set<String> _usedLineIds;

  int _correctStreak = 0;
  int _wrongStreak = 0;
  int _questionsAnswered = 0;
  int _questionsSinceLastMoment = 1 << 30;
  int _bestStreak;

  /// The stored best streak captured when the session began.
  /// Personal best moments compare against this, never
  /// against the streak growing inside the current run. It
  /// rises to a new record once one is celebrated, so a
  /// later streak must beat the new record to fire again.
  int _personalBestThreshold;
  bool _personalBestFiredThisStreak = false;
  final Set<int> _struggleLevelsThisEpisode = {};
  final Set<int> _heaterTiersThisStreak = {};
  EncKind? _lastKind;
  int _lastLevel = 0;
  bool _momentAtThisPause = false;
  final Map<EncKind, int> _shown = {};

  EncouragementEngine({
    required this.band,
    required this.themeId,
    Set<String> recentlyUsedLineIds = const {},
    int knownBestStreak = 0,
    this.config = const EncouragementConfig(),
    double Function()? roll,
    Random? random,
  }) : _usedLineIds = {...recentlyUsedLineIds},
       _bestStreak = knownBestStreak,
       _personalBestThreshold = knownBestStreak,
       _roll = roll ?? (random ?? Random()).nextDouble;

  /// Line ids used so far, including everything passed in.
  /// The caller persists this set across sessions.
  Set<String> get usedLineIds => {..._usedLineIds};

  /// Moments shown this session, per kind.
  Map<EncKind, int> get shownCounts => {..._shown};

  int get totalShown => _shown.values.fold(0, (a, b) => a + b);
  int get correctStreak => _correctStreak;
  int get wrongStreak => _wrongStreak;
  int get questionsAnswered => _questionsAnswered;
  int get bestStreak => _bestStreak;

  /// Feed one event. Returns the moment to show, or null.
  EncMoment? handle(EncEvent event) {
    if (event.correct != null) return _handleQuestion(event);
    return _handlePause(event);
  }

  EncMoment? _handleQuestion(EncEvent event) {
    _momentAtThisPause = false;
    _questionsAnswered++;
    _questionsSinceLastMoment++;
    final correct = event.correct!;
    if (correct) {
      _correctStreak++;
      _wrongStreak = 0;
      _struggleLevelsThisEpisode.clear();
    } else {
      _wrongStreak++;
      _correctStreak = 0;
      _heaterTiersThisStreak.clear();
      _personalBestFiredThisStreak = false;
    }

    // Personal best first: passing the stored best replaces
    // any heater moment on this question.
    if (correct &&
        _personalBestThreshold > 0 &&
        _correctStreak > _personalBestThreshold &&
        !_personalBestFiredThisStreak) {
      final moment = _tryFire(
        kind: EncKind.personalBest,
        level: 0,
        place: event.place,
        slots: _slots(event, streak: _correctStreak),
        sameSeries: false,
      );
      if (moment != null) {
        _personalBestFiredThisStreak = true;
        _personalBestThreshold = _correctStreak;
        _bestStreak = _correctStreak;
        return moment;
      }
    }
    if (correct && _correctStreak > _bestStreak) {
      _bestStreak = _correctStreak;
    }

    if (!correct) {
      final level = _wrongStreak >= 4
          ? 3
          : _wrongStreak == 3
          ? 2
          : _wrongStreak == 2
          ? 1
          : 0;
      if (level > 0 && !_struggleLevelsThisEpisode.contains(level)) {
        final moment = _tryFire(
          kind: EncKind.struggle,
          level: level,
          place: event.place,
          slots: _slots(event, streak: _correctStreak),
          sameSeries:
              _lastKind == EncKind.struggle && level > _lastLevel,
        );
        if (moment != null) {
          _struggleLevelsThisEpisode.add(level);
          return moment;
        }
      }
      return null;
    }

    final tier = _correctStreak == 3
        ? 1
        : _correctStreak == 5
        ? 2
        : _correctStreak == 8
        ? 3
        : 0;
    if (tier > 0 && !_heaterTiersThisStreak.contains(tier)) {
      final moment = _tryFire(
        kind: EncKind.heater,
        level: tier,
        place: event.place,
        slots: _slots(event, streak: _correctStreak),
        sameSeries: _lastKind == EncKind.heater && tier > _lastLevel,
      );
      if (moment != null) {
        _heaterTiersThisStreak.add(tier);
        return moment;
      }
    }
    return null;
  }

  EncMoment? _handlePause(EncEvent event) {
    // A new pause begins when the previous pause produced no
    // pending state; one moment per pause, always.
    if (event.milestoneSubkind.isNotEmpty) {
      if (event.place == EncPlace.betweenQuestions) return null;
      return _tryFire(
        kind: EncKind.milestone,
        level: 0,
        place: event.place,
        slots: _slots(event, streak: event.streak),
        sameSeries: false,
        subkind: event.milestoneSubkind,
        atPause: true,
      );
    }
    // Quiet opportunity at a natural pause only.
    final quietPlace =
        event.place == EncPlace.runSummary ||
        event.place == EncPlace.topicArrival ||
        event.place == EncPlace.homeArrival;
    if (!quietPlace) return null;
    if (_questionsAnswered < config.quietMinQuestions) return null;
    if (_roll() >= config.quietChance) return null;
    return _tryFire(
      kind: EncKind.quiet,
      level: 0,
      place: event.place,
      slots: _slots(event, streak: _correctStreak),
      sameSeries: false,
      atPause: true,
    );
  }

  Map<String, String> _slots(EncEvent event, {required int streak}) {
    return {
      'topic': event.topic ?? 'this topic',
      'streak': '$streak',
      'boss': event.bossName ?? 'the boss',
      'strategy': event.strategy ?? 'sticking with each step',
      'sprite': event.spriteName ?? 'a new sprite',
    };
  }

  EncMoment? _tryFire({
    required EncKind kind,
    required int level,
    required EncPlace place,
    required Map<String, String> slots,
    required bool sameSeries,
    String subkind = '',
    bool atPause = false,
  }) {
    if (atPause && _momentAtThisPause) return null;
    if ((_shown[kind] ?? 0) >= config.capFor(kind)) return null;
    if (totalShown >= config.totalCap) return null;
    // Pause moments are separated from run moments by a
    // screen change, so the question cooldown does not apply
    // to them; the one moment per pause rule above does.
    if (!atPause &&
        !sameSeries &&
        _lastKind != null &&
        _questionsSinceLastMoment < config.cooldownQuestions) {
      return null;
    }
    final pool = encPool(
      band: band,
      kind: kind,
      level: level,
      themeId: themeId,
      subkind: subkind,
    );
    EncLine? chosen;
    for (final line in pool) {
      if (!_usedLineIds.contains(line.id)) {
        chosen = line;
        break;
      }
    }
    if (chosen == null) return null;
    _usedLineIds.add(chosen.id);
    _shown[kind] = (_shown[kind] ?? 0) + 1;
    _lastKind = kind;
    _lastLevel = level;
    _questionsSinceLastMoment = 0;
    if (atPause) _momentAtThisPause = true;
    return EncMoment(
      kind: kind,
      level: level,
      line: chosen,
      text: chosen.render(slots),
      place: place,
    );
  }

  /// A fresh pause begins: call when the child arrives at a
  /// new screen or starts answering again after a summary.
  void beginPause() {
    _momentAtThisPause = false;
  }

  /// Credit work done before this engine instance existed,
  /// so the quiet line minimum reflects the child's real
  /// session and history, not only this screen's questions.
  void seedQuestionsAnswered(int count) {
    if (count > _questionsAnswered) _questionsAnswered = count;
  }

  /// A run ended: streak episodes reset, session caps and
  /// the used line set carry on.
  void endRun() {
    _correctStreak = 0;
    _wrongStreak = 0;
    _struggleLevelsThisEpisode.clear();
    _heaterTiersThisStreak.clear();
    _personalBestFiredThisStreak = false;
    _momentAtThisPause = false;
  }
}
