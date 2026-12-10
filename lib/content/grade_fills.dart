// Strand fill topics for the senior grades. Ontario senior
// courses do not use all five elementary strands, but the app
// shows five strand cards for every grade, so each senior grade
// gets at least one real topic in every strand: grade 10 gains
// Number, Data, and Financial topics, grade 11 gains a Data
// topic, and grade 12 gains a Number topic. Answers are computed
// from the operands, and every steps list ends by stating the
// answer, matching the rest of the content.

import '../models.dart';
import 'builders.dart';

double _round2(num v) => (v * 100).round() / 100;

List<MathExercise> _powersAndRoots10() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    final id = 'g10pn$n';
    return drill(
      id: id,
      grade: GradeLevel.ten,
      strand: Strand.number,
      topic: 'Powers and square roots',
      question: q,
      answerValue: ans,
      options: numOptions(ans, const [1, -1, 2, -2, 10], id),
      steps: steps,
      hint: hint,
    );
  }

  for (final (base, exp) in [(3, 3), (2, 5), (5, 2), (4, 3)]) {
    var value = 1;
    for (var i = 0; i < exp; i++) {
      value *= base;
    }
    final parts = List.filled(exp, '$base').join(' × ');
    out.add(make(
      'What is $base^$exp?',
      value.toDouble(),
      ['Multiply it out: $parts.', 'The value is $value.'],
      'The exponent tells you how many times to multiply the base.',
    ));
  }
  for (final root in [9, 12, 15, 20]) {
    final square = root * root;
    out.add(make(
      'What is the square root of $square?',
      root.toDouble(),
      ['$root × $root = $square.', 'The square root is $root.'],
      'Find the number that multiplies by itself to give $square.',
    ));
  }
  return out;
}

List<MathExercise> _centralTendency10() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    final id = 'g10ct$n';
    return drill(
      id: id,
      grade: GradeLevel.ten,
      strand: Strand.data,
      topic: 'Measures of central tendency',
      question: q,
      answerValue: ans,
      options: numOptions(ans, const [1, -1, 2, -2, 5], id),
      steps: steps,
      hint: hint,
    );
  }

  final sets = <List<int>>[
    [4, 8, 6, 10, 7],
    [12, 15, 9, 21, 18],
    [3, 5, 8, 8, 11],
    [20, 25, 30, 35, 40],
  ];
  for (final set in sets) {
    final sum = set.fold<int>(0, (s, v) => s + v);
    final mean = sum / set.length;
    out.add(make(
      'What is the mean of ${set.join(', ')}?',
      mean,
      [
        'Add: ${set.join(' + ')} = $sum.',
        'Divide by ${set.length}: $sum ÷ ${set.length} = ${fmtNum(mean)}.',
        'The mean is ${fmtNum(mean)}.',
      ],
      'Mean is the total divided by how many values there are.',
    ));
  }
  for (final set in sets) {
    final sorted = [...set]..sort();
    final median = sorted[sorted.length ~/ 2].toDouble();
    out.add(make(
      'What is the median of ${set.join(', ')}?',
      median,
      [
        'Sort the values: ${sorted.join(', ')}.',
        'The middle value is ${fmtNum(median)}.',
        'The median is ${fmtNum(median)}.',
      ],
      'Sort first, then take the middle value.',
    ));
  }
  return out;
}

List<MathExercise> _simpleInterest10() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, String ansText, List<String> steps,
      String hint) {
    n++;
    final id = 'g10si$n';
    return drill(
      id: id,
      grade: GradeLevel.ten,
      strand: Strand.financial,
      topic: 'Simple interest and saving',
      question: q,
      answerValue: ans,
      answerText: ansText,
      options: numOptions(ans, const [10, -10, 25, -25, 50], id)
          .map((o) => '\$$o')
          .toList(),
      steps: steps,
      hint: hint,
    );
  }

  final cases = <(int, double, int)>[
    (500, 0.04, 3),
    (1200, 0.05, 2),
    (800, 0.03, 4),
    (2000, 0.06, 3),
  ];
  for (final (principal, rate, years) in cases) {
    final interest = _round2(principal * rate * years);
    out.add(make(
      'Simple interest: \$${fmtNum(principal.toDouble())} at ${fmtNum(rate * 100)}% a year for $years years. How much interest is earned?',
      interest,
      '\$${fmtNum(interest)}',
      [
        'Interest = principal × rate × time.',
        'Interest = ${fmtNum(principal.toDouble())} × ${fmtNum(rate)} × $years = \$${fmtNum(interest)}.',
        'The interest earned is \$${fmtNum(interest)}.',
      ],
      'Use I = P × r × t.',
    ));
    final total = _round2(principal + interest);
    out.add(make(
      'A savings account holds \$${fmtNum(principal.toDouble())} and earns \$${fmtNum(interest)} of simple interest. What is the final balance?',
      total,
      '\$${fmtNum(total)}',
      [
        'Add the interest to the starting amount.',
        '${fmtNum(principal.toDouble())} + ${fmtNum(interest)} = ${fmtNum(total)}.',
        'The final balance is \$${fmtNum(total)}.',
      ],
      'Balance is principal plus interest.',
    ));
  }
  return out;
}

List<MathExercise> _oneVariableData11() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, List<String> steps, String hint) {
    n++;
    final id = 'g11ov$n';
    return drill(
      id: id,
      grade: GradeLevel.eleven,
      strand: Strand.data,
      topic: 'One variable data analysis',
      question: q,
      answerValue: ans,
      options: numOptions(ans, const [1, -1, 2, -2, 5], id),
      steps: steps,
      hint: hint,
    );
  }

  final meanSets = <List<int>>[
    [6, 9, 12, 15, 18],
    [10, 14, 18, 22, 26],
  ];
  for (final set in meanSets) {
    final sum = set.fold<int>(0, (s, v) => s + v);
    final mean = sum / set.length;
    out.add(make(
      'What is the mean of ${set.join(', ')}?',
      mean,
      [
        'Add: ${set.join(' + ')} = $sum.',
        'Divide by ${set.length}: $sum ÷ ${set.length} = ${fmtNum(mean)}.',
        'The mean is ${fmtNum(mean)}.',
      ],
      'Total divided by count.',
    ));
  }
  final rangeSets = <List<int>>[
    [7, 12, 19, 25, 31],
    [4, 9, 14, 22, 28],
  ];
  for (final set in rangeSets) {
    final range = (set.reduce((a, b) => a > b ? a : b) -
            set.reduce((a, b) => a < b ? a : b))
        .toDouble();
    out.add(make(
      'What is the range of ${set.join(', ')}?',
      range,
      [
        'Largest value: ${set.reduce((a, b) => a > b ? a : b)}. Smallest value: ${set.reduce((a, b) => a < b ? a : b)}.',
        'Range: ${set.reduce((a, b) => a > b ? a : b)} $minus ${set.reduce((a, b) => a < b ? a : b)} = ${fmtNum(range)}.',
        'The range is ${fmtNum(range)}.',
      ],
      'Range is largest minus smallest.',
    ));
  }
  final modeSets = <List<int>>[
    [5, 8, 8, 11, 14, 8],
    [3, 6, 9, 9, 12, 9],
  ];
  for (final set in modeSets) {
    final counts = <int, int>{};
    for (final v in set) {
      counts[v] = (counts[v] ?? 0) + 1;
    }
    final mode =
        counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    out.add(make(
      'What is the mode of ${set.join(', ')}?',
      mode.toDouble(),
      [
        'Count how often each value appears.',
        '$mode appears ${counts[mode]} times, more than any other value.',
        'The mode is $mode.',
      ],
      'The mode is the value that appears most often.',
    ));
  }
  final medianSets = <List<int>>[
    [8, 11, 14, 17, 20, 23],
    [5, 9, 13, 17, 21, 25],
  ];
  for (final set in medianSets) {
    final sorted = [...set]..sort();
    final median = (sorted[2] + sorted[3]) / 2;
    out.add(make(
      'What is the median of ${set.join(', ')}?',
      median,
      [
        'Sort the values: ${sorted.join(', ')}.',
        'With an even count, average the two middle values: (${sorted[2]} + ${sorted[3]}) ÷ 2 = ${fmtNum(median)}.',
        'The median is ${fmtNum(median)}.',
      ],
      'Average the two middle values when the count is even.',
    ));
  }
  return out;
}

List<MathExercise> _powersNotation12() {
  final out = <MathExercise>[];
  var n = 0;
  MathExercise make(String q, double ans, String? ansText, List<String> steps,
      String hint) {
    n++;
    final id = 'g12pn$n';
    return drill(
      id: id,
      grade: GradeLevel.twelve,
      strand: Strand.number,
      topic: 'Powers and scientific notation',
      question: q,
      answerValue: ans,
      answerText: ansText,
      options: numOptions(ans, const [1, -1, 2, -2, 100], id),
      steps: steps,
      hint: hint,
    );
  }

  for (final (base, exp) in [(2, 6), (3, 4), (10, 3), (5, 3)]) {
    var value = 1;
    for (var i = 0; i < exp; i++) {
      value *= base;
    }
    out.add(make(
      'What is $base^$exp?',
      value.toDouble(),
      null,
      [
        'Multiply the base by itself $exp times.',
        'The value is $value.',
      ],
      'The exponent counts the multiplications.',
    ));
  }
  for (final (coef, power) in [(4.0, 3), (2.5, 4), (7.0, 2)]) {
    var value = coef;
    for (var i = 0; i < power; i++) {
      value *= 10;
    }
    out.add(make(
      'Write ${fmtNum(coef)} × 10^$power as a standard number.',
      value,
      null,
      [
        'Move the decimal point $power places to the right.',
        'The number is ${fmtNum(value)}.',
      ],
      'A positive power of 10 makes the number bigger.',
    ));
  }
  out.add(make(
    'What is 6.2 × 10^3 as a standard number?',
    6200,
    null,
    ['Move the decimal point 3 places to the right.', 'The number is 6200.'],
    'Count three jumps to the right.',
  ));
  return out;
}

final List<MathExercise> grade10FillDrills = [
  ..._powersAndRoots10(),
  ..._centralTendency10(),
  ..._simpleInterest10(),
];

final List<MathExercise> grade11FillDrills = [
  ..._oneVariableData11(),
];

final List<MathExercise> grade12FillDrills = [
  ..._powersNotation12(),
];

final List<Lesson> fillLessons = [
  const Lesson(
    grade: GradeLevel.ten,
    strand: Strand.number,
    topic: 'Powers and square roots',
    explanation:
        'A power multiplies a base by itself a set number of times, and a square root undoes a square. Knowing the common squares up to 20 by 20 makes roots fast to spot. For example, 4 cubed means 4 times 4 times 4, which is 64, and the square root of 144 is 12 because 12 times 12 equals 144. Estimating helps too: the square root of 50 sits between 7 and 8, because 49 and 64 are the neighbouring squares. Watch out: a square root symbol asks for the positive root, even though negative 12 also squares to 144.',
  ),
  const Lesson(
    grade: GradeLevel.ten,
    strand: Strand.data,
    topic: 'Measures of central tendency',
    explanation:
        'The mean adds every value and divides by the count. The median is the middle value once the data is sorted. Each one describes the centre of a data set in a different way. For example, the data 4, 8, 6, 10, 7 has a total of 35, so the mean is 35 divided by 5 equals 7, and sorted as 4, 6, 7, 8, 10 the median is also 7. The mode is the most frequent value, and a set can have one mode, several modes, or none. Watch out: sort the data before choosing the median, because the middle of an unsorted list is meaningless.',
  ),
  const Lesson(
    grade: GradeLevel.ten,
    strand: Strand.financial,
    topic: 'Simple interest and saving',
    explanation:
        'Simple interest pays a fixed percent of the starting amount each year. Interest equals principal times rate times time, and the final balance adds the interest back to the principal. For example, 500 dollars at 4 percent a year for 3 years earns 500 times 0.04 times 3 equals 60 dollars of interest, so the final balance is 560 dollars. The interest is the same 20 dollars every year, because it is always calculated on the original 500 dollars. Watch out: convert the percent to a decimal before multiplying, since 4 percent is 0.04, not 4.',
  ),
  const Lesson(
    grade: GradeLevel.eleven,
    strand: Strand.data,
    topic: 'One variable data analysis',
    explanation:
        'One variable data is described with the mean, median, mode, and range. The mean and median locate the centre, the mode names the most common value, and the range measures the spread. For example, the data 6, 9, 12, 15, 18 has a total of 60, so the mean is 60 divided by 5 equals 12, the median is also 12, and the range is 18 minus 6 equals 12. With an even number of values, the median is the average of the two middle values instead. Watch out: the range uses only the two extreme values, so one unusual value can make the spread look far bigger than the rest of the data suggests.',
  ),
  const Lesson(
    grade: GradeLevel.twelve,
    strand: Strand.number,
    topic: 'Powers and scientific notation',
    explanation:
        'Scientific notation writes a number as a decimal between 1 and 10 times a power of ten. A positive power moves the decimal point to the right and makes the number bigger. For example, 4 times 10 to the power 3 is 4000, because the decimal point in 4 moves three places to the right, and 2.5 times 10 to the power 4 is 25000. Going the other way, 6200 is written as 6.2 times 10 to the power 3. Watch out: the decimal part must stay between 1 and 10, so 62 times 10 to the power 2 describes the same number but is not proper scientific notation.',
  ),
];
