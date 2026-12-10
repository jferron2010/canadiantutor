// Grade 4 drills and word problems, Ontario Mathematics 2020.
// Number: whole numbers to 10,000, multiplication and division by
// a 1 digit number, fractions, and decimals to hundredths.
// Algebra: patterns and one step equations. Data: graphs, tables,
// mean, and probability. Spatial Sense: angles, symmetry, area,
// perimeter, volume, and metric units. Financial Literacy:
// money, making change, unit rates, and budgets.
// Answers are computed from the operands, never typed twice.
// All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

const Set<String> grade4McTopics = {
  '4|Equivalent fractions',
  '4|Comparing fractions',
  '4|Fractions with like denominators',
  '4|Probability',
  '4|Angles',
  '4|Symmetry and transformations',
};

List<MathExercise> get grade4Drills => [
  ..._placeValue(),
  ..._rounding(),
  ..._add(),
  ..._sub(),
  ..._multFacts(),
  ..._mult1Digit(),
  ..._div1Digit(),
  ..._equivFractions(),
  ..._compareFractions(),
  ..._fracLike(),
  ..._decimals(),
  ..._patterns(),
  ..._equations(),
  ..._graphsTables(),
  ..._mean(),
  ..._probability(),
  ..._angles(),
  ..._symmetry(),
  ..._areaPerimVolume(),
  ..._metric(),
  ..._money(),
  ..._unitRatesBudgets(),
];

List<MathExercise> _placeValue() {
  const items = [
    (7345, 1000, 'thousands'),
    (2681, 100, 'hundreds'),
    (9054, 10, 'tens'),
    (4317, 1, 'ones'),
    (6209, 1000, 'thousands'),
    (5873, 100, 'hundreds'),
    (1496, 10, 'tens'),
    (8025, 1000, 'thousands'),
  ];
  final out = <MathExercise>[
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4pv${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Place value to 10,000',
        question:
            'What is the value of the digit ${(items[i].$1 ~/ items[i].$2) % 10} in ${fmtInt(items[i].$1)}? It is in the ${items[i].$3} place.',
        answerValue: (((items[i].$1 ~/ items[i].$2) % 10) * items[i].$2)
            .toDouble(),
        options: numOptions(
          (((items[i].$1 ~/ items[i].$2) % 10) * items[i].$2).toDouble(),
          [10, -10, 100, -100, 1],
          'g4pv${i + 1}',
        ),
        steps: [
          'The digit ${(items[i].$1 ~/ items[i].$2) % 10} sits in the ${items[i].$3} place.',
          'Its value is ${(items[i].$1 ~/ items[i].$2) % 10} × ${items[i].$2}.',
          'The value is ${((items[i].$1 ~/ items[i].$2) % 10) * items[i].$2}.',
        ],
        hint: 'Look at which place the digit sits in.',
      ),
  ];
  const pairs = [(4821, 4281), (7350, 7305), (9012, 9210), (6540, 4560)];
  for (var i = 0; i < pairs.length; i++) {
    final a = pairs[i].$1;
    final b = pairs[i].$2;
    final big = a > b ? a : b;
    final small = a > b ? b : a;
    out.add(
      drill(
        id: 'g4pvc${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Place value to 10,000',
        question:
            'Comparing ${fmtInt(a)} and ${fmtInt(b)}, how much greater is the bigger number?',
        answerValue: (big - small).toDouble(),
        options: numOptions((big - small).toDouble(), [
          10,
          -10,
          100,
          -100,
          45,
        ], 'g4pvc${i + 1}'),
        steps: [
          'Compare place by place from the left. $big is the bigger number and $small is the smaller number.',
          'Subtract to compare: $big $minus $small = ${big - small}.',
          'The bigger number is ${big - small} greater.',
        ],
        hint: 'Find the bigger number first, then subtract.',
      ),
    );
  }
  return out;
}

List<MathExercise> _rounding() {
  const items = [
    (347, 10, 'ten'),
    (682, 10, 'ten'),
    (1250, 100, 'hundred'),
    (4893, 100, 'hundred'),
    (7649, 1000, 'thousand'),
    (2381, 1000, 'thousand'),
    (956, 100, 'hundred'),
    (5432, 10, 'ten'),
    (8749, 100, 'hundred'),
    (6150, 1000, 'thousand'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4rnd${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Rounding whole numbers',
        question: 'Round ${fmtInt(items[i].$1)} to the nearest ${items[i].$3}.',
        answerValue:
            (((items[i].$1 + items[i].$2 ~/ 2) ~/ items[i].$2) * items[i].$2)
                .toDouble(),
        options: numOptions(
          (((items[i].$1 + items[i].$2 ~/ 2) ~/ items[i].$2) * items[i].$2)
              .toDouble(),
          [items[i].$2.toDouble(), -items[i].$2.toDouble(), 10, -10, 100],
          'g4rnd${i + 1}',
        ),
        steps: [
          'Find the ${items[i].$3}s place in ${fmtInt(items[i].$1)}.',
          'Look at the digit just after it: ${(items[i].$1 ~/ (items[i].$2 ~/ 10)) % 10}.',
          ((items[i].$1 ~/ (items[i].$2 ~/ 10)) % 10) >= 5
              ? 'That digit is 5 or more, so round up.'
              : 'That digit is 4 or less, so round down.',
          '${fmtInt(items[i].$1)} rounds to ${((items[i].$1 + items[i].$2 ~/ 2) ~/ items[i].$2) * items[i].$2}.',
        ],
        hint: 'Look at the digit just after the place you round to.',
      ),
  ];
}

List<MathExercise> _add() {
  const pairs = [
    (2345, 3126),
    (4678, 2915),
    (5834, 2769),
    (1296, 3487),
    (6543, 1876),
    (3987, 2548),
    (7215, 1639),
    (4567, 3988),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g4add${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Adding numbers to 10,000',
        question: 'What is ${fmtInt(pairs[i].$1)} + ${fmtInt(pairs[i].$2)}?',
        answerValue: (pairs[i].$1 + pairs[i].$2).toDouble(),
        options: numOptions((pairs[i].$1 + pairs[i].$2).toDouble(), [
          10,
          -10,
          100,
          -100,
          1,
        ], 'g4add${i + 1}'),
        steps: addSteps(pairs[i].$1, pairs[i].$2),
        hint: 'Add column by column from right to left.',
      ),
  ];
}

List<MathExercise> _sub() {
  const pairs = [
    (7543, 2316),
    (6205, 3478),
    (9000, 4567),
    (5126, 2789),
    (8432, 5695),
    (7014, 3627),
    (4850, 1976),
    (9367, 4789),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g4sub${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Subtracting numbers to 10,000',
        question:
            'What is ${fmtInt(pairs[i].$1)} $minus ${fmtInt(pairs[i].$2)}?',
        answerValue: (pairs[i].$1 - pairs[i].$2).toDouble(),
        options: numOptions((pairs[i].$1 - pairs[i].$2).toDouble(), [
          10,
          -10,
          100,
          -100,
          1,
        ], 'g4sub${i + 1}'),
        steps: subSteps(pairs[i].$1, pairs[i].$2),
        hint: 'Borrow when the top digit is smaller.',
      ),
  ];
}

List<MathExercise> _multFacts() {
  const pairs = [
    (6, 7),
    (8, 9),
    (7, 7),
    (12, 5),
    (9, 6),
    (11, 8),
    (8, 8),
    (12, 12),
    (9, 9),
    (7, 12),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g4mf${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Multiplication facts',
        question: 'What is ${pairs[i].$1} × ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 * pairs[i].$2).toDouble(),
        options: numOptions((pairs[i].$1 * pairs[i].$2).toDouble(), [
          6,
          -6,
          10,
          -10,
          12,
        ], 'g4mf${i + 1}'),
        steps: [
          '${pairs[i].$1} × ${pairs[i].$2} means ${pairs[i].$1} groups of ${pairs[i].$2}.',
          'Count by ${pairs[i].$2}s: ${List.generate(pairs[i].$1, (n) => pairs[i].$2 * (n + 1)).join(', ')}.',
          '${pairs[i].$1} × ${pairs[i].$2} = ${pairs[i].$1 * pairs[i].$2}.',
        ],
        hint: 'Count by the second number.',
      ),
  ];
}

List<String> _mult3x1Steps(int a, int b) {
  final hundreds = (a ~/ 100) * 100;
  final tens = ((a ~/ 10) % 10) * 10;
  final ones = a % 10;
  return [
    'Split $a into $hundreds, $tens, and $ones.',
    '$hundreds × $b = ${hundreds * b}.',
    '$tens × $b = ${tens * b}.',
    '$ones × $b = ${ones * b}.',
    '${hundreds * b} + ${tens * b} + ${ones * b} = ${a * b}, so $a × $b = ${a * b}.',
  ];
}

List<MathExercise> _mult1Digit() {
  const pairs2 = [(34, 6), (47, 5), (68, 3), (29, 7), (56, 8), (83, 4)];
  const pairs3 = [(234, 3), (125, 4), (312, 6), (247, 5), (163, 7), (428, 2)];
  return [
    for (var i = 0; i < pairs2.length; i++)
      drill(
        id: 'g4m1a${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Multiplying by a 1 digit number',
        question: 'What is ${pairs2[i].$1} × ${pairs2[i].$2}?',
        answerValue: (pairs2[i].$1 * pairs2[i].$2).toDouble(),
        options: numOptions((pairs2[i].$1 * pairs2[i].$2).toDouble(), [
          10,
          -10,
          100,
          -100,
          12,
        ], 'g4m1a${i + 1}'),
        steps: multSteps2x1(pairs2[i].$1, pairs2[i].$2),
        hint: 'Split the bigger number into tens and ones.',
      ),
    for (var i = 0; i < pairs3.length; i++)
      drill(
        id: 'g4m1b${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Multiplying by a 1 digit number',
        question: 'What is ${pairs3[i].$1} × ${pairs3[i].$2}?',
        answerValue: (pairs3[i].$1 * pairs3[i].$2).toDouble(),
        options: numOptions((pairs3[i].$1 * pairs3[i].$2).toDouble(), [
          10,
          -10,
          100,
          -100,
          12,
        ], 'g4m1b${i + 1}'),
        steps: _mult3x1Steps(pairs3[i].$1, pairs3[i].$2),
        hint: 'Split the bigger number into hundreds, tens, and ones.',
      ),
  ];
}

List<MathExercise> _div1Digit() {
  const items = [
    (84, 4),
    (96, 6),
    (125, 5),
    (147, 7),
    (100, 6),
    (83, 4),
    (157, 5),
    (239, 3),
    (178, 8),
    (264, 9),
    (95, 3),
    (214, 6),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4d1${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Dividing by a 1 digit number',
        question: 'What is ${items[i].$1} ÷ ${items[i].$2}?',
        answerValue: (items[i].$1 ~/ items[i].$2).toDouble(),
        answerText: items[i].$1 % items[i].$2 == 0
            ? '${items[i].$1 ~/ items[i].$2}'
            : '${items[i].$1 ~/ items[i].$2} remainder ${items[i].$1 % items[i].$2}',
        options: items[i].$1 % items[i].$2 == 0
            ? numOptions((items[i].$1 ~/ items[i].$2).toDouble(), [
                1,
                -1,
                10,
                -10,
                2,
              ], 'g4d1${i + 1}')
            : strOptions(
                '${items[i].$1 ~/ items[i].$2} remainder ${items[i].$1 % items[i].$2}',
                [
                  '${items[i].$1 ~/ items[i].$2} remainder ${items[i].$1 % items[i].$2 + 1}',
                  '${items[i].$1 ~/ items[i].$2 + 1} remainder ${items[i].$1 % items[i].$2}',
                  '${items[i].$1 ~/ items[i].$2 - 1} remainder ${items[i].$1 % items[i].$2}',
                ],
                'g4d1${i + 1}',
              ),
        steps: longDivSteps(items[i].$1, items[i].$2),
        hint: 'Divide, multiply, subtract, then bring down.',
      ),
  ];
}

List<MathExercise> _equivFractions() {
  const items = [
    (1, 2, 3),
    (2, 3, 2),
    (3, 4, 2),
    (1, 3, 4),
    (2, 5, 3),
    (3, 5, 2),
  ];
  final out = <MathExercise>[
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4ef${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Equivalent fractions',
        question:
            'Which fraction is equivalent to ${items[i].$1}/${items[i].$2}?',
        answerValue: items[i].$1 / items[i].$2,
        answerText: '${items[i].$1 * items[i].$3}/${items[i].$2 * items[i].$3}',
        options: strOptions(
          '${items[i].$1 * items[i].$3}/${items[i].$2 * items[i].$3}',
          [
            '${items[i].$1 + items[i].$3}/${items[i].$2 + items[i].$3}',
            '${items[i].$1 * items[i].$3}/${items[i].$2}',
            '${items[i].$1}/${items[i].$2 * items[i].$3}',
          ],
          'g4ef${i + 1}',
        ),
        steps: [
          'Multiply the top and the bottom by the same number, ${items[i].$3}.',
          '${items[i].$1} × ${items[i].$3} = ${items[i].$1 * items[i].$3}, and ${items[i].$2} × ${items[i].$3} = ${items[i].$2 * items[i].$3}.',
          '${items[i].$1}/${items[i].$2} is equivalent to ${items[i].$1 * items[i].$3}/${items[i].$2 * items[i].$3}.',
        ],
        hint: 'Do the same thing to the top and the bottom.',
      ),
  ];
  const missing = [(2, 4, 3), (1, 5, 4), (3, 6, 2), (2, 3, 5)];
  for (var i = 0; i < missing.length; i++) {
    final n = missing[i].$1;
    final d = missing[i].$2;
    final k = missing[i].$3;
    out.add(
      drill(
        id: 'g4efm${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Equivalent fractions',
        question: '$n/$d = ?/${d * k}. What number goes on top?',
        answerValue: (n * k).toDouble(),
        answerText: '${n * k}',
        options: strOptions('${n * k}', [
          '${n * k + 1}',
          '${n * k + 2}',
          '${(n + 1) * k}',
          '${n * k + 5}',
        ], 'g4efm${i + 1}'),
        steps: [
          'The bottom was multiplied by $k, since $d × $k = ${d * k}.',
          'Multiply the top by $k as well: $n × $k = ${n * k}.',
          'The missing top number is ${n * k}.',
        ],
        hint: 'The bottom tells you what to multiply by.',
      ),
    );
  }
  return out;
}

List<MathExercise> _compareFractions() {
  const items = [
    (1, 2, 1, 3, true),
    (3, 4, 2, 3, true),
    (2, 5, 3, 5, false),
    (5, 6, 3, 4, true),
    (1, 4, 2, 5, false),
    (7, 8, 5, 6, true),
    (2, 3, 3, 4, false),
    (4, 5, 7, 10, true),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4cf${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Comparing fractions',
        question: items[i].$5
            ? 'Which fraction is bigger, ${items[i].$1}/${items[i].$2} or ${items[i].$3}/${items[i].$4}?'
            : 'Which fraction is smaller, ${items[i].$1}/${items[i].$2} or ${items[i].$3}/${items[i].$4}?',
        answerValue: items[i].$5
            ? (items[i].$1 * items[i].$4 > items[i].$3 * items[i].$2
                  ? items[i].$1 / items[i].$2
                  : items[i].$3 / items[i].$4)
            : (items[i].$1 * items[i].$4 < items[i].$3 * items[i].$2
                  ? items[i].$1 / items[i].$2
                  : items[i].$3 / items[i].$4),
        answerText: items[i].$5
            ? (items[i].$1 * items[i].$4 > items[i].$3 * items[i].$2
                  ? '${items[i].$1}/${items[i].$2}'
                  : '${items[i].$3}/${items[i].$4}')
            : (items[i].$1 * items[i].$4 < items[i].$3 * items[i].$2
                  ? '${items[i].$1}/${items[i].$2}'
                  : '${items[i].$3}/${items[i].$4}'),
        options: strOptions(
          items[i].$5
              ? (items[i].$1 * items[i].$4 > items[i].$3 * items[i].$2
                    ? '${items[i].$1}/${items[i].$2}'
                    : '${items[i].$3}/${items[i].$4}')
              : (items[i].$1 * items[i].$4 < items[i].$3 * items[i].$2
                    ? '${items[i].$1}/${items[i].$2}'
                    : '${items[i].$3}/${items[i].$4}'),
          [
            items[i].$5
                ? (items[i].$1 * items[i].$4 > items[i].$3 * items[i].$2
                      ? '${items[i].$3}/${items[i].$4}'
                      : '${items[i].$1}/${items[i].$2}')
                : (items[i].$1 * items[i].$4 < items[i].$3 * items[i].$2
                      ? '${items[i].$3}/${items[i].$4}'
                      : '${items[i].$1}/${items[i].$2}'),
            'They are equal',
            'Neither one',
          ],
          'g4cf${i + 1}',
        ),
        steps: [
          'Give both fractions the same bottom: ${items[i].$2 * items[i].$4}.',
          '${items[i].$1}/${items[i].$2} becomes ${items[i].$1 * items[i].$4}/${items[i].$2 * items[i].$4}, and ${items[i].$3}/${items[i].$4} becomes ${items[i].$3 * items[i].$2}/${items[i].$2 * items[i].$4}.',
          items[i].$5
              ? 'The bigger top is ${items[i].$1 * items[i].$4 > items[i].$3 * items[i].$2 ? items[i].$1 * items[i].$4 : items[i].$3 * items[i].$2}, so the bigger fraction is ${items[i].$1 * items[i].$4 > items[i].$3 * items[i].$2 ? '${items[i].$1}/${items[i].$2}' : '${items[i].$3}/${items[i].$4}'}.'
              : 'The smaller top is ${items[i].$1 * items[i].$4 < items[i].$3 * items[i].$2 ? items[i].$1 * items[i].$4 : items[i].$3 * items[i].$2}, so the smaller fraction is ${items[i].$1 * items[i].$4 < items[i].$3 * items[i].$2 ? '${items[i].$1}/${items[i].$2}' : '${items[i].$3}/${items[i].$4}'}.',
        ],
        hint: 'Make the bottoms the same, then compare the tops.',
      ),
  ];
}

List<String> _fracDistractors(int result, int d) {
  return [
    fracStr(result + 1, d),
    result > 1 ? fracStr(result - 1, d) : fracStr(result + 2, d),
    fracStr(result, d * 2),
  ];
}

List<MathExercise> _fracLike() {
  const adds = [(1, 2, 4), (2, 3, 5), (3, 1, 8), (2, 2, 6), (1, 4, 7)];
  const subs = [(5, 2, 6), (7, 3, 8), (4, 1, 5), (9, 4, 10), (6, 2, 7)];
  final out = <MathExercise>[];
  for (var i = 0; i < adds.length; i++) {
    final result = adds[i].$1 + adds[i].$2;
    final d = adds[i].$3;
    final ans = fracStr(result, d);
    out.add(
      drill(
        id: 'g4fla${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Fractions with like denominators',
        question: 'What is ${adds[i].$1}/$d + ${adds[i].$2}/$d?',
        answerValue: result / d,
        answerText: ans,
        options: strOptions(ans, _fracDistractors(result, d), 'g4fla${i + 1}'),
        steps: [
          'When the bottoms match, add the tops only.',
          '${adds[i].$1} + ${adds[i].$2} = $result, and the bottom stays $d.',
          ans == '$result/$d'
              ? 'So the sum is $ans.'
              : 'So the sum is $result/$d, which simplifies to $ans.',
        ],
        hint: 'Only the top number changes.',
      ),
    );
  }
  for (var i = 0; i < subs.length; i++) {
    final result = subs[i].$1 - subs[i].$2;
    final d = subs[i].$3;
    final ans = fracStr(result, d);
    out.add(
      drill(
        id: 'g4fls${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Fractions with like denominators',
        question: 'What is ${subs[i].$1}/$d $minus ${subs[i].$2}/$d?',
        answerValue: result / d,
        answerText: ans,
        options: strOptions(ans, _fracDistractors(result, d), 'g4fls${i + 1}'),
        steps: [
          'When the bottoms match, subtract the tops only.',
          '${subs[i].$1} $minus ${subs[i].$2} = $result, and the bottom stays $d.',
          ans == '$result/$d'
              ? 'So the difference is $ans.'
              : 'So the difference is $result/$d, which simplifies to $ans.',
        ],
        hint: 'Only the top number changes.',
      ),
    );
  }
  return out;
}

List<MathExercise> _decimals() {
  const placeItems = [
    (4, 7, '4 tenths and 7 hundredths'),
    (2, 5, '2 tenths and 5 hundredths'),
    (0, 9, '0 tenths and 9 hundredths'),
    (6, 3, '6 tenths and 3 hundredths'),
    (8, 0, '8 tenths and 0 hundredths'),
    (1, 8, '1 tenth and 8 hundredths'),
  ];
  final out = <MathExercise>[
    for (var i = 0; i < placeItems.length; i++)
      drill(
        id: 'g4dec${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Decimals to hundredths',
        question: 'Write ${placeItems[i].$3} as a decimal.',
        answerValue: (placeItems[i].$1 * 10 + placeItems[i].$2) / 100,
        options: numOptions((placeItems[i].$1 * 10 + placeItems[i].$2) / 100, [
          0.1,
          -0.1,
          1,
          -1,
          0.01,
        ], 'g4dec${i + 1}'),
        steps: [
          'Tenths go in the first place after the decimal point, and hundredths go in the second place.',
          'Put ${placeItems[i].$1} in the tenths place and ${placeItems[i].$2} in the hundredths place.',
          'The decimal is ${fmtNum((placeItems[i].$1 * 10 + placeItems[i].$2) / 100)}.',
        ],
        hint: 'Tenths first, then hundredths.',
      ),
  ];
  // Amounts are stored in hundredths, so 425 means 4.25.
  const ops = [
    (325, 140, true),
    (480, 275, true),
    (605, 320, false),
    (750, 485, false),
    (215, 365, true),
    (920, 675, false),
  ];
  for (var i = 0; i < ops.length; i++) {
    final a = ops[i].$1;
    final b = ops[i].$2;
    final isAdd = ops[i].$3;
    final result = isAdd ? a + b : a - b;
    out.add(
      drill(
        id: 'g4deco${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.number,
        topic: 'Decimals to hundredths',
        question: isAdd
            ? 'What is ${fmtNum(a / 100)} + ${fmtNum(b / 100)}?'
            : 'What is ${fmtNum(a / 100)} $minus ${fmtNum(b / 100)}?',
        answerValue: result / 100,
        options: numOptions(result / 100, [
          0.1,
          -0.1,
          1,
          -1,
          0.5,
        ], 'g4deco${i + 1}'),
        steps: [
          'Line the decimal points up so tenths are under tenths and hundredths are under hundredths.',
          isAdd ? 'Add the hundredths, then the tenths, then the ones.' : 'Subtract the hundredths, then the tenths, then the ones, borrowing when you need to.',
          isAdd
              ? '${fmtNum(a / 100)} + ${fmtNum(b / 100)} = ${fmtNum(result / 100)}.'
              : '${fmtNum(a / 100)} $minus ${fmtNum(b / 100)} = ${fmtNum(result / 100)}.',
        ],
        hint: 'Line the decimal points up first.',
      ),
    );
  }
  return out;
}

List<MathExercise> _patterns() {
  const nextItems = [(3, 4), (5, 6), (40, -5), (2, 7), (96, -8), (11, 9)];
  final out = <MathExercise>[
    for (var i = 0; i < nextItems.length; i++)
      drill(
        id: 'g4pat${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.algebra,
        topic: 'Growing and shrinking patterns',
        question:
            'What comes next in this pattern? ${List.generate(4, (k) => nextItems[i].$1 + nextItems[i].$2 * k).join(', ')}, ...',
        answerValue: (nextItems[i].$1 + nextItems[i].$2 * 4).toDouble(),
        options: numOptions(
          (nextItems[i].$1 + nextItems[i].$2 * 4).toDouble(),
          [1, -1, 5, -5, 10],
          'g4pat${i + 1}',
        ),
        steps: [
          nextItems[i].$2 > 0
              ? 'Each number grows by ${nextItems[i].$2}.'
              : 'Each number shrinks by ${nextItems[i].$2.abs()}.',
          'The last number shown is ${nextItems[i].$1 + nextItems[i].$2 * 3}.',
          nextItems[i].$2 > 0
              ? '${nextItems[i].$1 + nextItems[i].$2 * 3} + ${nextItems[i].$2} = ${nextItems[i].$1 + nextItems[i].$2 * 4}, so the next number is ${nextItems[i].$1 + nextItems[i].$2 * 4}.'
              : '${nextItems[i].$1 + nextItems[i].$2 * 3} $minus ${nextItems[i].$2.abs()} = ${nextItems[i].$1 + nextItems[i].$2 * 4}, so the next number is ${nextItems[i].$1 + nextItems[i].$2 * 4}.',
        ],
        hint: 'Find how much each number changes by.',
      ),
  ];
  const ruleItems = [(4, 3, 5), (7, 5, 6), (50, -6, 5), (9, 4, 6)];
  for (var i = 0; i < ruleItems.length; i++) {
    final start = ruleItems[i].$1;
    final change = ruleItems[i].$2;
    final term = ruleItems[i].$3;
    final ans = start + change * (term - 1);
    out.add(
      drill(
        id: 'g4patr${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.algebra,
        topic: 'Growing and shrinking patterns',
        question: change > 0
            ? 'A pattern starts at $start and the rule is add $change each time. What is the ${ordinal(term)} term?'
            : 'A pattern starts at $start and the rule is subtract ${change.abs()} each time. What is the ${ordinal(term)} term?',
        answerValue: ans.toDouble(),
        options: numOptions(ans.toDouble(), [
          change.toDouble(),
          (-change).toDouble(),
          1,
          -1,
          10,
        ], 'g4patr${i + 1}'),
        steps: [
          'Start at $start. The rule is used ${term - 1} times to reach the ${ordinal(term)} term.',
          change > 0
              ? '$start + $change × ${term - 1} = $start + ${change * (term - 1)}.'
              : '$start $minus ${change.abs()} × ${term - 1} = $start $minus ${change.abs() * (term - 1)}.',
          'The ${ordinal(term)} term is $ans.',
        ],
        hint: 'Count how many steps it takes to reach that term.',
      ),
    );
  }
  return out;
}

List<MathExercise> _equations() {
  final out = <MathExercise>[];
  const addItems = [(8, 7), (13, 9), (6, 15)];
  for (var i = 0; i < addItems.length; i++) {
    final x = addItems[i].$1;
    final a = addItems[i].$2;
    out.add(
      drill(
        id: 'g4eqa${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.algebra,
        topic: 'One step equations',
        question: 'Solve for x. x + $a = ${x + a}',
        answerValue: x.toDouble(),
        options: numOptions(x.toDouble(), [1, -1, 2, -2, 10], 'g4eqa${i + 1}'),
        steps: [
          'Undo the addition by subtracting $a from both sides.',
          'x = ${x + a} $minus $a.',
          'x = $x.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    );
  }
  const subItems = [(17, 6), (23, 9), (15, 8)];
  for (var i = 0; i < subItems.length; i++) {
    final x = subItems[i].$1;
    final a = subItems[i].$2;
    out.add(
      drill(
        id: 'g4eqs${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.algebra,
        topic: 'One step equations',
        question: 'Solve for x. x $minus $a = ${x - a}',
        answerValue: x.toDouble(),
        options: numOptions(x.toDouble(), [1, -1, 2, -2, 10], 'g4eqs${i + 1}'),
        steps: [
          'Undo the subtraction by adding $a to both sides.',
          'x = ${x - a} + $a.',
          'x = $x.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    );
  }
  const multItems = [(7, 6), (9, 4), (12, 5)];
  for (var i = 0; i < multItems.length; i++) {
    final x = multItems[i].$1;
    final a = multItems[i].$2;
    out.add(
      drill(
        id: 'g4eqm${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.algebra,
        topic: 'One step equations',
        question: 'Solve for x. $a × x = ${a * x}',
        answerValue: x.toDouble(),
        options: numOptions(x.toDouble(), [1, -1, 2, -2, 10], 'g4eqm${i + 1}'),
        steps: [
          'Undo the multiplication by dividing both sides by $a.',
          'x = ${a * x} ÷ $a.',
          'x = $x.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    );
  }
  const divItems = [(6, 3), (9, 4), (7, 8)];
  for (var i = 0; i < divItems.length; i++) {
    final x = divItems[i].$1;
    final a = divItems[i].$2;
    out.add(
      drill(
        id: 'g4eqd${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.algebra,
        topic: 'One step equations',
        question: 'Solve for x. x ÷ $a = $x',
        answerValue: (x * a).toDouble(),
        options: numOptions((x * a).toDouble(), [
          1,
          -1,
          2,
          -2,
          10,
        ], 'g4eqd${i + 1}'),
        steps: [
          'Undo the division by multiplying both sides by $a.',
          'The answer for x is $x × $a.',
          'x = ${x * a}.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    );
  }
  return out;
}

List<MathExercise> _graphsTables() {
  final out = <MathExercise>[];
  const datasets = [
    (
      'Pets in a class: dogs 6, cats 9, fish 4, birds 5.',
      [6, 9, 4, 5],
      ['dogs', 'cats', 'fish', 'birds'],
    ),
    (
      'Goals scored: Liam 3, Noah 7, Ava 5, Zoe 7.',
      [3, 7, 5, 7],
      ['Liam', 'Noah', 'Ava', 'Zoe'],
    ),
  ];
  for (var d = 0; d < datasets.length; d++) {
    final intro = datasets[d].$1;
    final v = datasets[d].$2;
    final names = datasets[d].$3;
    final total = v.fold<int>(0, (s, e) => s + e);
    final questions = <(String, int, List<String>)>[
      (
        'How many did the second group, ${names[1]}, show?',
        v[1],
        [
          'Find ${names[1]} in the data.',
          'The value for ${names[1]} is ${v[1]}.',
          'The answer is ${v[1]}.',
        ],
      ),
      (
        'How many do ${names[0]} and ${names[2]} show together?',
        v[0] + v[2],
        [
          '${names[0]} show ${v[0]} and ${names[2]} show ${v[2]}.',
          '${v[0]} + ${v[2]} = ${v[0] + v[2]}.',
          'Together they show ${v[0] + v[2]}.',
        ],
      ),
      (
        'How many more does ${names[1]} show than ${names[0]}?',
        v[1] - v[0],
        [
          '${names[1]} show ${v[1]} and ${names[0]} show ${v[0]}.',
          '${v[1]} $minus ${v[0]} = ${v[1] - v[0]}.',
          '${names[1]} show ${v[1] - v[0]} more.',
        ],
      ),
      (
        'How many are shown in all?',
        total,
        [
          'Add all the values: ${v.join(' + ')}.',
          'The sum is $total.',
          'In all, $total are shown.',
        ],
      ),
    ];
    for (var i = 0; i < questions.length; i++) {
      out.add(
        drill(
          id: 'g4bar$d${i + 1}',
          grade: GradeLevel.four,
          strand: Strand.data,
          topic: 'Reading graphs and tables',
          question: 'A bar graph shows this data. $intro ${questions[i].$1}',
          answerValue: questions[i].$2.toDouble(),
          options: numOptions(questions[i].$2.toDouble(), [
            1,
            -1,
            2,
            -2,
            5,
          ], 'g4bar$d${i + 1}'),
          steps: questions[i].$3,
          hint: 'Read each value from the data first.',
        ),
      );
    }
  }
  const ages = [12, 15, 15, 18, 21, 24];
  final sorted = [...ages]..sort();
  final leafQuestions = <(String, int, List<String>)>[
    (
      'How many ages are in the table?',
      ages.length,
      [
        'Count the leaves in the table: ${ages.length}.',
        'There are ${ages.length} ages in the table.',
      ],
    ),
    (
      'What is the oldest age in the table?',
      sorted.last,
      [
        'The largest value is the last one when the ages are in order: ${sorted.join(', ')}.',
        'The oldest age is ${sorted.last}.',
      ],
    ),
    (
      'What is the difference between the oldest and youngest ages?',
      sorted.last - sorted.first,
      [
        'The oldest age is ${sorted.last} and the youngest age is ${sorted.first}.',
        '${sorted.last} $minus ${sorted.first} = ${sorted.last - sorted.first}.',
        'The difference is ${sorted.last - sorted.first}.',
      ],
    ),
    (
      'How many people in the table are 15 years old?',
      ages.where((a) => a == 15).length,
      [
        'Count how many times 15 appears in ${ages.join(', ')}.',
        'The age 15 appears ${ages.where((a) => a == 15).length} times.',
        '${ages.where((a) => a == 15).length} people are 15 years old.',
      ],
    ),
  ];
  for (var i = 0; i < leafQuestions.length; i++) {
    out.add(
      drill(
        id: 'g4leaf${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.data,
        topic: 'Reading graphs and tables',
        question:
            'A stem and leaf style table lists ages in years: ${ages.join(', ')}. ${leafQuestions[i].$1}',
        answerValue: leafQuestions[i].$2.toDouble(),
        options: numOptions(leafQuestions[i].$2.toDouble(), [
          1,
          -1,
          2,
          -2,
          5,
        ], 'g4leaf${i + 1}'),
        steps: leafQuestions[i].$3,
        hint: 'Use the values listed in the table.',
      ),
    );
  }
  return out;
}

List<MathExercise> _mean() {
  const sets = [
    [4, 6, 8, 6],
    [10, 20, 30, 40],
    [5, 5, 10, 10, 5],
    [12, 8, 10, 10],
    [3, 9, 6, 6, 6],
    [20, 30, 40, 30],
    [7, 9, 8, 8],
    [15, 25, 20, 20, 20],
  ];
  final out = <MathExercise>[];
  for (var i = 0; i < sets.length; i++) {
    final values = sets[i];
    final sum = values.fold<int>(0, (s, e) => s + e);
    final mean = sum ~/ values.length;
    out.add(
      drill(
        id: 'g4mean${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.data,
        topic: 'Finding the mean',
        question: 'What is the mean of these numbers? ${values.join(', ')}',
        answerValue: mean.toDouble(),
        options: numOptions(mean.toDouble(), [
          1,
          -1,
          2,
          -2,
          5,
        ], 'g4mean${i + 1}'),
        steps: [
          'Add all the numbers: ${values.join(' + ')} = $sum.',
          'There are ${values.length} numbers, so divide: $sum ÷ ${values.length} = $mean.',
          'The mean is $mean.',
        ],
        hint: 'Add them all, then divide by how many there are.',
      ),
    );
  }
  return out;
}

List<MathExercise> _probability() {
  const items = [
    (
      'A bag has 2 red marbles and 6 blue marbles. What is the probability of picking a red marble?',
      2,
      8,
    ),
    (
      'A bag has 5 green balls and 5 yellow balls. What is the probability of picking a green ball?',
      5,
      10,
    ),
    (
      'A spinner has 8 equal parts and 3 of them are orange. What is the probability of landing on orange?',
      3,
      8,
    ),
    (
      'A jar has 4 black pens and 2 blue pens. What is the probability of picking a black pen?',
      4,
      6,
    ),
    (
      'A bag has 1 gold coin and 3 silver coins. What is the probability of picking the gold coin?',
      1,
      4,
    ),
    (
      'A spinner has 6 equal parts and 2 of them are purple. What is the probability of landing on purple?',
      2,
      6,
    ),
    (
      'A box has 7 plain cards and 3 star cards. What is the probability of picking a star card?',
      3,
      10,
    ),
    (
      'A bag has 6 white shells and 3 grey shells. What is the probability of picking a white shell?',
      6,
      9,
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4prob${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.data,
        topic: 'Probability',
        question: items[i].$1,
        answerValue: items[i].$2 / items[i].$3,
        answerText: fracStr(items[i].$2, items[i].$3),
        options: strOptions(fracStr(items[i].$2, items[i].$3), [
          fracStr(items[i].$3 - items[i].$2, items[i].$3 + 2),
          fracStr(items[i].$2 + 1, items[i].$3),
          fracStr(items[i].$2, items[i].$3 + 1),
          fracStr(items[i].$2 + 2, items[i].$3),
        ], 'g4prob${i + 1}'),
        steps: [
          'Probability is the number of ways it can happen over the total number of outcomes.',
          'There are ${items[i].$2} wanted outcomes out of ${items[i].$3} outcomes in all, so start with ${items[i].$2}/${items[i].$3}.',
          'In lowest terms, the probability is ${fracStr(items[i].$2, items[i].$3)}.',
        ],
        hint: 'Count the wanted outcomes, then count all outcomes.',
      ),
  ];
}

String _angleKind(int a) {
  if (a < 90) return 'Acute angle';
  if (a == 90) return 'Right angle';
  if (a < 180) return 'Obtuse angle';
  return 'Straight angle';
}

List<MathExercise> _angles() {
  const angles = [30, 45, 90, 120, 150, 80, 180, 95, 60, 135];
  const kinds = [
    'Acute angle',
    'Right angle',
    'Obtuse angle',
    'Straight angle',
  ];
  return [
    for (var i = 0; i < angles.length; i++)
      drill(
        id: 'g4ang${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Angles',
        question: 'What kind of angle measures ${angles[i]}°?',
        answerValue: angles[i].toDouble(),
        answerText: _angleKind(angles[i]),
        options: strOptions(_angleKind(angles[i]), [
          for (final k in kinds)
            if (k != _angleKind(angles[i])) k,
        ], 'g4ang${i + 1}'),
        steps: [
          'A right angle measures 90°. Angles smaller than 90° are acute, angles between 90° and 180° are obtuse, and 180° is a straight angle.',
          angles[i] < 90
              ? '${angles[i]}° is smaller than 90°.'
              : angles[i] == 90
              ? '${angles[i]}° is exactly 90°.'
              : angles[i] < 180
              ? '${angles[i]}° is between 90° and 180°.'
              : '${angles[i]}° is exactly 180°.',
          'The angle that measures ${angles[i]}° is classified as ${_angleKind(angles[i])}.',
        ],
        hint: 'Compare the angle to 90 degrees.',
      ),
  ];
}

List<MathExercise> _symmetry() {
  const shapes = [
    ('a square', 4),
    ('a rectangle', 2),
    ('an equilateral triangle', 3),
    ('a regular pentagon', 5),
    ('the letter H', 2),
  ];
  final out = <MathExercise>[
    for (var i = 0; i < shapes.length; i++)
      drill(
        id: 'g4sym${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Symmetry and transformations',
        question: 'How many lines of symmetry does ${shapes[i].$1} have?',
        answerValue: shapes[i].$2.toDouble(),
        answerText: '${shapes[i].$2}',
        options: strOptions('${shapes[i].$2}', [
          '${shapes[i].$2 + 1}',
          shapes[i].$2 > 1 ? '${shapes[i].$2 - 1}' : '${shapes[i].$2 + 2}',
          '${shapes[i].$2 + 3}',
        ], 'g4sym${i + 1}'),
        steps: [
          'A line of symmetry folds a shape so the two halves match exactly.',
          'Count every fold line that makes the halves match on ${shapes[i].$1}.',
          'It has ${shapes[i].$2} lines of symmetry, so the answer is ${shapes[i].$2}.',
        ],
        hint: 'Picture folding the shape so the halves match.',
      ),
  ];
  const moves = [
    (
      'A shape moves 5 squares to the right and does not turn or flip.',
      'Slide',
    ),
    ('A shape is flipped over a line, like a mirror image.', 'Flip'),
    ('A shape spins around a point until it points a new way.', 'Turn'),
    (
      'A shape moves 3 squares down and keeps the same size and direction.',
      'Slide',
    ),
    ('A shape is mirrored across a vertical line.', 'Flip'),
  ];
  for (var i = 0; i < moves.length; i++) {
    out.add(
      drill(
        id: 'g4tra${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Symmetry and transformations',
        question: '${moves[i].$1} What is this transformation called?',
        answerValue: (i + 1).toDouble(),
        answerText: moves[i].$2,
        options: strOptions(moves[i].$2, [
          for (final t in ['Slide', 'Flip', 'Turn', 'Grow'])
            if (t != moves[i].$2) t,
        ], 'g4tra${i + 1}'),
        steps: [
          'A slide moves a shape without turning it. A flip mirrors it. A turn spins it.',
          moves[i].$1,
          'This transformation is called a ${moves[i].$2.toLowerCase()}: ${moves[i].$2}.',
        ],
        hint: 'Did the shape move, mirror, or spin?',
      ),
    );
  }
  return out;
}

List<MathExercise> _areaPerimVolume() {
  final out = <MathExercise>[];
  const rects = [(8, 5), (7, 4), (9, 6), (12, 3)];
  for (var i = 0; i < rects.length; i++) {
    final l = rects[i].$1;
    final w = rects[i].$2;
    out.add(
      drill(
        id: 'g4area${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Area perimeter and volume',
        question:
            'What is the area of a rectangle that is $l units long and $w units wide, in square units?',
        answerValue: (l * w).toDouble(),
        options: numOptions((l * w).toDouble(), [
          l.toDouble(),
          -l.toDouble(),
          10,
          -10,
          2,
        ], 'g4area${i + 1}'),
        steps: [
          'Area of a rectangle is length times width.',
          '$l × $w = ${l * w}.',
          'The area is ${l * w} square units.',
        ],
        hint: 'Multiply the length by the width.',
      ),
    );
  }
  for (var i = 0; i < rects.length; i++) {
    final l = rects[i].$1;
    final w = rects[i].$2;
    out.add(
      drill(
        id: 'g4per${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Area perimeter and volume',
        question:
            'What is the perimeter of a rectangle that is $l units long and $w units wide?',
        answerValue: (2 * (l + w)).toDouble(),
        options: numOptions((2 * (l + w)).toDouble(), [
          2,
          -2,
          10,
          -10,
          4,
        ], 'g4per${i + 1}'),
        steps: [
          'Perimeter is the distance all the way around: add all four sides.',
          '$l + $w + $l + $w = ${2 * (l + w)}.',
          'The perimeter is ${2 * (l + w)} units.',
        ],
        hint: 'Add all four sides.',
      ),
    );
  }
  const boxes = [(3, 2, 4), (5, 2, 2), (4, 3, 3), (6, 2, 5)];
  for (var i = 0; i < boxes.length; i++) {
    final l = boxes[i].$1;
    final w = boxes[i].$2;
    final h = boxes[i].$3;
    out.add(
      drill(
        id: 'g4vol${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Area perimeter and volume',
        question:
            'A box shape is made of unit cubes. It is $l cubes long, $w cubes wide, and $h cubes tall. How many cubes are there in all?',
        answerValue: (l * w * h).toDouble(),
        options: numOptions((l * w * h).toDouble(), [
          l.toDouble(),
          -l.toDouble(),
          10,
          -10,
          6,
        ], 'g4vol${i + 1}'),
        steps: [
          'One layer has $l × $w = ${l * w} cubes.',
          'There are $h layers, so multiply: ${l * w} × $h = ${l * w * h}.',
          'There are ${l * w * h} cubes in all.',
        ],
        hint: 'Find the cubes in one layer, then multiply by the layers.',
      ),
    );
  }
  return out;
}

List<MathExercise> _metric() {
  // Each item: value, multiplier or divisor, unit words, dividing flag.
  const items = [
    (5, 10, 'centimetres', 'millimetres', false),
    (3, 100, 'metres', 'centimetres', false),
    (2, 1000, 'kilometres', 'metres', false),
    (4, 1000, 'litres', 'millilitres', false),
    (700, 100, 'millimetres', 'centimetres', true),
    (600, 100, 'centimetres', 'metres', true),
    (5000, 1000, 'metres', 'kilometres', true),
    (9000, 1000, 'millilitres', 'litres', true),
    (8, 10, 'centimetres', 'millimetres', false),
    (6, 100, 'metres', 'centimetres', false),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g4met${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.spatial,
        topic: 'Metric conversions',
        question:
            'How many ${items[i].$4} are in ${items[i].$1} ${items[i].$3}?',
        answerValue:
            (items[i].$5
                    ? items[i].$1 ~/ items[i].$2
                    : items[i].$1 * items[i].$2)
                .toDouble(),
        options: numOptions(
          (items[i].$5 ? items[i].$1 ~/ items[i].$2 : items[i].$1 * items[i].$2)
              .toDouble(),
          [10, -10, 100, -100, 1],
          'g4met${i + 1}',
        ),
        steps: [
          'To change ${items[i].$3} to ${items[i].$4}, use the conversion number ${items[i].$2}.',
          items[i].$5
              ? '${items[i].$1} ÷ ${items[i].$2} = ${items[i].$1 ~/ items[i].$2}.'
              : '${items[i].$1} × ${items[i].$2} = ${items[i].$1 * items[i].$2}.',
          items[i].$5
              ? '${items[i].$1} ${items[i].$3} is ${items[i].$1 ~/ items[i].$2} ${items[i].$4}.'
              : '${items[i].$1} ${items[i].$3} is ${items[i].$1 * items[i].$2} ${items[i].$4}.',
        ],
        hint: 'Think of how the two units compare in size.',
      ),
  ];
}

List<String> _moneyOptions(double answer, List<double> deltas, String id) {
  return strOptions('\$${fmtNum(answer)}', [
    for (final d in deltas) '\$${fmtNum(answer + d)}',
  ], id);
}

/// Money text that keeps cents when the amount is not a whole
/// number of dollars, so one dollar and fifty cents shows $1.50.
String _moneyText(double v) => v == v.truncateToDouble()
    ? '\$${fmtNum(v)}'
    : '\$${v.toStringAsFixed(2)}';

List<MathExercise> _money() {
  final out = <MathExercise>[];
  // Amounts are stored in cents, so 1250 means 12 dollars and 50 cents.
  const totals = [(1250, 725), (3400, 1550), (1999, 2001), (5675, 3225)];
  for (var i = 0; i < totals.length; i++) {
    final sum = totals[i].$1 + totals[i].$2;
    out.add(
      drill(
        id: 'g4mon${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Money and making change',
        question:
            'A toy costs \$${fmtNum(totals[i].$1 / 100)} and a book costs \$${fmtNum(totals[i].$2 / 100)}. What is the total cost?',
        answerValue: sum / 100,
        answerText: '\$${fmtNum(sum / 100)}',
        options: _moneyOptions(sum / 100, [1, -1, 10], 'g4mon${i + 1}'),
        steps: [
          'Add the two costs, lining up the decimal points.',
          '\$${fmtNum(totals[i].$1 / 100)} + \$${fmtNum(totals[i].$2 / 100)} = \$${fmtNum(sum / 100)}.',
          'The total cost is \$${fmtNum(sum / 100)}.',
        ],
        hint: 'Add the costs like decimals.',
      ),
    );
  }
  const changes = [(50, 3275), (100, 6840), (20, 1275), (100, 4350)];
  for (var i = 0; i < changes.length; i++) {
    final paid = changes[i].$1;
    final cost = changes[i].$2;
    final change = paid * 100 - cost;
    out.add(
      drill(
        id: 'g4chg${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Money and making change',
        question:
            'You pay for a \$${fmtNum(cost / 100)} item with a \$$paid bill. How much change do you get?',
        answerValue: change / 100,
        answerText: '\$${fmtNum(change / 100)}',
        options: _moneyOptions(change / 100, [1, -1, 5], 'g4chg${i + 1}'),
        steps: [
          'Change is what is left after paying: subtract the cost from the money you handed over.',
          '\$$paid $minus \$${fmtNum(cost / 100)} = \$${fmtNum(change / 100)}.',
          'The change is \$${fmtNum(change / 100)}.',
        ],
        hint: 'Subtract the cost from the amount paid.',
      ),
    );
  }
  const percents = [(50, 80), (25, 60), (10, 120), (50, 240)];
  for (var i = 0; i < percents.length; i++) {
    final p = percents[i].$1;
    final dollars = percents[i].$2;
    final ans = dollars * p ~/ 100;
    out.add(
      drill(
        id: 'g4mpc${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Money and making change',
        question: 'What is $p% of \$$dollars?',
        answerValue: ans.toDouble(),
        answerText: '\$$ans',
        options: _moneyOptions(ans.toDouble(), [5, -5, 10], 'g4mpc${i + 1}'),
        steps: [
          p == 50
              ? '50% means one half, so find half of \$$dollars.'
              : p == 25
              ? '25% means one quarter, so find one quarter of \$$dollars.'
              : '10% means one tenth, so find one tenth of \$$dollars.',
          '\$$dollars gives $p% as \$$ans.',
          '$p% of \$$dollars is \$$ans.',
        ],
        hint: 'Think of the percent as a fraction of 100.',
      ),
    );
  }
  return out;
}

List<MathExercise> _unitRatesBudgets() {
  final out = <MathExercise>[];
  const rates = [(12, 4), (20, 5), (18, 3), (24, 6)];
  for (var i = 0; i < rates.length; i++) {
    final total = rates[i].$1;
    final count = rates[i].$2;
    final each = total ~/ count;
    out.add(
      drill(
        id: 'g4rate${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Unit rates and budgets',
        question:
            'A pack of $count pens costs \$$total. What does one pen cost?',
        answerValue: each.toDouble(),
        answerText: '\$$each',
        options: _moneyOptions(each.toDouble(), [1, -1, 2], 'g4rate${i + 1}'),
        steps: [
          'Divide the total cost by the number of pens.',
          '\$$total ÷ $count = \$$each.',
          'One pen costs \$$each.',
        ],
        hint: 'Share the total cost equally.',
      ),
    );
  }
  const best = [(4, 8, 6, 9), (5, 10, 4, 12), (3, 6, 6, 18)];
  for (var i = 0; i < best.length; i++) {
    final countA = best[i].$1;
    final costA = best[i].$2;
    final countB = best[i].$3;
    final costB = best[i].$4;
    final eachA = costA / countA;
    final eachB = costB / countB;
    final lower = eachA < eachB ? eachA : eachB;
    out.add(
      drill(
        id: 'g4best${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Unit rates and budgets',
        question:
            'Pack A has $countA items for \$$costA. Pack B has $countB items for \$$costB. What is the lower cost for one item?',
        answerValue: lower,
        answerText: _moneyText(lower),
        options: strOptions(_moneyText(lower), [
          _moneyText(lower + 1),
          _moneyText(lower + 2),
          _moneyText(lower + 3),
        ], 'g4best${i + 1}'),
        steps: [
          'Pack A costs \$$costA ÷ $countA = ${_moneyText(eachA)} for one item.',
          'Pack B costs \$$costB ÷ $countB = ${_moneyText(eachB)} for one item.',
          'The lower cost for one item is ${_moneyText(lower)}.',
        ],
        hint: 'Find the cost of one item in each pack.',
      ),
    );
  }
  const budgets = [(100, 35, 28), (150, 47, 63), (200, 86, 59), (120, 44, 37)];
  for (var i = 0; i < budgets.length; i++) {
    final budget = budgets[i].$1;
    final left = budget - budgets[i].$2 - budgets[i].$3;
    out.add(
      drill(
        id: 'g4bud${i + 1}',
        grade: GradeLevel.four,
        strand: Strand.financial,
        topic: 'Unit rates and budgets',
        question:
            'Sam has a budget of \$$budget. He spends \$${budgets[i].$2} on food and \$${budgets[i].$3} on supplies. How much money is left?',
        answerValue: left.toDouble(),
        answerText: '\$$left',
        options: _moneyOptions(left.toDouble(), [5, -5, 10], 'g4bud${i + 1}'),
        steps: [
          'Add the spending first: \$${budgets[i].$2} + \$${budgets[i].$3} = \$${budgets[i].$2 + budgets[i].$3}.',
          'Take that away from the budget: \$$budget $minus \$${budgets[i].$2 + budgets[i].$3} = \$$left.',
          'Sam has \$$left left.',
        ],
        hint: 'Add the spending, then subtract it from the budget.',
      ),
    );
  }
  return out;
}

List<MathExercise> get grade4WordProblems => [
  wordProblem(
    id: 'g4w1',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Multi step story',
    question:
        'Lena has 3 bags with ${125} stickers in each bag. She gives ${148} stickers to her friend. How many stickers does she have left?',
    answerValue: (3 * 125 - 148).toDouble(),
    steps: [
      'First work out how many stickers she had: 3 × 125 = ${3 * 125}.',
      'Then take away what she gave: ${3 * 125} $minus 148 = ${3 * 125 - 148}.',
      'Lena has ${3 * 125 - 148} stickers left.',
    ],
    hint: 'Work out the total first, then subtract.',
  ),
  wordProblem(
    id: 'g4w2',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Division in a story',
    question:
        'There are ${95} cookies to pack into boxes of ${6}. How many full boxes can be packed?',
    answerValue: (95 ~/ 6).toDouble(),
    steps: [
      'Divide the cookies by the box size: 95 ÷ 6 = ${95 ~/ 6} remainder ${95 % 6}.',
      'Only full boxes count, and the remainder cookies do not fill a box.',
      '${95 ~/ 6} full boxes can be packed.',
    ],
    hint: 'Divide, and think about what the remainder means.',
  ),
  wordProblem(
    id: 'g4w3',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Fractions in a story',
    question:
        'A pizza is cut into ${8} equal slices. Omar eats ${3} slices and his sister eats ${2} slices. How many slices are left?',
    answerValue: (8 - 3 - 2).toDouble(),
    steps: [
      'Add the slices eaten: 3 + 2 = ${3 + 2} slices.',
      'Take them from the whole pizza: 8 $minus ${3 + 2} = ${8 - 3 - 2} slices.',
      'There are ${8 - 3 - 2} slices left.',
    ],
    hint: 'Add up what is gone first.',
  ),
  wordProblem(
    id: 'g4w4',
    grade: GradeLevel.four,
    strand: Strand.financial,
    topic: 'Money in a story',
    question:
        'Tickets cost \$${9} each. A family buys ${4} tickets and pays with \$${50}. How much change do they get?',
    answerValue: (50 - 4 * 9).toDouble(),
    answerText: '\$${50 - 4 * 9}',
    steps: [
      'Four tickets cost 4 × \$9 = \$${4 * 9}.',
      'Take that from what they paid with: \$50 $minus \$${4 * 9} = \$${50 - 4 * 9}.',
      'The family gets \$${50 - 4 * 9} change.',
    ],
    hint: 'Work out the total cost first.',
  ),
  wordProblem(
    id: 'g4w5',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Decimals in a story',
    question:
        'A jug holds ${2.5} litres of juice. Sam pours out ${0.5} litres, then adds ${1.5} litres. How many litres are in the jug now?',
    answerValue: 2.5 - 0.5 + 1.5,
    steps: [
      'After pouring out: 2.5 $minus 0.5 = ${fmtNum(2.5 - 0.5)} litres.',
      'After adding: ${fmtNum(2.5 - 0.5)} + 1.5 = ${fmtNum(2.5 - 0.5 + 1.5)} litres.',
      'The jug holds ${fmtNum(2.5 - 0.5 + 1.5)} litres now.',
    ],
    hint: 'Take it one step at a time.',
  ),
  wordProblem(
    id: 'g4w6',
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Area in a story',
    question:
        'A garden is ${7} metres long and ${4} metres wide. What is its area in square metres?',
    answerValue: (7 * 4).toDouble(),
    steps: [
      'Area is length times width.',
      '7 × 4 = ${7 * 4}.',
      'The area is ${7 * 4} square metres.',
    ],
    hint: 'Multiply the length by the width.',
  ),
  wordProblem(
    id: 'g4w7',
    grade: GradeLevel.four,
    strand: Strand.algebra,
    topic: 'Patterns in a story',
    question:
        'Mia saves \$${6} every week. She starts with \$${10}. How much money will she have after ${5} weeks?',
    answerValue: (10 + 6 * 5).toDouble(),
    answerText: '\$${10 + 6 * 5}',
    steps: [
      'In 5 weeks she saves 6 × 5 = \$${6 * 5}.',
      'Add what she started with: \$10 + \$${6 * 5} = \$${10 + 6 * 5}.',
      'Mia will have \$${10 + 6 * 5}.',
    ],
    hint: 'Multiply the weekly saving by the weeks first.',
  ),
  wordProblem(
    id: 'g4w8',
    grade: GradeLevel.four,
    strand: Strand.algebra,
    topic: 'Coding in a story',
    question:
        'A robot program has a block of ${4} commands that repeats ${6} times, then ${3} extra commands at the end. How many commands run in all?',
    answerValue: (4 * 6 + 3).toDouble(),
    steps: [
      'The repeated block runs 4 × 6 = ${4 * 6} commands.',
      'Add the extra commands at the end: ${4 * 6} + 3 = ${4 * 6 + 3}.',
      '${4 * 6 + 3} commands run in all.',
    ],
    hint: 'Work out the repeated block first.',
  ),
  wordProblem(
    id: 'g4w9',
    grade: GradeLevel.four,
    strand: Strand.algebra,
    topic: 'Coding in a story',
    question:
        'A program plays music for ${4} minutes while lights flash at the same time for those ${4} minutes. Then the robot moves for ${2} minutes. How many minutes does the whole program last?',
    answerValue: (4 + 2).toDouble(),
    steps: [
      'Events that happen at the same time do not add extra minutes, so the music and lights together take 4 minutes.',
      'Add the moving time after them: 4 + 2 = ${4 + 2} minutes.',
      'The whole program lasts ${4 + 2} minutes.',
    ],
    hint: 'Events at the same time share their minutes.',
  ),
  wordProblem(
    id: 'g4w10',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Percent in a story',
    question:
        'A grid has ${100} squares and ${35} of them are shaded. What percent of the grid is shaded?',
    answerValue: 35,
    answerText: '35%',
    steps: [
      'Percent means out of 100.',
      'The grid has 100 squares and 35 are shaded.',
      'The shaded part is 35%.',
    ],
    hint: 'The grid already has 100 squares.',
  ),
  wordProblem(
    id: 'g4w11',
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Mean in a story',
    question:
        'A team scores ${8}, ${12}, ${10}, and ${10} points in four games. What is the mean score?',
    answerValue: ((8 + 12 + 10 + 10) ~/ 4).toDouble(),
    steps: [
      'Add the scores: 8 + 12 + 10 + 10 = ${8 + 12 + 10 + 10}.',
      'Divide by the number of games: ${8 + 12 + 10 + 10} ÷ 4 = ${(8 + 12 + 10 + 10) ~/ 4}.',
      'The mean score is ${(8 + 12 + 10 + 10) ~/ 4}.',
    ],
    hint: 'Add all the scores, then divide by 4.',
  ),
  wordProblem(
    id: 'g4w12',
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Metric units in a story',
    question:
        'A ribbon is ${3} metres long. Ana cuts off ${120} centimetres. How many centimetres of ribbon are left?',
    answerValue: (3 * 100 - 120).toDouble(),
    steps: [
      'Change metres to centimetres: 3 × 100 = ${3 * 100} centimetres.',
      'Take away what was cut: ${3 * 100} $minus 120 = ${3 * 100 - 120}.',
      '${3 * 100 - 120} centimetres are left.',
    ],
    hint: 'Change both amounts to the same unit first.',
  ),
  wordProblem(
    id: 'g4w13',
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Volume in a story',
    question:
        'A tower of cubes has ${4} layers. Each layer has ${3} rows of ${2} cubes. How many cubes are in the tower?',
    answerValue: (4 * 3 * 2).toDouble(),
    steps: [
      'Each layer has 3 × 2 = ${3 * 2} cubes.',
      'Multiply by the layers: ${3 * 2} × 4 = ${4 * 3 * 2}.',
      'The tower has ${4 * 3 * 2} cubes.',
    ],
    hint: 'Find the cubes in one layer first.',
  ),
  wordProblem(
    id: 'g4w14',
    grade: GradeLevel.four,
    strand: Strand.financial,
    topic: 'Budgets in a story',
    question:
        'Noah has \$${80} for a party. He spends \$${27} on snacks and \$${18} on decorations. How much money does he have left?',
    answerValue: (80 - 27 - 18).toDouble(),
    answerText: '\$${80 - 27 - 18}',
    steps: [
      'Add the spending: \$27 + \$18 = \$${27 + 18}.',
      'Take it from his money: \$80 $minus \$${27 + 18} = \$${80 - 27 - 18}.',
      'Noah has \$${80 - 27 - 18} left.',
    ],
    hint: 'Add the spending first, then subtract.',
  ),
  wordProblem(
    id: 'g4w15',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Multiplication in a story',
    question:
        'A bakery packs ${24} muffins on each tray. How many muffins are on ${6} trays?',
    answerValue: (24 * 6).toDouble(),
    steps: [
      'Each tray holds 24 muffins and there are 6 trays.',
      '24 × 6 = ${24 * 6}.',
      'There are ${24 * 6} muffins.',
    ],
    hint: 'Multiply the trays by the muffins on each tray.',
  ),
  wordProblem(
    id: 'g4w16',
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Adding in a story',
    question:
        'A school collects ${fmtInt(1245)} cans in May and ${fmtInt(2378)} cans in June. How many cans were collected in all?',
    answerValue: (1245 + 2378).toDouble(),
    steps: [
      'Add the two months together.',
      '1245 + 2378 = ${1245 + 2378}.',
      'The school collected ${1245 + 2378} cans in all.',
    ],
    hint: 'Add column by column.',
  ),
];
