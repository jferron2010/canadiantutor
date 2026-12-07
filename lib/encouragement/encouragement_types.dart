// Core types for the encouragement system. Lines are data:
// an id, the age band they speak to, the theme voice they use
// (or 'any'), the kind of moment, an escalation level, and
// text that may carry slots such as {topic}, {streak},
// {boss}, {strategy}, and {sprite}.
// All user facing text avoids dashes, per the family rule.

import '../models.dart';

/// The kind of encouragement moment.
enum EncKind { struggle, heater, personalBest, milestone, quiet }

/// Where a moment is allowed to appear. Moments only ever
/// land between questions or on summary and arrival screens,
/// never mid question.
enum EncPlace { betweenQuestions, runSummary, topicArrival, homeArrival, battleSummary }

/// The three real choices offered by a level 3 struggle
/// moment. No choice ever costs progress.
enum EncChoice { walkthrough, easierSet, takeBreak }

/// Labels for the three struggle choices.
extension EncChoiceText on EncChoice {
  String get label {
    switch (this) {
      case EncChoice.walkthrough:
        return 'Guided walkthrough';
      case EncChoice.easierSet:
        return 'Easier practice set';
      case EncChoice.takeBreak:
        return 'Take a break';
    }
  }

  String get description {
    switch (this) {
      case EncChoice.walkthrough:
        return 'Walk through the method step by step, then answer.';
      case EncChoice.easierSet:
        return 'Start a gentler guided set on this topic.';
      case EncChoice.takeBreak:
        return 'Pause here. Everything you earned stays saved.';
    }
  }
}

/// One line of encouragement copy.
class EncLine {
  final String id;
  final AgeBand band;

  /// Theme pack id this line speaks in, or 'any'.
  final String theme;
  final EncKind kind;

  /// Escalation level: struggle levels 1 to 3, heater tiers
  /// 1 to 3, and 0 for kinds without levels.
  final int level;

  /// Milestone flavour: stage, topic, bossWin, bossLoss, or
  /// sprite. Empty for non milestone lines.
  final String subkind;

  /// Text with optional slots in braces.
  final String text;

  const EncLine({
    required this.id,
    required this.band,
    required this.theme,
    required this.kind,
    required this.level,
    required this.text,
    this.subkind = '',
  });

  /// Fill the slots in [text] from [slots]. Unknown slots are
  /// left untouched so a missing value is visible in tests.
  String render(Map<String, String> slots) {
    var out = text;
    slots.forEach((key, value) {
      out = out.replaceAll('{$key}', value);
    });
    return out;
  }
}

/// A decided encouragement moment, ready to render.
class EncMoment {
  final EncKind kind;

  /// Escalation level or heater tier, 0 when not applicable.
  final int level;
  final EncLine line;
  final String text;
  final EncPlace place;

  const EncMoment({
    required this.kind,
    required this.level,
    required this.line,
    required this.text,
    required this.place,
  });

  /// True when this moment offers the three struggle choices.
  bool get isChoice => kind == EncKind.struggle && level >= 3;

  /// Positive moments get the victory sprite animation.
  bool get isCelebration =>
      kind == EncKind.heater ||
      kind == EncKind.personalBest ||
      (kind == EncKind.milestone && line.subkind != 'bossLoss');
}
