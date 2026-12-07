// Persistence for the encouragement system, stored per
// child profile through the same PrefixedPrefs pattern the
// rest of progress uses. It remembers which line ids were
// used in recent sessions (the no repeat window) and the
// sound preference for encouragement moments.
//
// Sound note: the app has no existing sound setting or audio
// playback anywhere. This store therefore exposes a sound
// flag that defaults to OFF (muted), and the delivery widget
// only invokes its sound hook when this flag is on. Until a
// real sound setting and sounds exist, the hook is a no op.

import 'dart:async';

import '../models.dart';
import '../services.dart';
import 'encouragement_engine.dart';
import 'encouragement_types.dart';

class EncouragementStore {
  final PrefixedPrefs prefs;
  final int noRepeatSessions;

  EncouragementStore(
    this.prefs, {
    // Matches EncouragementConfig.noRepeatSessions.
    this.noRepeatSessions = 3,
  });

  /// Index of the current app session, counted from 1.
  int get sessionIndex => prefs.getInt('encSessionIndex') ?? 0;

  /// Stored entries look like 'sessionIndex|lineId'.
  List<String> get _entries =>
      prefs.getStringList('encUsedLines') ?? const [];

  /// Begin a session if none was begun recently. Sessions
  /// are counted coarsely: a new session starts when the
  /// last begin stamp is at least four hours old, which
  /// keeps the no repeat window meaningful across app
  /// restarts without expiring it during one sitting.
  Future<void> beginSession(DateTime now) async {
    final lastMs = prefs.getInt('encSessionBeganAtMs');
    if (lastMs != null &&
        now.millisecondsSinceEpoch - lastMs <
            const Duration(hours: 4).inMilliseconds) {
      return;
    }
    final next = sessionIndex + 1;
    await prefs.setInt('encSessionIndex', next);
    await prefs.setInt(
      'encSessionBeganAtMs',
      now.millisecondsSinceEpoch,
    );
    final cutoff = next - noRepeatSessions;
    final kept = _entries.where((entry) {
      final at = entry.indexOf('|');
      if (at < 0) return false;
      final session = int.tryParse(entry.substring(0, at)) ?? 0;
      return session > cutoff;
    }).toList();
    await prefs.setStringList('encUsedLines', kept);
  }

  /// Line ids used inside the current no repeat window.
  Set<String> recentlyUsedLineIds() {
    final cutoff = sessionIndex - noRepeatSessions;
    final out = <String>{};
    for (final entry in _entries) {
      final at = entry.indexOf('|');
      if (at < 0) continue;
      final session = int.tryParse(entry.substring(0, at)) ?? 0;
      if (session > cutoff) out.add(entry.substring(at + 1));
    }
    return out;
  }

  /// Record line ids as used in the current session.
  Future<void> recordUsedLineIds(Set<String> ids) async {
    final session = sessionIndex <= 0 ? 1 : sessionIndex;
    final entries = _entries.toList();
    final have = recentlyUsedLineIds();
    var changed = false;
    for (final id in ids) {
      if (have.contains(id)) continue;
      entries.add('$session|$id');
      changed = true;
    }
    if (changed) {
      await prefs.setStringList('encUsedLines', entries);
    }
  }

  /// Whether encouragement sounds may play. Defaults to off:
  /// there is no app sound setting yet, so moments stay
  /// muted unless this flag is deliberately turned on.
  bool get soundOn => prefs.getBool('encSoundOn') ?? false;

  Future<void> setSoundOn(bool value) async {
    await prefs.setBool('encSoundOn', value);
  }
}

/// Glue between ProgressService and the pure engine: one
/// runner per screen flow, created lazily, feeding events
/// and persisting used line ids after every fired moment.
class EncouragementRunner {
  final ProgressService progress;
  final EncouragementStore store;
  final EncouragementEngine engine;

  EncouragementRunner._(this.progress, this.store, this.engine);

  factory EncouragementRunner.forProfile(ProgressService progress) {
    final store = EncouragementStore(progress.prefs);
    unawaited(store.beginSession(DateTime.now()));
    final profile = progress.profile;
    final engine = EncouragementEngine(
      band: bandForGrade(profile.grade),
      themeId: profile.themeId,
      recentlyUsedLineIds: store.recentlyUsedLineIds(),
      knownBestStreak: progress.spriteStats.bestRun,
    );
    engine.seedQuestionsAnswered(progress.totalCorrectAll);
    return EncouragementRunner._(progress, store, engine);
  }

  bool get soundOn => store.soundOn;

  EncMoment? _deliver(EncEvent event) {
    final moment = engine.handle(event);
    if (moment != null) {
      unawaited(store.recordUsedLineIds(engine.usedLineIds));
    }
    return moment;
  }

  /// One resolved question. Call before the outcome is
  /// recorded in progress, so the stored best streak the
  /// engine compares against predates this answer.
  EncMoment? feedQuestion({
    required bool correct,
    String? topic,
    String? strategy,
  }) {
    return _deliver(
      EncEvent.question(correct: correct, topic: topic, strategy: strategy),
    );
  }

  /// The run summary was reached. A stage or topic milestone
  /// may ride along; otherwise this is a quiet opportunity.
  EncMoment? runFinished({
    String milestoneSubkind = '',
    String? topic,
    String? strategy,
    int streak = 0,
  }) {
    final moment = _deliver(
      EncEvent.runFinished(
        milestoneSubkind: milestoneSubkind,
        topic: topic,
        strategy: strategy,
        streak: streak,
      ),
    );
    engine.endRun();
    return moment;
  }

  /// Arrival at the topic screen or home screen.
  EncMoment? arrival(EncPlace place) =>
      _deliver(EncEvent.arrival(place));

  /// Returning to the topic screen after a stage attempt.
  EncMoment? stageReturned({
    required String milestoneSubkind,
    required String topic,
    String? strategy,
    int streak = 0,
  }) {
    return _deliver(
      EncEvent.stageReturned(
        milestoneSubkind: milestoneSubkind,
        topic: topic,
        strategy: strategy,
        streak: streak,
      ),
    );
  }

  /// A boss battle ended.
  EncMoment? bossResult({
    required bool won,
    required String bossName,
    String? topic,
    String? strategy,
    int streak = 0,
  }) {
    return _deliver(
      EncEvent.bossResult(
        won: won,
        bossName: bossName,
        topic: topic,
        strategy: strategy,
        streak: streak,
      ),
    );
  }
}
