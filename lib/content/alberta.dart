// Alberta sample pack. A small working set of PAT style
// content proving a second province pack loads beside the
// Ontario content. Full Alberta coverage lands in Phase 3.
// Answers are computed from the operands, never typed twice.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get albertaExercises => [
      ..._abMult(),
      ..._abDecimals(),
      ..._abFactors(),
      ..._abPercent(),
      ..._abWordProblems(),
    ];

List<MathExercise> _abMult() {
  const pairs = [(23, 14), (36, 12), (27, 15), (42, 13), (18, 24), (31, 16), (25, 25), (47, 11)];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'abmul${i + 1}',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication strategies',
        question:
            'Use a strategy to solve ${pairs[i].$1} × ${pairs[i].$2}. What is the product?',
        answerValue: (pairs[i].$1 * pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 * pairs[i].$2).toDouble(),
          [10, -10, 20, -20, 2],
          'abmul${i + 1}',
        ),
        steps: multSteps2x2(pairs[i].$1, pairs[i].$2),
        hint: 'Break one factor apart and multiply in parts.',
      ),
  ];
}

List<MathExercise> _abDecimals() {
  const values = [(3, 47), (5, 8), (12, 305), (7, 62), (20, 415), (9, 99), (15, 275), (4, 36)];
  return [
    for (var i = 0; i < values.length; i++)
      drill(
        id: 'abdec${i + 1}',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimal place value',
        question:
            'What is ${values[i].$1} dollars and ${values[i].$2} cents written as a decimal number of dollars?',
        answerValue: values[i].$1 + values[i].$2 / 100,
        answerText: fmtNum(values[i].$1 + values[i].$2 / 100),
        options: numOptions(
          values[i].$1 + values[i].$2 / 100,
          [0.1, -0.1, 1, -1, 0.01],
          'abdec${i + 1}',
        ),
        steps: [
          'Cents are hundredths of a dollar, so ${values[i].$2} cents is ${fmtNum(values[i].$2 / 100)} dollars.',
          'Add the whole dollars: ${values[i].$1} + ${fmtNum(values[i].$2 / 100)} = ${fmtNum(values[i].$1 + values[i].$2 / 100)}.',
          'The decimal is ${fmtNum(values[i].$1 + values[i].$2 / 100)}.',
        ],
        hint: 'Two decimal places hold the cents.',
      ),
  ];
}

List<MathExercise> _abFactors() {
  const items = [(36, 6), (48, 8), (45, 9), (28, 7), (54, 6), (42, 7), (63, 9), (32, 8)];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'abfac${i + 1}',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Factors and multiples',
        question:
            'How many groups of ${items[i].$2} can be made from ${items[i].$1} with none left over?',
        answerValue: (items[i].$1 ~/ items[i].$2).toDouble(),
        options: numOptions(
          (items[i].$1 ~/ items[i].$2).toDouble(),
          [1, -1, 2, -2, 3],
          'abfac${i + 1}',
        ),
        steps: divSteps(items[i].$1, items[i].$2),
        hint: 'Divide and check that the remainder is zero.',
      ),
  ];
}

List<MathExercise> _abPercent() {
  const items = [(50, 200), (25, 80), (10, 60), (75, 400), (20, 150), (40, 250), (5, 40), (60, 300)];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'abpct${i + 1}',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Percent and ratio',
        question:
            'What is ${items[i].$1} percent of ${items[i].$2}?',
        answerValue: items[i].$1 * items[i].$2 / 100,
        options: numOptions(
          items[i].$1 * items[i].$2 / 100,
          [5, -5, 10, -10, 1],
          'abpct${i + 1}',
        ),
        steps: [
          '${items[i].$1} percent means ${items[i].$1} out of every 100.',
          'One percent of ${items[i].$2} is ${fmtNum(items[i].$2 / 100)}.',
          '${items[i].$1} × ${fmtNum(items[i].$2 / 100)} = ${fmtNum(items[i].$1 * items[i].$2 / 100)}.',
          'The answer is ${fmtNum(items[i].$1 * items[i].$2 / 100)}.',
        ],
        hint: 'Find one percent first, then multiply.',
      ),
  ];
}

List<MathExercise> _abWordProblems() {
  const items = [(6, 24), (9, 15), (7, 32), (8, 19)];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'abwp${i + 1}',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication strategies',
        question:
            'A Calgary school orders ${items[i].$1} boxes of pencils with ${items[i].$2} pencils in each box. How many pencils is that in all?',
        answerValue: (items[i].$1 * items[i].$2).toDouble(),
        steps: multSteps2x1(items[i].$2, items[i].$1).isEmpty
            ? [
                'Multiply ${items[i].$1} × ${items[i].$2}.',
                'The answer is ${items[i].$1 * items[i].$2}.',
              ]
            : [
                'Multiply ${items[i].$1} × ${items[i].$2}.',
                'The answer is ${items[i].$1 * items[i].$2}.',
              ],
        hint: 'Multiply the number of boxes by the pencils in each box.',
      ),
  ];
}
