// Data models for the math tutor.
// All user facing text in this app avoids dashes, per the family rule.
// The minus sign in maths is the Unicode minus U+2212, never a hyphen.

/// The Unicode minus sign, used in questions and answers so a minus
/// is never written with a hyphen or a dash.
const String minus = '\u2212';

/// Format a number the way a student would write it: whole numbers
/// with no decimal point, other numbers with at most two decimals,
/// and a proper minus sign for negatives.
String fmtNum(double value) {
  final rounded = (value * 100).round() / 100;
  String text;
  if (rounded == rounded.truncateToDouble()) {
    text = rounded.truncate().toString();
  } else {
    text = rounded.toStringAsFixed(2);
    while (text.endsWith('0')) {
      text = text.substring(0, text.length - 1);
    }
    if (text.endsWith('.')) {
      text = text.substring(0, text.length - 1);
    }
  }
  return text.replaceAll('-', minus);
}

/// Format a whole number with commas, the way a student would
/// write it, such as 45,210.
String fmtInt(int value) {
  final text = value.abs().toString();
  final out = StringBuffer();
  for (var i = 0; i < text.length; i++) {
    if (i > 0 && (text.length - i) % 3 == 0) out.write(',');
    out.write(text[i]);
  }
  return value < 0 ? '-$out'.replaceAll('-', minus) : out.toString();
}

enum GradeLevel {
  one,
  two,
  three,
  four,
  five,
  six,
  seven,
  eight,
  nine,
  ten,
  eleven,
  twelve,
}

GradeLevel gradeFromNumber(int n) {
  for (final g in GradeLevel.values) {
    if (g.number == n) return g;
  }
  return GradeLevel.five;
}

extension GradeLevelLabel on GradeLevel {
  String get label => 'Grade $number';

  int get number {
    switch (this) {
      case GradeLevel.one:
        return 1;
      case GradeLevel.two:
        return 2;
      case GradeLevel.three:
        return 3;
      case GradeLevel.four:
        return 4;
      case GradeLevel.five:
        return 5;
      case GradeLevel.six:
        return 6;
      case GradeLevel.seven:
        return 7;
      case GradeLevel.eight:
        return 8;
      case GradeLevel.nine:
        return 9;
      case GradeLevel.ten:
        return 10;
      case GradeLevel.eleven:
        return 11;
      case GradeLevel.twelve:
        return 12;
    }
  }

  /// Young bands get gentler mechanics: no fail states and low
  /// reading load in grades 1 to 3, timed pressure optional under
  /// grade 4, exam style capstones from grade 9 up.
  bool get isEarlyYears => number <= 3;
  bool get timedOptional => number < 4;
  bool get isExamBand => number >= 9;
}

/// Age bands group the grades for sprites, bosses, scenarios,
/// and topic stages. Grades 1 to 3 are early, 4 to 6 middle,
/// 7 to 9 junior, and 10 to 12 senior.
enum AgeBand { early, middle, junior, senior }

AgeBand bandForGrade(GradeLevel grade) {
  if (grade.number <= 3) return AgeBand.early;
  if (grade.number <= 6) return AgeBand.middle;
  if (grade.number <= 9) return AgeBand.junior;
  return AgeBand.senior;
}

extension AgeBandLabel on AgeBand {
  String get label {
    switch (this) {
      case AgeBand.early:
        return 'Early years';
      case AgeBand.middle:
        return 'Middle years';
      case AgeBand.junior:
        return 'Junior years';
      case AgeBand.senior:
        return 'Senior years';
    }
  }

  /// Short key used in ids and storage keys.
  String get key {
    switch (this) {
      case AgeBand.early:
        return 'early';
      case AgeBand.middle:
        return 'middle';
      case AgeBand.junior:
        return 'junior';
      case AgeBand.senior:
        return 'senior';
    }
  }

  /// The grades in this band, lowest first.
  List<GradeLevel> get grades {
    switch (this) {
      case AgeBand.early:
        return [GradeLevel.one, GradeLevel.two, GradeLevel.three];
      case AgeBand.middle:
        return [GradeLevel.four, GradeLevel.five, GradeLevel.six];
      case AgeBand.junior:
        return [GradeLevel.seven, GradeLevel.eight, GradeLevel.nine];
      case AgeBand.senior:
        return [GradeLevel.ten, GradeLevel.eleven, GradeLevel.twelve];
    }
  }
}

/// One real life scenario set for a topic: a short everyday
/// story that shows where the topic skill shows up, plus
/// exactly five questions set inside that story world.
class ScenarioSet {
  final GradeLevel grade;
  final Strand strand;
  final String topic;
  final String title;
  final String story;
  final List<MathExercise> questions;

  const ScenarioSet({
    required this.grade,
    required this.strand,
    required this.topic,
    required this.title,
    required this.story,
    required this.questions,
  });
}

/// Ontario Mathematics 2020 strands used in this app.
enum Strand { number, algebra, data, spatial, financial }

extension StrandLabel on Strand {
  String get label {
    switch (this) {
      case Strand.number:
        return 'Number';
      case Strand.algebra:
        return 'Algebra';
      case Strand.data:
        return 'Data';
      case Strand.spatial:
        return 'Space and Shape';
      case Strand.financial:
        return 'Money';
    }
  }

  String get key {
    switch (this) {
      case Strand.number:
        return 'number';
      case Strand.algebra:
        return 'algebra';
      case Strand.data:
        return 'data';
      case Strand.spatial:
        return 'spatial';
      case Strand.financial:
        return 'financial';
    }
  }
}

enum ExerciseKind { drill, wordProblem }

/// How one question resolved: correct before the solution
/// showed, whether it was a retry comeback (wrong first
/// try, right on the retry), and whether a sprite skill
/// assisted the answer. A clean answer for skill points is
/// correct with no comeback and no skill assistance.
class QuestionOutcome {
  final bool correct;
  final bool comeback;
  final bool skillAssisted;

  const QuestionOutcome({
    required this.correct,
    required this.comeback,
    this.skillAssisted = false,
  });
}

class Profile {
  final String name;
  final GradeLevel grade;

  /// Province pack id, such as 'ontario' or 'alberta'. Content is
  /// data keyed by province, so switching province never needs a
  /// rebuild.
  final String provinceId;

  /// Theme pack id, such as 'arena', 'detective', or 'garden'.
  /// Every pack is selectable by every child; the grade only
  /// scales the mechanics inside the pack.
  final String themeId;

  const Profile({
    required this.name,
    required this.grade,
    this.provinceId = 'ontario',
    this.themeId = 'arena',
  });

  Profile copyWith({
    String? name,
    GradeLevel? grade,
    String? provinceId,
    String? themeId,
  }) {
    return Profile(
      name: name ?? this.name,
      grade: grade ?? this.grade,
      provinceId: provinceId ?? this.provinceId,
      themeId: themeId ?? this.themeId,
    );
  }
}

/// One maths lesson for a topic. The explanation is written in
/// plain words for a grade 5 to 7 student. The worked example is
/// not stored here: the lesson screen takes the first drill of the
/// topic, so the example steps always come from the same builders
/// as the drills and are always correct.
class Lesson {
  final GradeLevel grade;
  final Strand strand;
  final String topic;
  final String explanation;

  const Lesson({
    required this.grade,
    required this.strand,
    required this.topic,
    required this.explanation,
  });
}

/// One maths exercise. Computation topics take a typed answer;
/// fractions topics and conceptual topics keep four multiple
/// choice options. Word problems take a typed answer. Every
/// exercise carries a worked step by step solution, and the
/// last step states the answer.
class MathExercise {
  final String id;
  final GradeLevel grade;
  final Strand strand;
  final ExerciseKind kind;
  final String topic;
  final String question;
  final List<String> options;
  final String answer;
  final double answerValue;
  final List<String> steps;
  final String hint;

  const MathExercise({
    required this.id,
    required this.grade,
    required this.strand,
    required this.kind,
    required this.topic,
    required this.question,
    required this.options,
    required this.answer,
    required this.answerValue,
    required this.steps,
    required this.hint,
  });

  bool get isDrill => kind == ExerciseKind.drill;
}
