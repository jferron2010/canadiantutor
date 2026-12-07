// Multiplication fluency track. Timed runs of 20 questions,
// raced against the ghost of the child's own last run. A new
// personal best only counts on a perfect run, so speed never
// beats accuracy. Questions are generated, so the track never
// runs out and needs no stored content.

import 'dart:math';

class MultLevel {
  final String key;
  final String name;
  final String detail;

  /// Guidance label only, like the theme recommendations.
  final String recommendedLabel;

  const MultLevel({
    required this.key,
    required this.name,
    required this.detail,
    required this.recommendedLabel,
  });
}

const List<MultLevel> multLevels = [
  MultLevel(
    key: 'facts5',
    name: 'Tables to 5',
    detail: 'Facts with one number up to 5 and the other up to 7.',
    recommendedLabel: 'Great for grades 2 to 3',
  ),
  MultLevel(
    key: 'facts9',
    name: 'Tables to 9',
    detail: 'Facts with both numbers up to 9.',
    recommendedLabel: 'Great for grades 3 to 4',
  ),
  MultLevel(
    key: 'facts12',
    name: 'Tables to 12',
    detail: 'The full set of facts to 12 × 12.',
    recommendedLabel: 'Great for grades 4 to 6',
  ),
  MultLevel(
    key: 'twoByOne',
    name: 'Two digit by one digit',
    detail: 'Like 47 × 6. Think in parts.',
    recommendedLabel: 'Great for grades 4 to 5',
  ),
  MultLevel(
    key: 'twoByTwo',
    name: 'Two digit by two digit',
    detail: 'Like 36 × 24. The full challenge.',
    recommendedLabel: 'Great for grades 5 to 7',
  ),
  MultLevel(
    key: 'threeByOne',
    name: 'Three digit by one digit',
    detail: 'Like 248 × 7. Big numbers, one step at a time.',
    recommendedLabel: 'Great for grades 5 to 7',
  ),
];

MultLevel multLevelByKey(String key) {
  for (final level in multLevels) {
    if (level.key == key) return level;
  }
  return multLevels.first;
}

class MultQuestion {
  final int a;
  final int b;

  const MultQuestion(this.a, this.b);

  int get answer => a * b;

  String get prompt => '$a × $b';
}

/// Every (a, b) pair a level can ask, used to top up a run if
/// random draws keep repeating.
List<MultQuestion> _pairSpace(String levelKey) {
  final space = <MultQuestion>[];
  void fill(int aFrom, int aTo, int bFrom, int bTo) {
    for (var a = aFrom; a <= aTo; a++) {
      for (var b = bFrom; b <= bTo; b++) {
        space.add(MultQuestion(a, b));
      }
    }
  }

  switch (levelKey) {
    case 'facts5':
      fill(2, 5, 2, 7);
    case 'facts9':
      fill(3, 9, 3, 9);
    case 'facts12':
      fill(4, 12, 3, 12);
    case 'twoByOne':
      fill(12, 99, 3, 9);
    case 'twoByTwo':
      fill(12, 99, 12, 99);
    case 'threeByOne':
      fill(102, 999, 3, 9);
    default:
      fill(3, 9, 3, 9);
  }
  return space;
}

/// Generate one run of questions for a level. No question
/// repeats inside a run when the level has enough variety.
List<MultQuestion> generateMultRun(String levelKey, Random random) {
  final out = <MultQuestion>[];
  final seen = <String>{};
  var guard = 0;
  while (out.length < 20 && guard < 400) {
    guard++;
    final q = _oneQuestion(levelKey, random);
    final key = '${q.a}x${q.b}';
    if (seen.add(key)) out.add(q);
  }
  if (out.length < 20) {
    final rest = _pairSpace(levelKey)
        .where((q) => !seen.contains('${q.a}x${q.b}'))
        .toList()
      ..shuffle(random);
    for (final q in rest) {
      if (out.length >= 20) break;
      out.add(q);
    }
  }
  return out;
}

MultQuestion _oneQuestion(String levelKey, Random random) {
  switch (levelKey) {
    case 'facts5':
      return MultQuestion(2 + random.nextInt(4), 2 + random.nextInt(6));
    case 'facts9':
      return MultQuestion(3 + random.nextInt(7), 3 + random.nextInt(7));
    case 'facts12':
      return MultQuestion(4 + random.nextInt(9), 3 + random.nextInt(10));
    case 'twoByOne':
      return MultQuestion(12 + random.nextInt(88), 3 + random.nextInt(7));
    case 'twoByTwo':
      return MultQuestion(12 + random.nextInt(88), 12 + random.nextInt(88));
    case 'threeByOne':
      return MultQuestion(102 + random.nextInt(898), 3 + random.nextInt(7));
    default:
      return MultQuestion(3 + random.nextInt(7), 3 + random.nextInt(7));
  }
}

/// Format a duration the way a stopwatch reads, such as 1:07.4.
String fmtStopwatch(int ms) {
  final totalTenths = (ms / 100).round();
  final minutes = totalTenths ~/ 600;
  final seconds = (totalTenths % 600) ~/ 10;
  final tenths = totalTenths % 10;
  final secText = minutes > 0
      ? seconds.toString().padLeft(2, '0')
      : seconds.toString();
  return minutes > 0 ? '$minutes:$secText.$tenths' : '$secText.$tenths';
}

/// The ghost position, as a fraction of the run complete, at a
/// given elapsed time. The ghost is the last run's total time
/// spread evenly across its questions.
double ghostFraction(int elapsedMs, int? ghostMs, int totalQuestions) {
  if (ghostMs == null || ghostMs <= 0 || totalQuestions <= 0) return 0;
  final f = elapsedMs / ghostMs;
  return f > 1 ? 1 : f;
}
