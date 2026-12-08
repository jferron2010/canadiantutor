// More grade 3 drills, Ontario Mathematics 2020. These deepen
// every grade 3 topic pool with new question shapes: missing
// value forms, comparison forms, ordering and story forms, and
// error spotting forms. Answers are computed from the operands,
// never typed twice. All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade3MoreDrills => [
      ..._pvMore(),
      ..._addMore(),
      ..._subMore(),
      ..._multMore(),
      ..._divMore(),
      ..._fracSetMore(),
      ..._fracWholeMore(),
      ..._patMore(),
      ..._eqMore(),
      ..._barMore(),
      ..._picMore(),
      ..._probMore(),
      ..._areaMore(),
      ..._perMore(),
      ..._massMore(),
      ..._capMore(),
      ..._addMoneyMore(),
      ..._budMore(),
      ..._chgMore(),
    ];

String _money(int cents) =>
    '\$${cents ~/ 100}.${(cents % 100).toString().padLeft(2, '0')}';

List<String> _addStepsM(int a, int b) {
  final parts = <int>[
    if ((b ~/ 100) * 100 > 0) (b ~/ 100) * 100,
    if (((b ~/ 10) % 10) * 10 > 0) ((b ~/ 10) % 10) * 10,
    if (b % 10 > 0) b % 10,
  ];
  final steps = <String>['Split $b into its parts: ${parts.join(', ')}.'];
  var running = a;
  for (final part in parts) {
    steps.add('$running + $part = ${running + part}.');
    running += part;
  }
  steps.add('$a + $b = ${a + b}.');
  return steps;
}

List<String> _subStepsM(int a, int b) {
  final parts = <int>[
    if ((b ~/ 100) * 100 > 0) (b ~/ 100) * 100,
    if (((b ~/ 10) % 10) * 10 > 0) ((b ~/ 10) % 10) * 10,
    if (b % 10 > 0) b % 10,
  ];
  final steps = <String>['Split $b into its parts: ${parts.join(', ')}.'];
  var running = a;
  for (final part in parts) {
    steps.add('$running $minus $part = ${running - part}.');
    running -= part;
  }
  steps.add('$a $minus $b = ${a - b}.');
  return steps;
}

List<String> _fracStepsM(int n, int d, String lastLine) {
  final steps = <String>[
    'The bottom number counts the equal parts or items: $d.',
    'The top number counts the parts or items described: $n.',
  ];
  if (fracStr(n, d) != '$n/$d') {
    steps.add('$n/$d simplifies to ${fracStr(n, d)}.');
  }
  steps.add(lastLine);
  return steps;
}

List<MathExercise> _pvMore() {
  const onesNums = [423, 658, 917];
  const valueNums = [523, 846, 371];
  const buildItems = [(4, 6, 2), (7, 3, 9)];
  const greaterPairs = [(486, 468), (725, 752)];
  const moreNums = [348, 571];
  return [
    for (var i = 0; i < onesNums.length; i++)
      drill(
        id: 'x3pv${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question: 'What is the ones digit in ${onesNums[i]}?',
        answerValue: (onesNums[i] % 10).toDouble(),
        options: numOptions(
          (onesNums[i] % 10).toDouble(),
          [1, -1, 2, -2],
          'x3pv${i + 1}',
        ),
        steps: [
          'Read the places from the right: ones, then tens, then hundreds.',
          'The digit in the ones place of ${onesNums[i]} is ${onesNums[i] % 10}.',
        ],
        hint: 'The ones digit is the last digit on the right.',
      ),
    for (var i = 0; i < valueNums.length; i++)
      drill(
        id: 'x3pv${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'What is the value of the hundreds digit in ${valueNums[i]}?',
        answerValue: ((valueNums[i] ~/ 100) * 100).toDouble(),
        options: numOptions(
          ((valueNums[i] ~/ 100) * 100).toDouble(),
          [100, -100, 10, -10],
          'x3pv${i + 4}',
        ),
        steps: [
          'The hundreds digit in ${valueNums[i]} is ${valueNums[i] ~/ 100}.',
          'Each hundred is worth 100, so ${valueNums[i] ~/ 100} × 100 = ${(valueNums[i] ~/ 100) * 100}.',
          'The value of the hundreds digit is ${(valueNums[i] ~/ 100) * 100}.',
        ],
        hint: 'A digit in the hundreds place stands for hundreds.',
      ),
    for (var i = 0; i < buildItems.length; i++)
      drill(
        id: 'x3pv${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'A number has ${buildItems[i].$1} hundreds, ${buildItems[i].$2} tens, and ${buildItems[i].$3} ones. What is the number?',
        answerValue:
            (buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3)
                .toDouble(),
        options: numOptions(
          (buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3)
              .toDouble(),
          [10, -10, 100, -100, 1],
          'x3pv${i + 7}',
        ),
        steps: [
          '${buildItems[i].$1} hundreds make ${buildItems[i].$1 * 100}. ${buildItems[i].$2} tens make ${buildItems[i].$2 * 10}.',
          '${buildItems[i].$1 * 100} + ${buildItems[i].$2 * 10} + ${buildItems[i].$3} = ${buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3}.',
          'The number is ${buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3}.',
        ],
        hint: 'Put the hundreds, tens, and ones together.',
      ),
    for (var i = 0; i < greaterPairs.length; i++)
      drill(
        id: 'x3pv${i + 9}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'Which number is greater, ${greaterPairs[i].$1} or ${greaterPairs[i].$2}?',
        answerValue: (greaterPairs[i].$1 > greaterPairs[i].$2
                ? greaterPairs[i].$1
                : greaterPairs[i].$2)
            .toDouble(),
        options: strOptions(
          fmtNum((greaterPairs[i].$1 > greaterPairs[i].$2
                  ? greaterPairs[i].$1
                  : greaterPairs[i].$2)
              .toDouble()),
          [
            fmtNum((greaterPairs[i].$1 < greaterPairs[i].$2
                    ? greaterPairs[i].$1
                    : greaterPairs[i].$2)
                .toDouble()),
            fmtNum(((greaterPairs[i].$1 > greaterPairs[i].$2
                        ? greaterPairs[i].$1
                        : greaterPairs[i].$2) +
                    100)
                .toDouble()),
            fmtNum(((greaterPairs[i].$1 > greaterPairs[i].$2
                        ? greaterPairs[i].$1
                        : greaterPairs[i].$2) -
                    100)
                .toDouble()),
          ],
          'x3pv${i + 9}',
        ),
        steps: [
          'Compare place by place from the left, hundreds first, then tens, then ones.',
          'The greater number is ${greaterPairs[i].$1 > greaterPairs[i].$2 ? greaterPairs[i].$1 : greaterPairs[i].$2}.',
        ],
        hint: 'Compare the hundreds, then the tens, then the ones.',
      ),
    for (var i = 0; i < moreNums.length; i++)
      drill(
        id: 'x3pv${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question: 'What number is 100 more than ${moreNums[i]}?',
        answerValue: (moreNums[i] + 100).toDouble(),
        options: numOptions(
          (moreNums[i] + 100).toDouble(),
          [10, -10, 100, -100, 1],
          'x3pv${i + 11}',
        ),
        steps: [
          'Adding 100 raises the hundreds digit by 1.',
          '${moreNums[i]} + 100 = ${moreNums[i] + 100}.',
          'The number 100 more than ${moreNums[i]} is ${moreNums[i] + 100}.',
        ],
        hint: 'Only the hundreds digit changes.',
      ),
  ];
}

List<MathExercise> _addMore() {
  const missingPairs = [(318, 754), (426, 831), (257, 689), (534, 927)];
  const comparePairs = [
    (246, 318, 189, 264),
    (375, 248, 296, 187),
    (458, 167, 234, 389),
  ];
  const storyItems = [
    ('Maya', 386, 274),
    ('Liam', 459, 328),
    ('Sara', 517, 246),
  ];
  const errorPairs = [(368, 457), (594, 268)];
  const tripleItems = [(245, 136, 218), (317, 254, 189)];
  return [
    for (var i = 0; i < missingPairs.length; i++)
      drill(
        id: 'x3add${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'What number is missing? ${missingPairs[i].$1} + ? = ${missingPairs[i].$2}',
        answerValue: (missingPairs[i].$2 - missingPairs[i].$1).toDouble(),
        options: numOptions(
          (missingPairs[i].$2 - missingPairs[i].$1).toDouble(),
          [10, -10, 100, -100, 1],
          'x3add${i + 1}',
        ),
        steps: [
          'Take the known number away from the total.',
          '${missingPairs[i].$2} $minus ${missingPairs[i].$1} = ${missingPairs[i].$2 - missingPairs[i].$1}.',
          'The missing number is ${missingPairs[i].$2 - missingPairs[i].$1}.',
        ],
        hint: 'Subtraction undoes addition.',
      ),
    for (var i = 0; i < comparePairs.length; i++)
      drill(
        id: 'x3add${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'Which sum is greater, ${comparePairs[i].$1} + ${comparePairs[i].$2} or ${comparePairs[i].$3} + ${comparePairs[i].$4}?',
        answerValue: ((comparePairs[i].$1 + comparePairs[i].$2) >
                (comparePairs[i].$3 + comparePairs[i].$4)
            ? (comparePairs[i].$1 + comparePairs[i].$2)
            : (comparePairs[i].$3 + comparePairs[i].$4))
            .toDouble(),
        options: strOptions(
          fmtNum(((comparePairs[i].$1 + comparePairs[i].$2) >
                      (comparePairs[i].$3 + comparePairs[i].$4)
                  ? (comparePairs[i].$1 + comparePairs[i].$2)
                  : (comparePairs[i].$3 + comparePairs[i].$4))
              .toDouble()),
          [
            fmtNum(((comparePairs[i].$1 + comparePairs[i].$2) <
                        (comparePairs[i].$3 + comparePairs[i].$4)
                    ? (comparePairs[i].$1 + comparePairs[i].$2)
                    : (comparePairs[i].$3 + comparePairs[i].$4))
                .toDouble()),
            fmtNum(((comparePairs[i].$1 + comparePairs[i].$2) +
                    (comparePairs[i].$3 + comparePairs[i].$4))
                .toDouble()),
            fmtNum((((comparePairs[i].$1 + comparePairs[i].$2) >
                            (comparePairs[i].$3 + comparePairs[i].$4)
                        ? (comparePairs[i].$1 + comparePairs[i].$2)
                        : (comparePairs[i].$3 + comparePairs[i].$4)) -
                    100)
                .toDouble()),
          ],
          'x3add${i + 5}',
        ),
        steps: [
          'Work out the first sum: ${comparePairs[i].$1} + ${comparePairs[i].$2} = ${comparePairs[i].$1 + comparePairs[i].$2}.',
          'Work out the second sum: ${comparePairs[i].$3} + ${comparePairs[i].$4} = ${comparePairs[i].$3 + comparePairs[i].$4}.',
          'The greater sum is ${(comparePairs[i].$1 + comparePairs[i].$2) > (comparePairs[i].$3 + comparePairs[i].$4) ? (comparePairs[i].$1 + comparePairs[i].$2) : (comparePairs[i].$3 + comparePairs[i].$4)}.',
        ],
        hint: 'Work out both sums, then compare them.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3add${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            '${storyItems[i].$1} picked ${storyItems[i].$2} apples in the morning and ${storyItems[i].$3} apples in the afternoon. How many apples did ${storyItems[i].$1} pick in all?',
        answerValue: (storyItems[i].$2 + storyItems[i].$3).toDouble(),
        options: numOptions(
          (storyItems[i].$2 + storyItems[i].$3).toDouble(),
          [10, -10, 100, -100, 1],
          'x3add${i + 8}',
        ),
        steps: _addStepsM(storyItems[i].$2, storyItems[i].$3),
        hint: 'Add the two amounts.',
      ),
    for (var i = 0; i < errorPairs.length; i++)
      drill(
        id: 'x3add${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'Ben worked out ${errorPairs[i].$1} + ${errorPairs[i].$2} and got ${errorPairs[i].$1 + errorPairs[i].$2 + 10}. What is the correct answer?',
        answerValue: (errorPairs[i].$1 + errorPairs[i].$2).toDouble(),
        options: numOptions(
          (errorPairs[i].$1 + errorPairs[i].$2).toDouble(),
          [10, -10, 100, -100, 1],
          'x3add${i + 11}',
        ),
        steps: _addStepsM(errorPairs[i].$1, errorPairs[i].$2),
        hint: 'Work the sum out again, place by place.',
      ),
    for (var i = 0; i < tripleItems.length; i++)
      drill(
        id: 'x3add${i + 13}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'What is ${tripleItems[i].$1} + ${tripleItems[i].$2} + ${tripleItems[i].$3}?',
        answerValue:
            (tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3)
                .toDouble(),
        options: numOptions(
          (tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3)
              .toDouble(),
          [10, -10, 100, -100, 1],
          'x3add${i + 13}',
        ),
        steps: [
          'Add the first two numbers: ${tripleItems[i].$1} + ${tripleItems[i].$2} = ${tripleItems[i].$1 + tripleItems[i].$2}.',
          'Add the third number: ${tripleItems[i].$1 + tripleItems[i].$2} + ${tripleItems[i].$3} = ${tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3}.',
          '${tripleItems[i].$1} + ${tripleItems[i].$2} + ${tripleItems[i].$3} = ${tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3}.',
        ],
        hint: 'Add two numbers at a time.',
      ),
  ];
}

List<MathExercise> _subMore() {
  const missingPairs = [(754, 318), (831, 426), (689, 257), (927, 534)];
  const comparePairs = [
    (864, 297, 745, 268),
    (923, 458, 812, 375),
    (706, 284, 651, 196),
  ];
  const storyItems = [
    ('Noah', 842, 375),
    ('Emma', 716, 284),
    ('Zoe', 935, 467),
  ];
  const errorPairs = [(843, 376), (715, 268)];
  const moreItems = [(648, 375), (824, 517)];
  return [
    for (var i = 0; i < missingPairs.length; i++)
      drill(
        id: 'x3sub${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'What number is missing? ? $minus ${missingPairs[i].$2} = ${missingPairs[i].$1 - missingPairs[i].$2}',
        answerValue: missingPairs[i].$1.toDouble(),
        options: numOptions(
          missingPairs[i].$1.toDouble(),
          [10, -10, 100, -100, 1],
          'x3sub${i + 1}',
        ),
        steps: [
          'Add the two known numbers to undo the subtraction.',
          '${missingPairs[i].$1 - missingPairs[i].$2} + ${missingPairs[i].$2} = ${missingPairs[i].$1}.',
          'The missing number is ${missingPairs[i].$1}.',
        ],
        hint: 'Addition undoes subtraction.',
      ),
    for (var i = 0; i < comparePairs.length; i++)
      drill(
        id: 'x3sub${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'Which difference is smaller, ${comparePairs[i].$1} $minus ${comparePairs[i].$2} or ${comparePairs[i].$3} $minus ${comparePairs[i].$4}?',
        answerValue: ((comparePairs[i].$1 - comparePairs[i].$2) <
                (comparePairs[i].$3 - comparePairs[i].$4)
            ? (comparePairs[i].$1 - comparePairs[i].$2)
            : (comparePairs[i].$3 - comparePairs[i].$4))
            .toDouble(),
        options: strOptions(
          fmtNum(((comparePairs[i].$1 - comparePairs[i].$2) <
                      (comparePairs[i].$3 - comparePairs[i].$4)
                  ? (comparePairs[i].$1 - comparePairs[i].$2)
                  : (comparePairs[i].$3 - comparePairs[i].$4))
              .toDouble()),
          [
            fmtNum(((comparePairs[i].$1 - comparePairs[i].$2) >
                        (comparePairs[i].$3 - comparePairs[i].$4)
                    ? (comparePairs[i].$1 - comparePairs[i].$2)
                    : (comparePairs[i].$3 - comparePairs[i].$4))
                .toDouble()),
            fmtNum(((comparePairs[i].$1 - comparePairs[i].$2) +
                    (comparePairs[i].$3 - comparePairs[i].$4))
                .toDouble()),
            fmtNum((((comparePairs[i].$1 - comparePairs[i].$2) <
                            (comparePairs[i].$3 - comparePairs[i].$4)
                        ? (comparePairs[i].$1 - comparePairs[i].$2)
                        : (comparePairs[i].$3 - comparePairs[i].$4)) +
                    100)
                .toDouble()),
          ],
          'x3sub${i + 5}',
        ),
        steps: [
          'Work out the first difference: ${comparePairs[i].$1} $minus ${comparePairs[i].$2} = ${comparePairs[i].$1 - comparePairs[i].$2}.',
          'Work out the second difference: ${comparePairs[i].$3} $minus ${comparePairs[i].$4} = ${comparePairs[i].$3 - comparePairs[i].$4}.',
          'The smaller difference is ${(comparePairs[i].$1 - comparePairs[i].$2) < (comparePairs[i].$3 - comparePairs[i].$4) ? (comparePairs[i].$1 - comparePairs[i].$2) : (comparePairs[i].$3 - comparePairs[i].$4)}.',
        ],
        hint: 'Work out both differences, then compare them.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3sub${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            '${storyItems[i].$1} had ${storyItems[i].$2} beads and gave ${storyItems[i].$3} beads to a friend. How many beads does ${storyItems[i].$1} have left?',
        answerValue: (storyItems[i].$2 - storyItems[i].$3).toDouble(),
        options: numOptions(
          (storyItems[i].$2 - storyItems[i].$3).toDouble(),
          [10, -10, 100, -100, 1],
          'x3sub${i + 8}',
        ),
        steps: _subStepsM(storyItems[i].$2, storyItems[i].$3),
        hint: 'Take the beads given away from the starting amount.',
      ),
    for (var i = 0; i < errorPairs.length; i++)
      drill(
        id: 'x3sub${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'Cara worked out ${errorPairs[i].$1} $minus ${errorPairs[i].$2} and got ${errorPairs[i].$1 - errorPairs[i].$2 - 10}. What is the correct answer?',
        answerValue: (errorPairs[i].$1 - errorPairs[i].$2).toDouble(),
        options: numOptions(
          (errorPairs[i].$1 - errorPairs[i].$2).toDouble(),
          [10, -10, 100, -100, 1],
          'x3sub${i + 11}',
        ),
        steps: _subStepsM(errorPairs[i].$1, errorPairs[i].$2),
        hint: 'Work the subtraction out again, place by place.',
      ),
    for (var i = 0; i < moreItems.length; i++)
      drill(
        id: 'x3sub${i + 13}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'A farmer picked ${moreItems[i].$1} pears and packed ${moreItems[i].$2} pears into boxes. How many more pears still need packing?',
        answerValue: (moreItems[i].$1 - moreItems[i].$2).toDouble(),
        options: numOptions(
          (moreItems[i].$1 - moreItems[i].$2).toDouble(),
          [10, -10, 100, -100, 1],
          'x3sub${i + 13}',
        ),
        steps: _subStepsM(moreItems[i].$1, moreItems[i].$2),
        hint: 'Take the packed pears away from all the pears.',
      ),
  ];
}

List<MathExercise> _multMore() {
  const missingItems = [(4, 28), (6, 42), (5, 35)];
  const compareItems = [(4, 5, 3, 6), (6, 3, 4, 4), (7, 2, 5, 3)];
  const storyItems = [
    ('Ana', 4, 7, 'bags', 'marbles'),
    ('Dan', 6, 5, 'boxes', 'crayons'),
    ('Eve', 3, 6, 'packs', 'stickers'),
  ];
  const errorItems = [(5, 4), (6, 7), (3, 6)];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3mul${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'What number is missing? ${missingItems[i].$1} × ? = ${missingItems[i].$2}',
        answerValue: (missingItems[i].$2 ~/ missingItems[i].$1).toDouble(),
        options: numOptions(
          (missingItems[i].$2 ~/ missingItems[i].$1).toDouble(),
          [1, -1, 2, -2],
          'x3mul${i + 1}',
        ),
        steps: [
          'Division undoes multiplication.',
          '${missingItems[i].$2} ÷ ${missingItems[i].$1} = ${missingItems[i].$2 ~/ missingItems[i].$1}, because ${missingItems[i].$1} × ${missingItems[i].$2 ~/ missingItems[i].$1} = ${missingItems[i].$2}.',
          'The missing number is ${missingItems[i].$2 ~/ missingItems[i].$1}.',
        ],
        hint: 'Think of the matching division fact.',
      ),
    for (var i = 0; i < compareItems.length; i++)
      drill(
        id: 'x3mul${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'Which product is greater, ${compareItems[i].$1} × ${compareItems[i].$2} or ${compareItems[i].$3} × ${compareItems[i].$4}?',
        answerValue: ((compareItems[i].$1 * compareItems[i].$2) >
                (compareItems[i].$3 * compareItems[i].$4)
            ? (compareItems[i].$1 * compareItems[i].$2)
            : (compareItems[i].$3 * compareItems[i].$4))
            .toDouble(),
        options: strOptions(
          fmtNum(((compareItems[i].$1 * compareItems[i].$2) >
                      (compareItems[i].$3 * compareItems[i].$4)
                  ? (compareItems[i].$1 * compareItems[i].$2)
                  : (compareItems[i].$3 * compareItems[i].$4))
              .toDouble()),
          [
            fmtNum(((compareItems[i].$1 * compareItems[i].$2) <
                        (compareItems[i].$3 * compareItems[i].$4)
                    ? (compareItems[i].$1 * compareItems[i].$2)
                    : (compareItems[i].$3 * compareItems[i].$4))
                .toDouble()),
            fmtNum(((compareItems[i].$1 * compareItems[i].$2) +
                    (compareItems[i].$3 * compareItems[i].$4))
                .toDouble()),
            fmtNum((((compareItems[i].$1 * compareItems[i].$2) >
                            (compareItems[i].$3 * compareItems[i].$4)
                        ? (compareItems[i].$1 * compareItems[i].$2)
                        : (compareItems[i].$3 * compareItems[i].$4)) -
                    5)
                .toDouble()),
          ],
          'x3mul${i + 4}',
        ),
        steps: [
          'Work out the first product: ${compareItems[i].$1} × ${compareItems[i].$2} = ${compareItems[i].$1 * compareItems[i].$2}.',
          'Work out the second product: ${compareItems[i].$3} × ${compareItems[i].$4} = ${compareItems[i].$3 * compareItems[i].$4}.',
          'The greater product is ${(compareItems[i].$1 * compareItems[i].$2) > (compareItems[i].$3 * compareItems[i].$4) ? (compareItems[i].$1 * compareItems[i].$2) : (compareItems[i].$3 * compareItems[i].$4)}.',
        ],
        hint: 'Work out both products, then compare them.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3mul${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            '${storyItems[i].$1} has ${storyItems[i].$2} ${storyItems[i].$4} with ${storyItems[i].$3} ${storyItems[i].$5} in each one. How many ${storyItems[i].$5} does ${storyItems[i].$1} have in all?',
        answerValue: (storyItems[i].$2 * storyItems[i].$3).toDouble(),
        options: numOptions(
          (storyItems[i].$2 * storyItems[i].$3).toDouble(),
          [7, -7, 10, -10, 1],
          'x3mul${i + 7}',
        ),
        steps: [
          'Multiply the number of ${storyItems[i].$4} by the amount in each one.',
          '${storyItems[i].$2} × ${storyItems[i].$3} = ${storyItems[i].$2 * storyItems[i].$3}.',
          '${storyItems[i].$1} has ${storyItems[i].$2 * storyItems[i].$3} ${storyItems[i].$5} in all.',
        ],
        hint: 'Equal groups can be multiplied.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3mul${i + 10}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'Finn worked out ${errorItems[i].$1} × ${errorItems[i].$2} and got ${errorItems[i].$1 * errorItems[i].$2 + 5}. What is the correct answer?',
        answerValue: (errorItems[i].$1 * errorItems[i].$2).toDouble(),
        options: numOptions(
          (errorItems[i].$1 * errorItems[i].$2).toDouble(),
          [7, -7, 10, -10, 1],
          'x3mul${i + 10}',
        ),
        steps: [
          'Count by ${errorItems[i].$2}s, ${errorItems[i].$1} times: ${List.generate(errorItems[i].$1, (n) => errorItems[i].$2 * (n + 1)).join(', ')}.',
          '${errorItems[i].$1} × ${errorItems[i].$2} = ${errorItems[i].$1 * errorItems[i].$2}.',
        ],
        hint: 'Count by the second number to check.',
      ),
  ];
}

List<MathExercise> _divMore() {
  const missingDividend = [(5, 6), (4, 7), (6, 5)];
  const missingDivisor = [(36, 6), (28, 4), (45, 5)];
  const compareItems = [(24, 4, 21, 3), (30, 5, 28, 4), (18, 3, 20, 5)];
  const storyItems = [
    (32, 4, 'cookies', 'plates'),
    (27, 3, 'apples', 'baskets'),
    (36, 6, 'pencils', 'jars'),
  ];
  return [
    for (var i = 0; i < missingDividend.length; i++)
      drill(
        id: 'x3div${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'What number is missing? ? ÷ ${missingDividend[i].$1} = ${missingDividend[i].$2}',
        answerValue:
            (missingDividend[i].$1 * missingDividend[i].$2).toDouble(),
        options: numOptions(
          (missingDividend[i].$1 * missingDividend[i].$2).toDouble(),
          [1, -1, 10, -10, 5],
          'x3div${i + 1}',
        ),
        steps: [
          'Multiplication undoes division.',
          '${missingDividend[i].$2} × ${missingDividend[i].$1} = ${missingDividend[i].$1 * missingDividend[i].$2}.',
          'The missing number is ${missingDividend[i].$1 * missingDividend[i].$2}.',
        ],
        hint: 'Think of the matching multiplication fact.',
      ),
    for (var i = 0; i < missingDivisor.length; i++)
      drill(
        id: 'x3div${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'What number is missing? ${missingDivisor[i].$1} ÷ ? = ${missingDivisor[i].$2}',
        answerValue: (missingDivisor[i].$1 ~/ missingDivisor[i].$2).toDouble(),
        options: numOptions(
          (missingDivisor[i].$1 ~/ missingDivisor[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x3div${i + 4}',
        ),
        steps: [
          'Ask: ${missingDivisor[i].$2} times what equals ${missingDivisor[i].$1}?',
          '${missingDivisor[i].$2} × ${missingDivisor[i].$1 ~/ missingDivisor[i].$2} = ${missingDivisor[i].$1}.',
          'The missing number is ${missingDivisor[i].$1 ~/ missingDivisor[i].$2}.',
        ],
        hint: 'Think of the matching multiplication fact.',
      ),
    for (var i = 0; i < compareItems.length; i++)
      drill(
        id: 'x3div${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'Which quotient is greater, ${compareItems[i].$1} ÷ ${compareItems[i].$2} or ${compareItems[i].$3} ÷ ${compareItems[i].$4}?',
        answerValue: ((compareItems[i].$1 ~/ compareItems[i].$2) >
                (compareItems[i].$3 ~/ compareItems[i].$4)
            ? (compareItems[i].$1 ~/ compareItems[i].$2)
            : (compareItems[i].$3 ~/ compareItems[i].$4))
            .toDouble(),
        options: strOptions(
          fmtNum(((compareItems[i].$1 ~/ compareItems[i].$2) >
                      (compareItems[i].$3 ~/ compareItems[i].$4)
                  ? (compareItems[i].$1 ~/ compareItems[i].$2)
                  : (compareItems[i].$3 ~/ compareItems[i].$4))
              .toDouble()),
          [
            fmtNum(((compareItems[i].$1 ~/ compareItems[i].$2) <
                        (compareItems[i].$3 ~/ compareItems[i].$4)
                    ? (compareItems[i].$1 ~/ compareItems[i].$2)
                    : (compareItems[i].$3 ~/ compareItems[i].$4))
                .toDouble()),
            fmtNum(((compareItems[i].$1 ~/ compareItems[i].$2) +
                    (compareItems[i].$3 ~/ compareItems[i].$4))
                .toDouble()),
            fmtNum((((compareItems[i].$1 ~/ compareItems[i].$2) >
                            (compareItems[i].$3 ~/ compareItems[i].$4)
                        ? (compareItems[i].$1 ~/ compareItems[i].$2)
                        : (compareItems[i].$3 ~/ compareItems[i].$4)) +
                    2)
                .toDouble()),
          ],
          'x3div${i + 7}',
        ),
        steps: [
          'Work out the first quotient: ${compareItems[i].$1} ÷ ${compareItems[i].$2} = ${compareItems[i].$1 ~/ compareItems[i].$2}.',
          'Work out the second quotient: ${compareItems[i].$3} ÷ ${compareItems[i].$4} = ${compareItems[i].$3 ~/ compareItems[i].$4}.',
          'The greater quotient is ${(compareItems[i].$1 ~/ compareItems[i].$2) > (compareItems[i].$3 ~/ compareItems[i].$4) ? (compareItems[i].$1 ~/ compareItems[i].$2) : (compareItems[i].$3 ~/ compareItems[i].$4)}.',
        ],
        hint: 'Work out both quotients, then compare them.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3div${i + 10}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            '${storyItems[i].$1} ${storyItems[i].$3} are put equally onto ${storyItems[i].$2} ${storyItems[i].$4}. How many ${storyItems[i].$3} go onto each one?',
        answerValue: (storyItems[i].$1 ~/ storyItems[i].$2).toDouble(),
        options: numOptions(
          (storyItems[i].$1 ~/ storyItems[i].$2).toDouble(),
          [1, -1, 2, -2, 10],
          'x3div${i + 10}',
        ),
        steps: [
          'Share ${storyItems[i].$1} into ${storyItems[i].$2} equal groups.',
          '${storyItems[i].$1} ÷ ${storyItems[i].$2} = ${storyItems[i].$1 ~/ storyItems[i].$2}.',
          'Each one gets ${storyItems[i].$1 ~/ storyItems[i].$2} ${storyItems[i].$3}.',
        ],
        hint: 'Think of the matching multiplication fact.',
      ),
  ];
}

List<MathExercise> _fracSetMore() {
  const notItems = [
    (3, 10, 'marbles', 'red', ['7/12', '3/10', '1/10']),
    (2, 9, 'counters', 'blue', ['2/9', '7/10', '1/9']),
    (5, 12, 'buttons', 'green', ['5/12', '7/10', '1/12']),
    (1, 6, 'crayons', 'yellow', ['1/6', '5/8', '1/3']),
  ];
  const errorItems = [
    (4, 10, 'beads', 'purple', ['1/2', '4/12', '1/10']),
    (3, 9, 'blocks', 'black', ['1/4', '3/12', '1/9']),
    (5, 8, 'pens', 'red', ['1/2', '5/10', '1/8']),
  ];
  const outItems = [
    (7, 14, 'stickers', 'stars', ['1/3', '7/10', '1/14']),
    (5, 15, 'cards', 'striped', ['1/2', '5/10', '1/15']),
    (9, 12, 'shells', 'white', ['1/2', '9/10', '1/12']),
  ];
  const bothItems = [
    (2, 3, 10, 'cups', 'blue', 'green', ['1/3', '5/12', '1/10']),
    (3, 2, 8, 'hats', 'red', 'black', ['1/2', '5/10', '1/8']),
  ];
  return [
    for (var i = 0; i < notItems.length; i++)
      drill(
        id: 'x3frs${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are ${notItems[i].$2} ${notItems[i].$3}. ${notItems[i].$1} of them are ${notItems[i].$4}. What fraction of the ${notItems[i].$3} are not ${notItems[i].$4}?',
        answerValue:
            (notItems[i].$2 - notItems[i].$1) / notItems[i].$2,
        answerText:
            fracStr(notItems[i].$2 - notItems[i].$1, notItems[i].$2),
        options: strOptions(
          fracStr(notItems[i].$2 - notItems[i].$1, notItems[i].$2),
          notItems[i].$5,
          'x3frs${i + 1}',
        ),
        steps: _fracStepsM(
          notItems[i].$2 - notItems[i].$1,
          notItems[i].$2,
          '${fracStr(notItems[i].$2 - notItems[i].$1, notItems[i].$2)} of the ${notItems[i].$3} are not ${notItems[i].$4}.',
        ),
        hint: 'First count the items that are not that colour.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3frs${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'Gia says that ${errorItems[i].$1} out of ${errorItems[i].$2} ${errorItems[i].$3} being ${errorItems[i].$4} is written ${errorItems[i].$1}/${errorItems[i].$2 + 2}. What fraction is correct, in lowest terms?',
        answerValue: errorItems[i].$1 / errorItems[i].$2,
        answerText: fracStr(errorItems[i].$1, errorItems[i].$2),
        options: strOptions(
          fracStr(errorItems[i].$1, errorItems[i].$2),
          errorItems[i].$5,
          'x3frs${i + 5}',
        ),
        steps: _fracStepsM(
          errorItems[i].$1,
          errorItems[i].$2,
          'The correct fraction is ${fracStr(errorItems[i].$1, errorItems[i].$2)}.',
        ),
        hint: 'The bottom number is the whole set.',
      ),
    for (var i = 0; i < outItems.length; i++)
      drill(
        id: 'x3frs${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            '${outItems[i].$1} out of ${outItems[i].$2} ${outItems[i].$3} have ${outItems[i].$4}. What fraction of the ${outItems[i].$3} have ${outItems[i].$4}?',
        answerValue: outItems[i].$1 / outItems[i].$2,
        answerText: fracStr(outItems[i].$1, outItems[i].$2),
        options: strOptions(
          fracStr(outItems[i].$1, outItems[i].$2),
          outItems[i].$5,
          'x3frs${i + 8}',
        ),
        steps: _fracStepsM(
          outItems[i].$1,
          outItems[i].$2,
          '${fracStr(outItems[i].$1, outItems[i].$2)} of the ${outItems[i].$3} have ${outItems[i].$4}.',
        ),
        hint: 'The bottom number is the whole set.',
      ),
    for (var i = 0; i < bothItems.length; i++)
      drill(
        id: 'x3frs${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are ${bothItems[i].$3} ${bothItems[i].$4}. ${bothItems[i].$1} are ${bothItems[i].$5} and ${bothItems[i].$2} are ${bothItems[i].$6}. What fraction of the ${bothItems[i].$4} are ${bothItems[i].$5} or ${bothItems[i].$6}?',
        answerValue:
            (bothItems[i].$1 + bothItems[i].$2) / bothItems[i].$3,
        answerText:
            fracStr(bothItems[i].$1 + bothItems[i].$2, bothItems[i].$3),
        options: strOptions(
          fracStr(bothItems[i].$1 + bothItems[i].$2, bothItems[i].$3),
          bothItems[i].$7,
          'x3frs${i + 11}',
        ),
        steps: _fracStepsM(
          bothItems[i].$1 + bothItems[i].$2,
          bothItems[i].$3,
          '${fracStr(bothItems[i].$1 + bothItems[i].$2, bothItems[i].$3)} of the ${bothItems[i].$4} are ${bothItems[i].$5} or ${bothItems[i].$6}.',
        ),
        hint: 'Add the two colour counts first.',
      ),
  ];
}

List<MathExercise> _fracWholeMore() {
  const leftItems = [
    (3, 8, 'pizza', ['3/8', '5/10', '1/8']),
    (1, 4, 'cake', ['1/4', '3/8', '1/2']),
    (5, 6, 'pie', ['5/6', '1/8', '1/3']),
    (2, 5, 'melon', ['2/5', '3/8', '1/5']),
  ];
  const errorItems = [
    (2, 6, 'sandwich', ['1/2', '2/8', '1/6']),
    (4, 6, 'tart', ['1/3', '4/8', '1/6']),
    (3, 10, 'loaf', ['1/3', '3/8', '1/10']),
  ];
  const greaterItems = [
    (3, 8, 1, 4, ['1/4', '1/8', '1/2']),
    (2, 3, 3, 5, ['3/5', '1/3', '1/2']),
    (5, 6, 3, 4, ['3/4', '1/6', '1/2']),
  ];
  const shadedItems = [
    (4, 6, 'garden', ['1/3', '4/8', '1/6']),
    (2, 7, 'ribbon', ['1/2', '2/9', '1/7']),
  ];
  return [
    for (var i = 0; i < leftItems.length; i++)
      drill(
        id: 'x3frw${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A ${leftItems[i].$3} is cut into ${leftItems[i].$2} equal parts. Sam eats ${leftItems[i].$1} ${leftItems[i].$1 == 1 ? 'part' : 'parts'}. What fraction of the ${leftItems[i].$3} is left?',
        answerValue:
            (leftItems[i].$2 - leftItems[i].$1) / leftItems[i].$2,
        answerText:
            fracStr(leftItems[i].$2 - leftItems[i].$1, leftItems[i].$2),
        options: strOptions(
          fracStr(leftItems[i].$2 - leftItems[i].$1, leftItems[i].$2),
          leftItems[i].$4,
          'x3frw${i + 1}',
        ),
        steps: _fracStepsM(
          leftItems[i].$2 - leftItems[i].$1,
          leftItems[i].$2,
          '${fracStr(leftItems[i].$2 - leftItems[i].$1, leftItems[i].$2)} of the ${leftItems[i].$3} is left.',
        ),
        hint: 'First count the parts that are left.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3frw${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'Hal says that eating ${errorItems[i].$1} out of ${errorItems[i].$2} equal parts of a ${errorItems[i].$3} is written ${errorItems[i].$1}/${errorItems[i].$2 + 2}. What fraction is correct, in lowest terms?',
        answerValue: errorItems[i].$1 / errorItems[i].$2,
        answerText: fracStr(errorItems[i].$1, errorItems[i].$2),
        options: strOptions(
          fracStr(errorItems[i].$1, errorItems[i].$2),
          errorItems[i].$4,
          'x3frw${i + 5}',
        ),
        steps: _fracStepsM(
          errorItems[i].$1,
          errorItems[i].$2,
          'The correct fraction is ${fracStr(errorItems[i].$1, errorItems[i].$2)}.',
        ),
        hint: 'The bottom number is all the equal parts.',
      ),
    for (var i = 0; i < greaterItems.length; i++)
      drill(
        id: 'x3frw${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'Which fraction is greater, ${greaterItems[i].$1}/${greaterItems[i].$2} or ${greaterItems[i].$3}/${greaterItems[i].$4}?',
        answerValue: (greaterItems[i].$1 / greaterItems[i].$2) >
                (greaterItems[i].$3 / greaterItems[i].$4)
            ? greaterItems[i].$1 / greaterItems[i].$2
            : greaterItems[i].$3 / greaterItems[i].$4,
        answerText: (greaterItems[i].$1 / greaterItems[i].$2) >
                (greaterItems[i].$3 / greaterItems[i].$4)
            ? fracStr(greaterItems[i].$1, greaterItems[i].$2)
            : fracStr(greaterItems[i].$3, greaterItems[i].$4),
        options: strOptions(
          (greaterItems[i].$1 / greaterItems[i].$2) >
                  (greaterItems[i].$3 / greaterItems[i].$4)
              ? fracStr(greaterItems[i].$1, greaterItems[i].$2)
              : fracStr(greaterItems[i].$3, greaterItems[i].$4),
          greaterItems[i].$5,
          'x3frw${i + 8}',
        ),
        steps: [
          'Think of each fraction as parts of the same size whole.',
          'Compare the two fractions part by part.',
          'The greater fraction is ${(greaterItems[i].$1 / greaterItems[i].$2) > (greaterItems[i].$3 / greaterItems[i].$4) ? fracStr(greaterItems[i].$1, greaterItems[i].$2) : fracStr(greaterItems[i].$3, greaterItems[i].$4)}.',
        ],
        hint: 'Picture both fractions on the same whole.',
      ),
    for (var i = 0; i < shadedItems.length; i++)
      drill(
        id: 'x3frw${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A ${shadedItems[i].$3} is split into ${shadedItems[i].$2} equal parts and ${shadedItems[i].$1} parts are shaded. What fraction of the ${shadedItems[i].$3} is shaded?',
        answerValue: shadedItems[i].$1 / shadedItems[i].$2,
        answerText: fracStr(shadedItems[i].$1, shadedItems[i].$2),
        options: strOptions(
          fracStr(shadedItems[i].$1, shadedItems[i].$2),
          shadedItems[i].$4,
          'x3frw${i + 11}',
        ),
        steps: _fracStepsM(
          shadedItems[i].$1,
          shadedItems[i].$2,
          '${fracStr(shadedItems[i].$1, shadedItems[i].$2)} of the ${shadedItems[i].$3} is shaded.',
        ),
        hint: 'The bottom number is all the equal parts.',
      ),
  ];
}

int _patTerm(int start, String kind, int amount, int k) {
  var v = start;
  for (var j = 0; j < k; j++) {
    if (kind == 'add') {
      v += amount;
    } else if (kind == 'sub') {
      v -= amount;
    } else {
      v *= amount;
    }
  }
  return v;
}

int _patBefore(int start, String kind, int amount) {
  if (kind == 'add') return start - amount;
  if (kind == 'sub') return start + amount;
  return start ~/ amount;
}

String _patRule(String kind, int amount) {
  if (kind == 'add') return 'Each number grows by $amount.';
  if (kind == 'sub') return 'Each number goes down by $amount.';
  return 'Each number is multiplied by $amount.';
}

List<MathExercise> _patMore() {
  const missingItems = [
    (14, 'add', 6),
    (52, 'sub', 9),
    (5, 'mult', 2),
    (88, 'sub', 12),
  ];
  const beforeItems = [
    (23, 'add', 8),
    (64, 'sub', 11),
    (9, 'mult', 3),
  ];
  const storyItems = [
    ('Ivy', 12, 5, 4),
    ('Jay', 40, 7, 3),
    ('Kim', 25, 10, 5),
    ('Lou', 60, 15, 4),
  ];
  const errorItems = [
    (18, 'add', 7),
    (95, 'sub', 15),
    (4, 'mult', 3),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3pat${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'What number is missing in this pattern? ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 0)}, ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)}, ?, ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 3)}, ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 4)}',
        answerValue:
            _patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)
                .toDouble(),
        options: numOptions(
          _patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)
              .toDouble(),
          [5, -5, 10, -10, 1],
          'x3pat${i + 1}',
        ),
        steps: [
          _patRule(missingItems[i].$2, missingItems[i].$3),
          missingItems[i].$2 == 'add'
              ? '${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)} + ${missingItems[i].$3} = ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.'
              : missingItems[i].$2 == 'sub'
                  ? '${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)} $minus ${missingItems[i].$3} = ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.'
                  : '${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)} × ${missingItems[i].$3} = ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.',
          'The missing number is ${_patTerm(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.',
        ],
        hint: 'Find the rule that links each number to the next.',
      ),
    for (var i = 0; i < beforeItems.length; i++)
      drill(
        id: 'x3pat${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'What number came just before the first number in this pattern? ${List.generate(4, (k) => _patTerm(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3, k)).join(', ')}, ...',
        answerValue:
            _patBefore(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3)
                .toDouble(),
        options: numOptions(
          _patBefore(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3)
              .toDouble(),
          [5, -5, 10, -10, 1],
          'x3pat${i + 5}',
        ),
        steps: [
          _patRule(beforeItems[i].$2, beforeItems[i].$3),
          beforeItems[i].$2 == 'add'
              ? 'Undo the rule: ${beforeItems[i].$1} $minus ${beforeItems[i].$3} = ${_patBefore(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3)}.'
              : beforeItems[i].$2 == 'sub'
                  ? 'Undo the rule: ${beforeItems[i].$1} + ${beforeItems[i].$3} = ${_patBefore(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3)}.'
                  : 'Undo the rule: ${beforeItems[i].$1} ÷ ${beforeItems[i].$3} = ${_patBefore(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3)}.',
          'The number before the pattern is ${_patBefore(beforeItems[i].$1, beforeItems[i].$2, beforeItems[i].$3)}.',
        ],
        hint: 'Use the rule backwards from the first number.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3pat${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            '${storyItems[i].$1} starts with ${storyItems[i].$2} points in a game and earns ${storyItems[i].$3} more points each round. How many points does ${storyItems[i].$1} have after ${storyItems[i].$4} rounds?',
        answerValue:
            (storyItems[i].$2 + storyItems[i].$3 * storyItems[i].$4)
                .toDouble(),
        options: numOptions(
          (storyItems[i].$2 + storyItems[i].$3 * storyItems[i].$4)
              .toDouble(),
          [5, -5, 10, -10, 1],
          'x3pat${i + 8}',
        ),
        steps: [
          'Each round adds ${storyItems[i].$3} points, so the points grow by ${storyItems[i].$3} each round.',
          '${storyItems[i].$4} rounds add ${storyItems[i].$3} × ${storyItems[i].$4} = ${storyItems[i].$3 * storyItems[i].$4} points.',
          '${storyItems[i].$2} + ${storyItems[i].$3 * storyItems[i].$4} = ${storyItems[i].$2 + storyItems[i].$3 * storyItems[i].$4}, so ${storyItems[i].$1} has ${storyItems[i].$2 + storyItems[i].$3 * storyItems[i].$4} points.',
        ],
        hint: 'The points follow an adding pattern.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3pat${i + 12}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'Mia says the next number in this pattern is ${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4) + 3}. What is the correct next number? ${List.generate(4, (k) => _patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, k)).join(', ')}, ...',
        answerValue:
            _patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4)
                .toDouble(),
        options: numOptions(
          _patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4)
              .toDouble(),
          [5, -5, 10, -10, 1],
          'x3pat${i + 12}',
        ),
        steps: [
          _patRule(errorItems[i].$2, errorItems[i].$3),
          errorItems[i].$2 == 'add'
              ? '${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 3)} + ${errorItems[i].$3} = ${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4)}.'
              : errorItems[i].$2 == 'sub'
                  ? '${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 3)} $minus ${errorItems[i].$3} = ${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4)}.'
                  : '${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 3)} × ${errorItems[i].$3} = ${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4)}.',
          'The correct next number is ${_patTerm(errorItems[i].$1, errorItems[i].$2, errorItems[i].$3, 4)}.',
        ],
        hint: 'Find the rule, then use it once more.',
      ),
  ];
}

List<MathExercise> _eqMore() {
  const storyItems = [(34, 59), (47, 82), (28, 65)];
  const errorItems = [(23, 56), (41, 78)];
  const whichItems = [(19, 67), (38, 91), (26, 73)];
  const reversedItems = [(84, 37), (95, 48)];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3eq${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'A number plus ${storyItems[i].$1} equals ${storyItems[i].$1 + storyItems[i].$2}. What is the number?',
        answerValue: storyItems[i].$2.toDouble(),
        options: numOptions(
          storyItems[i].$2.toDouble(),
          [1, -1, 10, -10],
          'x3eq${i + 1}',
        ),
        steps: [
          'Take ${storyItems[i].$1} away from the total.',
          '${storyItems[i].$1 + storyItems[i].$2} $minus ${storyItems[i].$1} = ${storyItems[i].$2}.',
          'The number is ${storyItems[i].$2}.',
        ],
        hint: 'Subtraction undoes addition.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3eq${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Ned solves x + ${errorItems[i].$1} = ${errorItems[i].$1 + errorItems[i].$2} and gets x = ${errorItems[i].$2 + 5}. What is the correct value of x?',
        answerValue: errorItems[i].$2.toDouble(),
        options: numOptions(
          errorItems[i].$2.toDouble(),
          [1, -1, 10, -10],
          'x3eq${i + 4}',
        ),
        steps: [
          'Undo the addition. Subtract ${errorItems[i].$1} from both sides.',
          'x = ${errorItems[i].$1 + errorItems[i].$2} $minus ${errorItems[i].$1}.',
          'x = ${errorItems[i].$2}.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    for (var i = 0; i < whichItems.length; i++)
      drill(
        id: 'x3eq${i + 6}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Which value of x makes x $minus ${whichItems[i].$1} = ${whichItems[i].$2 - whichItems[i].$1} true?',
        answerValue: whichItems[i].$2.toDouble(),
        options: numOptions(
          whichItems[i].$2.toDouble(),
          [1, -1, 10, -10],
          'x3eq${i + 6}',
        ),
        steps: [
          'Undo the subtraction. Add ${whichItems[i].$1} to both sides.',
          'x = ${whichItems[i].$2 - whichItems[i].$1} + ${whichItems[i].$1}.',
          'x = ${whichItems[i].$2}.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    for (var i = 0; i < reversedItems.length; i++)
      drill(
        id: 'x3eq${i + 9}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Solve for x. ${reversedItems[i].$1} $minus x = ${reversedItems[i].$1 - reversedItems[i].$2}',
        answerValue: reversedItems[i].$2.toDouble(),
        options: numOptions(
          reversedItems[i].$2.toDouble(),
          [1, -1, 10, -10],
          'x3eq${i + 9}',
        ),
        steps: [
          'The amount taken away is the starting number minus what is left.',
          'x = ${reversedItems[i].$1} $minus ${reversedItems[i].$1 - reversedItems[i].$2}.',
          'x = ${reversedItems[i].$2}.',
        ],
        hint: 'Think about what was taken away from the start.',
      ),
  ];
}

List<MathExercise> _chartMore(
  String prefix,
  String topic,
  String intro,
  String item,
  String verb,
  List<String> names,
  List<int> values,
  (int, int, bool) job,
) {
  final total = values.fold<int>(0, (sum, v) => sum + v);
  final hi = values.reduce((a, b) => a > b ? a : b);
  final lo = values.reduce((a, b) => a < b ? a : b);
  final out = <MathExercise>[];
  var n = 0;
  void add(String question, int answer, List<String> steps) {
    n++;
    out.add(drill(
      id: '$prefix$n',
      grade: GradeLevel.three,
      strand: Strand.data,
      topic: topic,
      question: '$intro $question',
      answerValue: answer.toDouble(),
      options: numOptions(answer.toDouble(), [1, -1, 2, -2], '$prefix$n'),
      steps: steps,
      hint: 'Read the numbers in the chart first.',
    ));
  }

  add(
    'How many fewer $item did ${names[job.$1]} $verb than ${names[job.$2]}?',
    values[job.$2] - values[job.$1],
    [
      '${names[job.$2]} has ${values[job.$2]} and ${names[job.$1]} has ${values[job.$1]}.',
      '${values[job.$2]} $minus ${values[job.$1]} = ${values[job.$2] - values[job.$1]}.',
      '${names[job.$1]} counted ${values[job.$2] - values[job.$1]} fewer $item.',
    ],
  );
  add(
    'What is the difference between the greatest count and the smallest count of $item?',
    hi - lo,
    [
      'The greatest count is $hi and the smallest count is $lo.',
      '$hi $minus $lo = ${hi - lo}.',
      'The difference is ${hi - lo} $item.',
    ],
  );
  add(
    'How many $item did ${names[1]} and ${names[3]} $verb combined?',
    values[1] + values[3],
    [
      '${names[1]} has ${values[1]} and ${names[3]} has ${values[3]}.',
      '${values[1]} + ${values[3]} = ${values[1] + values[3]}.',
      'Combined, the count is ${values[1] + values[3]} $item.',
    ],
  );
  add(
    'What was the count of $item for ${names[0]}?',
    values[0],
    [
      'Find ${names[0]} in the chart.',
      'The count for ${names[0]} is ${values[0]}.',
      '${names[0]} has a count of ${values[0]} $item.',
    ],
  );
  if (job.$3) {
    add(
      'How many $item were there altogether in the chart?',
      total,
      [
        'Add all four counts: ${values.join(' + ')}.',
        '${values.join(' + ')} = $total.',
        'Altogether, there were $total $item.',
      ],
    );
  }
  return out;
}

List<MathExercise> _barMore() => [
      ..._chartMore(
        'x3bar',
        'Reading a bar graph',
        'A bar graph shows points scored in a game. Liam scored 15, Maya scored 21, Noah scored 27, and Zoe scored 12.',
        'points',
        'score',
        const ['Liam', 'Maya', 'Noah', 'Zoe'],
        const [15, 21, 27, 12],
        const (0, 1, false),
      ),
      ..._chartMore(
        'x3barb',
        'Reading a bar graph',
        'A bar graph shows books read in a month. Sam read 18, Sara read 24, Lucas read 13, and Ava read 29.',
        'books',
        'read',
        const ['Sam', 'Sara', 'Lucas', 'Ava'],
        const [18, 24, 13, 29],
        const (0, 3, true),
      ),
      ..._chartMore(
        'x3barc',
        'Reading a bar graph',
        'A bar graph shows laps swum at the pool. Ethan swam 16, Ivy swam 23, Jay swam 10, and Kim swam 19.',
        'laps',
        'swim',
        const ['Ethan', 'Ivy', 'Jay', 'Kim'],
        const [16, 23, 10, 19],
        const (2, 1, true),
      ),
    ];

List<MathExercise> _picMore() => [
      ..._chartMore(
        'x3pic',
        'Reading a pictograph',
        'A pictograph shows apples picked at an orchard. Dan picked 20, Eve picked 14, Finn picked 26, and Gia picked 17. Each picture stands for 1 apple.',
        'apples',
        'pick',
        const ['Dan', 'Eve', 'Finn', 'Gia'],
        const [20, 14, 26, 17],
        const (1, 2, false),
      ),
      ..._chartMore(
        'x3picb',
        'Reading a pictograph',
        'A pictograph shows seashells found at a beach. Hal found 11, Ivy found 22, Jay found 15, and Lou found 24. Each picture stands for 1 seashell.',
        'seashells',
        'find',
        const ['Hal', 'Ivy', 'Jay', 'Lou'],
        const [11, 22, 15, 24],
        const (0, 3, true),
      ),
      ..._chartMore(
        'x3picc',
        'Reading a pictograph',
        'A pictograph shows cookies baked for a sale. Mia baked 25, Ned baked 18, Ola baked 28, and Pam baked 13. Each picture stands for 1 cookie.',
        'cookies',
        'bake',
        const ['Mia', 'Ned', 'Ola', 'Pam'],
        const [25, 18, 28, 13],
        const (3, 2, true),
      ),
    ];

List<MathExercise> _probMore() {
  const notItems = [
    ('A bag has 5 red marbles and 3 blue marbles. What is the probability of picking a marble that is not red?', 3, 8, ['3/10', '5/8', '1/8']),
    ('A spinner has 6 equal parts and 2 parts are green. What is the probability of not landing on green?', 4, 6, ['1/3', '4/8', '1/6']),
    ('A box has 7 pens and 3 pencils. One item is picked without looking. What is the probability of not picking a pen?', 3, 10, ['3/12', '7/10', '1/10']),
    ('A bag has 4 black socks and 4 white socks. What is the probability of picking a sock that is not black?', 4, 8, ['1/4', '4/10', '1/8']),
  ];
  const bothItems = [
    ('A bag has 2 red balls, 3 blue balls, and 5 green balls. What is the probability of picking a red or blue ball?', 5, 10, ['1/5', '5/12', '1/10']),
    ('A spinner has 8 equal parts: 3 are yellow, 1 is purple, and 4 are orange. What is the probability of landing on yellow or purple?', 4, 8, ['1/4', '4/10', '1/8']),
    ('A box has 4 crayons, 2 markers, and 6 pencils. One item is picked without looking. What is the probability of picking a crayon or a marker?', 6, 12, ['1/3', '6/10', '1/12']),
    ('A jar has 3 apple candies, 5 grape candies, and 2 lemon candies. What is the probability of picking an apple or lemon candy?', 5, 10, ['1/5', '5/8', '3/10']),
  ];
  const errorItems = [
    ('Ola says the probability of rolling a 5 on a number cube numbered 1 to 6 is 1/5. What is the probability, in lowest terms?', 1, 6, ['1/2', '1/3', '5/6']),
    ('A bag has 6 red counters and 2 blue counters. Sam says the probability of picking a blue counter is 2/6. What is the probability, in lowest terms?', 2, 8, ['1/2', '2/10', '1/8']),
    ('A spinner has 10 equal parts and 4 parts are striped. Zoe says the probability of landing on a striped part is 4/6. What is the probability, in lowest terms?', 4, 10, ['1/2', '4/8', '1/10']),
  ];
  const altItems = [
    ('Out of 9 marbles in a bag, 6 are spotted. One marble is picked without looking. How likely is it, as a fraction, that the marble is spotted?', 6, 9, ['1/3', '6/10', '1/9']),
    ('A wheel has 12 equal parts and 3 parts show a star. How likely is it, as a fraction, that the wheel lands on a star?', 3, 12, ['1/3', '3/10', '1/12']),
    ('Out of 7 cards in a pile, 2 show a moon. One card is picked without looking. How likely is it, as a fraction, that the card shows a moon?', 2, 7, ['1/2', '2/9', '5/7']),
  ];
  List<MathExercise> build(
    List<(String, int, int, List<String>)> items,
    String prefix,
    int start,
    String hint,
  ) =>
      [
        for (var i = 0; i < items.length; i++)
          drill(
            id: '$prefix${start + i}',
            grade: GradeLevel.three,
            strand: Strand.data,
            topic: 'Probability experiments',
            question: items[i].$1,
            answerValue: items[i].$2 / items[i].$3,
            answerText: fracStr(items[i].$2, items[i].$3),
            options: strOptions(
              fracStr(items[i].$2, items[i].$3),
              items[i].$4,
              '$prefix${start + i}',
            ),
            steps: _fracStepsM(
              items[i].$2,
              items[i].$3,
              'The probability is ${fracStr(items[i].$2, items[i].$3)}.',
            ),
            hint: hint,
          ),
      ];
  return [
    ...build(notItems, 'x3prb', 1, 'Count the outcomes that are not the named one.'),
    ...build(bothItems, 'x3prb', 5, 'Add the ways for both named outcomes.'),
    ...build(errorItems, 'x3prb', 9, 'Count the ways it can happen, then count all outcomes.'),
    ...build(altItems, 'x3prb', 12, 'Count the ways it can happen, then count all outcomes.'),
  ];
}

List<MathExercise> _areaMore() {
  const missingItems = [(24, 4), (35, 5), (42, 6)];
  const compareItems = [(5, 6, 4, 7), (7, 3, 5, 4), (6, 5, 8, 3)];
  const storyItems = [
    ('rug', 6, 4),
    ('poster', 5, 8),
    ('tray', 7, 3),
  ];
  const errorItems = [(4, 8), (6, 3), (5, 7)];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3area${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'A rectangle is covered by ${missingItems[i].$1} square tiles in ${missingItems[i].$2} equal rows. How many tiles are in each row?',
        answerValue: (missingItems[i].$1 ~/ missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 ~/ missingItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x3area${i + 1}',
        ),
        steps: [
          'Share the tiles equally among the rows.',
          '${missingItems[i].$1} ÷ ${missingItems[i].$2} = ${missingItems[i].$1 ~/ missingItems[i].$2}.',
          'Each row has ${missingItems[i].$1 ~/ missingItems[i].$2} tiles.',
        ],
        hint: 'Division undoes the rows times tiles multiplication.',
      ),
    for (var i = 0; i < compareItems.length; i++)
      drill(
        id: 'x3area${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'One rectangle has ${compareItems[i].$1} rows of ${compareItems[i].$2} tiles and another has ${compareItems[i].$3} rows of ${compareItems[i].$4} tiles. How many tiles cover the rectangle that uses more tiles?',
        answerValue: ((compareItems[i].$1 * compareItems[i].$2) >
                (compareItems[i].$3 * compareItems[i].$4)
            ? (compareItems[i].$1 * compareItems[i].$2)
            : (compareItems[i].$3 * compareItems[i].$4))
            .toDouble(),
        options: strOptions(
          fmtNum(((compareItems[i].$1 * compareItems[i].$2) >
                      (compareItems[i].$3 * compareItems[i].$4)
                  ? (compareItems[i].$1 * compareItems[i].$2)
                  : (compareItems[i].$3 * compareItems[i].$4))
              .toDouble()),
          [
            fmtNum(((compareItems[i].$1 * compareItems[i].$2) <
                        (compareItems[i].$3 * compareItems[i].$4)
                    ? (compareItems[i].$1 * compareItems[i].$2)
                    : (compareItems[i].$3 * compareItems[i].$4))
                .toDouble()),
            fmtNum(((compareItems[i].$1 * compareItems[i].$2) +
                    (compareItems[i].$3 * compareItems[i].$4))
                .toDouble()),
            fmtNum((((compareItems[i].$1 * compareItems[i].$2) >
                            (compareItems[i].$3 * compareItems[i].$4)
                        ? (compareItems[i].$1 * compareItems[i].$2)
                        : (compareItems[i].$3 * compareItems[i].$4)) -
                    4)
                .toDouble()),
          ],
          'x3area${i + 4}',
        ),
        steps: [
          'The first rectangle uses ${compareItems[i].$1} × ${compareItems[i].$2} = ${compareItems[i].$1 * compareItems[i].$2} tiles.',
          'The second rectangle uses ${compareItems[i].$3} × ${compareItems[i].$4} = ${compareItems[i].$3 * compareItems[i].$4} tiles.',
          'The rectangle that uses more tiles is covered by ${(compareItems[i].$1 * compareItems[i].$2) > (compareItems[i].$3 * compareItems[i].$4) ? (compareItems[i].$1 * compareItems[i].$2) : (compareItems[i].$3 * compareItems[i].$4)} tiles.',
        ],
        hint: 'Work out both tile counts, then compare them.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3area${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'A ${storyItems[i].$1} is tiled with ${storyItems[i].$2} rows and ${storyItems[i].$3} tiles in every row. How many tiles are on the ${storyItems[i].$1}?',
        answerValue: (storyItems[i].$2 * storyItems[i].$3).toDouble(),
        options: numOptions(
          (storyItems[i].$2 * storyItems[i].$3).toDouble(),
          [5, -5, 10, -10, 1],
          'x3area${i + 7}',
        ),
        steps: [
          'Multiply the rows by the tiles in each row.',
          '${storyItems[i].$2} × ${storyItems[i].$3} = ${storyItems[i].$2 * storyItems[i].$3}.',
          'The ${storyItems[i].$1} has ${storyItems[i].$2 * storyItems[i].$3} tiles.',
        ],
        hint: 'Multiply the rows by the tiles in each row.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3area${i + 10}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'Ola says a rectangle with ${errorItems[i].$1} rows of ${errorItems[i].$2} tiles needs ${errorItems[i].$1 * errorItems[i].$2 + 4} tiles. How many tiles does it really need?',
        answerValue: (errorItems[i].$1 * errorItems[i].$2).toDouble(),
        options: numOptions(
          (errorItems[i].$1 * errorItems[i].$2).toDouble(),
          [5, -5, 10, -10, 1],
          'x3area${i + 10}',
        ),
        steps: [
          'Multiply the rows by the tiles in each row.',
          '${errorItems[i].$1} × ${errorItems[i].$2} = ${errorItems[i].$1 * errorItems[i].$2}.',
          'It really needs ${errorItems[i].$1 * errorItems[i].$2} tiles.',
        ],
        hint: 'Multiply the rows by the tiles in each row.',
      ),
  ];
}

List<MathExercise> _perMore() {
  const squareSides = [6, 9, 11, 7];
  const triItems = [(5, 7, 6), (8, 6, 9), (4, 9, 7)];
  const missingItems = [(34, 9), (28, 6), (40, 12)];
  const storyItems = [(8, 5), (11, 4)];
  const errorItems = [(7, 5), (9, 4)];
  return [
    for (var i = 0; i < squareSides.length; i++)
      drill(
        id: 'x3per${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A square has sides of ${squareSides[i]} cm. What is its perimeter, in centimetres?',
        answerValue: (4 * squareSides[i]).toDouble(),
        options: numOptions(
          (4 * squareSides[i]).toDouble(),
          [2, -2, 5, -5, 10],
          'x3per${i + 1}',
        ),
        steps: [
          'A square has four equal sides. Add them all.',
          '${squareSides[i]} + ${squareSides[i]} + ${squareSides[i]} + ${squareSides[i]} = ${4 * squareSides[i]}.',
          'The perimeter is ${4 * squareSides[i]} cm.',
        ],
        hint: 'Add the side length four times.',
      ),
    for (var i = 0; i < triItems.length; i++)
      drill(
        id: 'x3per${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A triangle has sides of ${triItems[i].$1} cm, ${triItems[i].$2} cm, and ${triItems[i].$3} cm. What is its perimeter, in centimetres?',
        answerValue:
            (triItems[i].$1 + triItems[i].$2 + triItems[i].$3).toDouble(),
        options: numOptions(
          (triItems[i].$1 + triItems[i].$2 + triItems[i].$3).toDouble(),
          [2, -2, 5, -5, 10],
          'x3per${i + 5}',
        ),
        steps: [
          'Perimeter is the distance around the shape. Add all three sides.',
          '${triItems[i].$1} + ${triItems[i].$2} + ${triItems[i].$3} = ${triItems[i].$1 + triItems[i].$2 + triItems[i].$3}.',
          'The perimeter is ${triItems[i].$1 + triItems[i].$2 + triItems[i].$3} cm.',
        ],
        hint: 'Add all three side lengths.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3per${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A rectangle has a perimeter of ${missingItems[i].$1} cm and a length of ${missingItems[i].$2} cm. What is its width, in centimetres?',
        answerValue:
            ((missingItems[i].$1 ~/ 2) - missingItems[i].$2).toDouble(),
        options: numOptions(
          ((missingItems[i].$1 ~/ 2) - missingItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x3per${i + 8}',
        ),
        steps: [
          'Half the perimeter is one length plus one width: ${missingItems[i].$1} ÷ 2 = ${missingItems[i].$1 ~/ 2}.',
          'Take away the length: ${missingItems[i].$1 ~/ 2} $minus ${missingItems[i].$2} = ${(missingItems[i].$1 ~/ 2) - missingItems[i].$2}.',
          'The width is ${(missingItems[i].$1 ~/ 2) - missingItems[i].$2} cm.',
        ],
        hint: 'Half the perimeter holds one length and one width.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3per${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A garden is ${storyItems[i].$1} m long and ${storyItems[i].$2} m wide. A fence goes all the way around it. How many metres of fence are needed?',
        answerValue: (2 * storyItems[i].$1 + 2 * storyItems[i].$2).toDouble(),
        options: numOptions(
          (2 * storyItems[i].$1 + 2 * storyItems[i].$2).toDouble(),
          [2, -2, 5, -5, 10],
          'x3per${i + 11}',
        ),
        steps: [
          'Add all four sides of the garden.',
          '${storyItems[i].$1} + ${storyItems[i].$2} + ${storyItems[i].$1} + ${storyItems[i].$2} = ${2 * storyItems[i].$1 + 2 * storyItems[i].$2}.',
          'The fence is ${2 * storyItems[i].$1 + 2 * storyItems[i].$2} m long.',
        ],
        hint: 'The fence follows the perimeter of the garden.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3per${i + 13}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'Pam says the perimeter of a rectangle that is ${errorItems[i].$1} cm long and ${errorItems[i].$2} cm wide is ${errorItems[i].$1 + errorItems[i].$2} cm. What is the correct perimeter, in centimetres?',
        answerValue: (2 * errorItems[i].$1 + 2 * errorItems[i].$2).toDouble(),
        options: numOptions(
          (2 * errorItems[i].$1 + 2 * errorItems[i].$2).toDouble(),
          [2, -2, 5, -5, 10],
          'x3per${i + 13}',
        ),
        steps: [
          'A rectangle has four sides, so add the length and width twice each.',
          '${errorItems[i].$1} + ${errorItems[i].$2} + ${errorItems[i].$1} + ${errorItems[i].$2} = ${2 * errorItems[i].$1 + 2 * errorItems[i].$2}.',
          'The correct perimeter is ${2 * errorItems[i].$1 + 2 * errorItems[i].$2} cm.',
        ],
        hint: 'Count all four sides, not just two.',
      ),
  ];
}

List<MathExercise> _massMore() {
  const diffItems = [(3, 1750), (2, 1400), (5, 2600)];
  const missingItems = [(900, 350), (750, 425), (1200, 680)];
  const errorKilos = [4, 6];
  const sumItems = [(1500, 2500), (3200, 1800)];
  return [
    for (var i = 0; i < diffItems.length; i++)
      drill(
        id: 'x3mas${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'A dog has a mass of ${diffItems[i].$1} kilograms. A cat has a mass of ${diffItems[i].$2} grams. How many grams heavier is the dog than the cat?',
        answerValue: (diffItems[i].$1 * 1000 - diffItems[i].$2).toDouble(),
        options: numOptions(
          (diffItems[i].$1 * 1000 - diffItems[i].$2).toDouble(),
          [100, -100, 250, -250],
          'x3mas${i + 1}',
        ),
        steps: [
          'Change the dog mass into grams: ${diffItems[i].$1} × 1000 = ${diffItems[i].$1 * 1000} grams.',
          '${diffItems[i].$1 * 1000} $minus ${diffItems[i].$2} = ${diffItems[i].$1 * 1000 - diffItems[i].$2}.',
          'The dog is ${diffItems[i].$1 * 1000 - diffItems[i].$2} grams heavier.',
        ],
        hint: 'Change both masses into grams first.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3mas${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'Two bags have a total mass of ${missingItems[i].$1} grams. One bag has a mass of ${missingItems[i].$2} grams. What is the mass of the other bag, in grams?',
        answerValue: (missingItems[i].$1 - missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 - missingItems[i].$2).toDouble(),
          [50, -50, 100, -100],
          'x3mas${i + 4}',
        ),
        steps: [
          'Take the known mass away from the total.',
          '${missingItems[i].$1} $minus ${missingItems[i].$2} = ${missingItems[i].$1 - missingItems[i].$2}.',
          'The other bag has a mass of ${missingItems[i].$1 - missingItems[i].$2} grams.',
        ],
        hint: 'Subtraction finds the missing part of a total.',
      ),
    for (var i = 0; i < errorKilos.length; i++)
      drill(
        id: 'x3mas${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'Sam says ${errorKilos[i]} kilograms is ${errorKilos[i] * 100} grams. How many grams is it really?',
        answerValue: (errorKilos[i] * 1000).toDouble(),
        options: numOptions(
          (errorKilos[i] * 1000).toDouble(),
          [1000, -1000, 100, -100],
          'x3mas${i + 7}',
        ),
        steps: [
          'One kilogram is 1000 grams.',
          '${errorKilos[i]} × 1000 = ${errorKilos[i] * 1000}.',
          'It is really ${errorKilos[i] * 1000} grams.',
        ],
        hint: 'Multiply by 1000 to change kilograms into grams.',
      ),
    for (var i = 0; i < sumItems.length; i++)
      drill(
        id: 'x3mas${i + 9}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'A sack has a mass of ${sumItems[i].$1} grams and a crate has a mass of ${sumItems[i].$2} grams. What is their total mass, in kilograms?',
        answerValue: ((sumItems[i].$1 + sumItems[i].$2) ~/ 1000).toDouble(),
        options: numOptions(
          ((sumItems[i].$1 + sumItems[i].$2) ~/ 1000).toDouble(),
          [1, -1, 2, 10],
          'x3mas${i + 9}',
        ),
        steps: [
          'Add the masses: ${sumItems[i].$1} + ${sumItems[i].$2} = ${sumItems[i].$1 + sumItems[i].$2} grams.',
          'Change grams into kilograms: ${sumItems[i].$1 + sumItems[i].$2} ÷ 1000 = ${(sumItems[i].$1 + sumItems[i].$2) ~/ 1000}.',
          'The total mass is ${(sumItems[i].$1 + sumItems[i].$2) ~/ 1000} kilograms.',
        ],
        hint: 'Add first, then group the grams into thousands.',
      ),
    drill(
      id: 'x3mas11',
      grade: GradeLevel.three,
      strand: Strand.spatial,
      topic: 'Mass in grams and kilograms',
      question:
          'Which mass is greater, 1 kilogram or 850 grams? Give the greater mass in grams.',
      answerValue: 1000,
      options: numOptions(1000, [100, -100, 500, -500], 'x3mas11'),
      steps: [
        'Change 1 kilogram into grams: 1 × 1000 = ${1 * 1000} grams.',
        'Compare: ${1 * 1000} grams is more than 850 grams.',
        'The greater mass is ${1 * 1000} grams.',
      ],
      hint: 'Change both masses into grams first.',
    ),
  ];
}

List<MathExercise> _capMore() {
  const diffItems = [(14, 9), (19, 12), (23, 15)];
  const missingItems = [(26, 14), (31, 17), (18, 9)];
  const errorLitres = [5, 8];
  const sumItems = [(2500, 1500), (4200, 800)];
  return [
    for (var i = 0; i < diffItems.length; i++)
      drill(
        id: 'x3cap${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'One tank holds ${diffItems[i].$1} litres of water and another tank holds ${diffItems[i].$2} litres. How many more litres does the first tank hold?',
        answerValue: (diffItems[i].$1 - diffItems[i].$2).toDouble(),
        options: numOptions(
          (diffItems[i].$1 - diffItems[i].$2).toDouble(),
          [1, -1, 5, -5],
          'x3cap${i + 1}',
        ),
        steps: [
          'Take the smaller amount away from the larger amount.',
          '${diffItems[i].$1} $minus ${diffItems[i].$2} = ${diffItems[i].$1 - diffItems[i].$2}.',
          'The first tank holds ${diffItems[i].$1 - diffItems[i].$2} more litres.',
        ],
        hint: 'Subtract to compare the two amounts.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3cap${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'A barrel holds ${missingItems[i].$1} litres in all. ${missingItems[i].$2} litres are poured out. How many litres are left in the barrel?',
        answerValue: (missingItems[i].$1 - missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 - missingItems[i].$2).toDouble(),
          [1, -1, 5, -5],
          'x3cap${i + 4}',
        ),
        steps: [
          'Take the poured amount away from the full amount.',
          '${missingItems[i].$1} $minus ${missingItems[i].$2} = ${missingItems[i].$1 - missingItems[i].$2}.',
          'There are ${missingItems[i].$1 - missingItems[i].$2} litres left.',
        ],
        hint: 'Subtract the amount poured out.',
      ),
    for (var i = 0; i < errorLitres.length; i++)
      drill(
        id: 'x3cap${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'Ben says ${errorLitres[i]} litres is ${errorLitres[i] * 100} millilitres. How many millilitres is it really?',
        answerValue: (errorLitres[i] * 1000).toDouble(),
        options: numOptions(
          (errorLitres[i] * 1000).toDouble(),
          [1000, -1000, 100, -100],
          'x3cap${i + 7}',
        ),
        steps: [
          'One litre is 1000 millilitres.',
          '${errorLitres[i]} × 1000 = ${errorLitres[i] * 1000}.',
          'It is really ${errorLitres[i] * 1000} millilitres.',
        ],
        hint: 'Multiply by 1000 to change litres into millilitres.',
      ),
    for (var i = 0; i < sumItems.length; i++)
      drill(
        id: 'x3cap${i + 9}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'A jug holds ${sumItems[i].$1} millilitres and a pot holds ${sumItems[i].$2} millilitres. How many litres do they hold in all?',
        answerValue: ((sumItems[i].$1 + sumItems[i].$2) ~/ 1000).toDouble(),
        options: numOptions(
          ((sumItems[i].$1 + sumItems[i].$2) ~/ 1000).toDouble(),
          [1, -1, 2, 10],
          'x3cap${i + 9}',
        ),
        steps: [
          'Add the amounts: ${sumItems[i].$1} + ${sumItems[i].$2} = ${sumItems[i].$1 + sumItems[i].$2} millilitres.',
          'Change millilitres into litres: ${sumItems[i].$1 + sumItems[i].$2} ÷ 1000 = ${(sumItems[i].$1 + sumItems[i].$2) ~/ 1000}.',
          'They hold ${(sumItems[i].$1 + sumItems[i].$2) ~/ 1000} litres in all.',
        ],
        hint: 'Add first, then group the millilitres into thousands.',
      ),
    drill(
      id: 'x3cap11',
      grade: GradeLevel.three,
      strand: Strand.spatial,
      topic: 'Capacity in litres and millilitres',
      question:
          'Which amount is greater, 1 litre or 750 millilitres? Give the greater amount in millilitres.',
      answerValue: 1000,
      options: numOptions(1000, [100, -100, 500, -500], 'x3cap11'),
      steps: [
        'Change 1 litre into millilitres: 1 × 1000 = ${1 * 1000} millilitres.',
        'Compare: ${1 * 1000} millilitres is more than 750 millilitres.',
        'The greater amount is ${1 * 1000} millilitres.',
      ],
      hint: 'Change both amounts into millilitres first.',
    ),
  ];
}

List<MathExercise> _addMoneyMore() {
  const missingItems = [(275, 600), (340, 825), (185, 550), (460, 910)];
  const tripleItems = [(125, 250, 175), (340, 160, 285)];
  const errorItems = [(215, 345), (475, 260), (138, 462)];
  const compareItems = [
    (225, 175, 150, 320),
    (480, 210, 350, 275),
  ];
  const storyItems = [
    ('Sara', 365, 240, 'hat', 'scarf'),
    ('Noah', 520, 355, 'ball', 'bat'),
    ('Ava', 275, 430, 'plant', 'pot'),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x3mon${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'A toy and a book cost ${_money(missingItems[i].$2)} in all. The book costs ${_money(missingItems[i].$1)}. What is the cost of the toy in dollars?',
        answerValue: (missingItems[i].$2 - missingItems[i].$1) / 100,
        options: numOptions(
          (missingItems[i].$2 - missingItems[i].$1) / 100,
          [1, -1, 0.25, -0.25],
          'x3mon${i + 1}',
        ),
        steps: [
          'Work in cents: ${missingItems[i].$2} cents $minus ${missingItems[i].$1} cents = ${missingItems[i].$2 - missingItems[i].$1} cents.',
          '${missingItems[i].$2 - missingItems[i].$1} cents is ${_money(missingItems[i].$2 - missingItems[i].$1)}.',
          'The toy costs ${_money(missingItems[i].$2 - missingItems[i].$1)}.',
        ],
        hint: 'Take the known cost away from the total.',
      ),
    for (var i = 0; i < tripleItems.length; i++)
      drill(
        id: 'x3mon${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'A pen costs ${_money(tripleItems[i].$1)}, a ruler costs ${_money(tripleItems[i].$2)}, and a notebook costs ${_money(tripleItems[i].$3)}. What is the total cost in dollars?',
        answerValue:
            (tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3) / 100,
        options: numOptions(
          (tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3) / 100,
          [1, -1, 0.25, -0.25],
          'x3mon${i + 5}',
        ),
        steps: [
          'Work in cents: ${tripleItems[i].$1} + ${tripleItems[i].$2} = ${tripleItems[i].$1 + tripleItems[i].$2} cents.',
          'Add the last item: ${tripleItems[i].$1 + tripleItems[i].$2} + ${tripleItems[i].$3} = ${tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3} cents.',
          'The total cost is ${_money(tripleItems[i].$1 + tripleItems[i].$2 + tripleItems[i].$3)}.',
        ],
        hint: 'Add the cents first, then write the total in dollars.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3mon${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'Dan says a snack costing ${_money(errorItems[i].$1)} and a drink costing ${_money(errorItems[i].$2)} cost ${_money(errorItems[i].$1 + errorItems[i].$2 + 100)} in all. What is the correct total cost in dollars?',
        answerValue: (errorItems[i].$1 + errorItems[i].$2) / 100,
        options: numOptions(
          (errorItems[i].$1 + errorItems[i].$2) / 100,
          [1, -1, 0.25, -0.25],
          'x3mon${i + 7}',
        ),
        steps: [
          'Work in cents: ${errorItems[i].$1} cents + ${errorItems[i].$2} cents = ${errorItems[i].$1 + errorItems[i].$2} cents.',
          '${errorItems[i].$1 + errorItems[i].$2} cents is ${_money(errorItems[i].$1 + errorItems[i].$2)}.',
          'The correct total cost is ${_money(errorItems[i].$1 + errorItems[i].$2)}.',
        ],
        hint: 'Add the cents first, then write the total in dollars.',
      ),
    for (var i = 0; i < compareItems.length; i++)
      drill(
        id: 'x3mon${i + 10}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'Which pair costs more, ${_money(compareItems[i].$1)} plus ${_money(compareItems[i].$2)} or ${_money(compareItems[i].$3)} plus ${_money(compareItems[i].$4)}? Give the greater total in dollars.',
        answerValue: ((compareItems[i].$1 + compareItems[i].$2) >
                (compareItems[i].$3 + compareItems[i].$4)
            ? (compareItems[i].$1 + compareItems[i].$2)
            : (compareItems[i].$3 + compareItems[i].$4))
            / 100,
        options: strOptions(
          fmtNum(((compareItems[i].$1 + compareItems[i].$2) >
                      (compareItems[i].$3 + compareItems[i].$4)
                  ? (compareItems[i].$1 + compareItems[i].$2)
                  : (compareItems[i].$3 + compareItems[i].$4)) /
              100),
          [
            fmtNum(((compareItems[i].$1 + compareItems[i].$2) <
                        (compareItems[i].$3 + compareItems[i].$4)
                    ? (compareItems[i].$1 + compareItems[i].$2)
                    : (compareItems[i].$3 + compareItems[i].$4)) /
                100),
            fmtNum((compareItems[i].$1 +
                    compareItems[i].$2 +
                    compareItems[i].$3 +
                    compareItems[i].$4) /
                100),
            fmtNum((((compareItems[i].$1 + compareItems[i].$2) >
                            (compareItems[i].$3 + compareItems[i].$4)
                        ? (compareItems[i].$1 + compareItems[i].$2)
                        : (compareItems[i].$3 + compareItems[i].$4)) -
                    100) /
                100),
          ],
          'x3mon${i + 10}',
        ),
        steps: [
          'The first pair costs ${_money(compareItems[i].$1 + compareItems[i].$2)} and the second pair costs ${_money(compareItems[i].$3 + compareItems[i].$4)}.',
          'Compare the two totals.',
          'The greater total is ${_money((compareItems[i].$1 + compareItems[i].$2) > (compareItems[i].$3 + compareItems[i].$4) ? (compareItems[i].$1 + compareItems[i].$2) : (compareItems[i].$3 + compareItems[i].$4))}.',
        ],
        hint: 'Work out both totals, then compare them.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x3mon${i + 12}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            '${storyItems[i].$1} buys a ${storyItems[i].$4} for ${_money(storyItems[i].$2)} and a ${storyItems[i].$5} for ${_money(storyItems[i].$3)}. How much does ${storyItems[i].$1} spend in all, in dollars?',
        answerValue: (storyItems[i].$2 + storyItems[i].$3) / 100,
        options: numOptions(
          (storyItems[i].$2 + storyItems[i].$3) / 100,
          [1, -1, 0.25, -0.25],
          'x3mon${i + 12}',
        ),
        steps: [
          'Work in cents: ${storyItems[i].$2} cents + ${storyItems[i].$3} cents = ${storyItems[i].$2 + storyItems[i].$3} cents.',
          '${storyItems[i].$2 + storyItems[i].$3} cents is ${_money(storyItems[i].$2 + storyItems[i].$3)}.',
          '${storyItems[i].$1} spends ${_money(storyItems[i].$2 + storyItems[i].$3)} in all.',
        ],
        hint: 'Add the cents first, then write the total in dollars.',
      ),
  ];
}

List<MathExercise> _budMore() {
  const neededItems = [
    ('Maya', 45, 28, 'kite'),
    ('Liam', 60, 35, 'drum'),
    ('Sara', 85, 57, 'tent'),
  ];
  const oneItems = [
    ('Emma', 40, 23, 'doll'),
    ('Noah', 55, 31, 'truck'),
    ('Zoe', 70, 44, 'train set'),
  ];
  const earnItems = [
    ('Lucas', 15, 5),
    ('Ava', 12, 6),
    ('Sam', 18, 4),
  ];
  const errorItems = [
    ('Ben', 50, 20, 12),
    ('Gia', 90, 35, 25),
  ];
  const perWeekItems = [(48, 4), (63, 3)];
  return [
    for (var i = 0; i < neededItems.length; i++)
      drill(
        id: 'x3bud${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            '${neededItems[i].$1} wants to buy a ${neededItems[i].$4} for \$${neededItems[i].$2} and has saved \$${neededItems[i].$3}. How many more dollars does ${neededItems[i].$1} need to save?',
        answerValue: (neededItems[i].$2 - neededItems[i].$3).toDouble(),
        options: numOptions(
          (neededItems[i].$2 - neededItems[i].$3).toDouble(),
          [5, -5, 10, -10],
          'x3bud${i + 1}',
        ),
        steps: [
          'Take what is saved away from the price.',
          '\$${neededItems[i].$2} $minus \$${neededItems[i].$3} = \$${neededItems[i].$2 - neededItems[i].$3}.',
          '${neededItems[i].$1} needs \$${neededItems[i].$2 - neededItems[i].$3} more.',
        ],
        hint: 'Subtract the saving from the price.',
      ),
    for (var i = 0; i < oneItems.length; i++)
      drill(
        id: 'x3bud${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            '${oneItems[i].$1} has \$${oneItems[i].$2} and buys a ${oneItems[i].$4} for \$${oneItems[i].$3}. How many dollars are left?',
        answerValue: (oneItems[i].$2 - oneItems[i].$3).toDouble(),
        options: numOptions(
          (oneItems[i].$2 - oneItems[i].$3).toDouble(),
          [5, -5, 10, -10],
          'x3bud${i + 4}',
        ),
        steps: [
          'Take the price away from the money ${oneItems[i].$1} has.',
          '\$${oneItems[i].$2} $minus \$${oneItems[i].$3} = \$${oneItems[i].$2 - oneItems[i].$3}.',
          '${oneItems[i].$1} has \$${oneItems[i].$2 - oneItems[i].$3} left.',
        ],
        hint: 'Take the cost away from the starting amount.',
      ),
    for (var i = 0; i < earnItems.length; i++)
      drill(
        id: 'x3bud${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            '${earnItems[i].$1} earns \$${earnItems[i].$2} each Saturday for ${earnItems[i].$3} Saturdays. How many dollars does ${earnItems[i].$1} earn in all?',
        answerValue: (earnItems[i].$2 * earnItems[i].$3).toDouble(),
        options: numOptions(
          (earnItems[i].$2 * earnItems[i].$3).toDouble(),
          [10, -10, 25, -25],
          'x3bud${i + 7}',
        ),
        steps: [
          'Multiply the pay for one Saturday by the number of Saturdays.',
          '\$${earnItems[i].$2} × ${earnItems[i].$3} = \$${earnItems[i].$2 * earnItems[i].$3}.',
          '${earnItems[i].$1} earns \$${earnItems[i].$2 * earnItems[i].$3} in all.',
        ],
        hint: 'Equal amounts each week can be multiplied.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3bud${i + 10}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            '${errorItems[i].$1} has \$${errorItems[i].$2}, spends \$${errorItems[i].$3} on a game and \$${errorItems[i].$4} on a snack, and says \$${errorItems[i].$2 - errorItems[i].$3 - errorItems[i].$4 + 5} is left. How many dollars are really left?',
        answerValue:
            (errorItems[i].$2 - errorItems[i].$3 - errorItems[i].$4)
                .toDouble(),
        options: numOptions(
          (errorItems[i].$2 - errorItems[i].$3 - errorItems[i].$4)
              .toDouble(),
          [5, -5, 10, -10],
          'x3bud${i + 10}',
        ),
        steps: [
          'Add what was spent: \$${errorItems[i].$3} + \$${errorItems[i].$4} = \$${errorItems[i].$3 + errorItems[i].$4}.',
          'Take that away: \$${errorItems[i].$2} $minus \$${errorItems[i].$3 + errorItems[i].$4} = \$${errorItems[i].$2 - errorItems[i].$3 - errorItems[i].$4}.',
          '${errorItems[i].$1} really has \$${errorItems[i].$2 - errorItems[i].$3 - errorItems[i].$4} left.',
        ],
        hint: 'Work out what was spent first.',
      ),
    for (var i = 0; i < perWeekItems.length; i++)
      drill(
        id: 'x3bud${i + 12}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'Hal saves the same number of dollars each week and saves \$${perWeekItems[i].$1} in ${perWeekItems[i].$2} weeks. How many dollars does Hal save each week?',
        answerValue: (perWeekItems[i].$1 ~/ perWeekItems[i].$2).toDouble(),
        options: numOptions(
          (perWeekItems[i].$1 ~/ perWeekItems[i].$2).toDouble(),
          [1, -1, 5, -5],
          'x3bud${i + 12}',
        ),
        steps: [
          'Share the total saving equally among the weeks.',
          '\$${perWeekItems[i].$1} ÷ ${perWeekItems[i].$2} = \$${perWeekItems[i].$1 ~/ perWeekItems[i].$2}.',
          'Hal saves \$${perWeekItems[i].$1 ~/ perWeekItems[i].$2} each week.',
        ],
        hint: 'Division shares the total into equal weekly parts.',
      ),
  ];
}

List<MathExercise> _chgMore() {
  const coinItems = [
    (475, 5, 100),
    (620, 7, 100),
    (340, 2, 200),
  ];
  const twoItems = [
    (10, 235, 340),
    (20, 675, 425),
    (5, 125, 260),
    (20, 840, 565),
  ];
  const errorItems = [
    (10, 565),
    (20, 1130),
    (5, 285),
  ];
  const missingCostItems = [
    (10, 325),
    (20, 675),
    (5, 140),
    (20, 1150),
  ];
  return [
    for (var i = 0; i < coinItems.length; i++)
      drill(
        id: 'x3chg${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A muffin costs ${_money(coinItems[i].$1)}. You pay with ${coinItems[i].$2} coins of ${coinItems[i].$3} cents each. How much change do you get, in dollars?',
        answerValue:
            (coinItems[i].$2 * coinItems[i].$3 - coinItems[i].$1) / 100,
        options: numOptions(
          (coinItems[i].$2 * coinItems[i].$3 - coinItems[i].$1) / 100,
          [1, -1, 0.5, -0.5],
          'x3chg${i + 1}',
        ),
        steps: [
          'Work in cents. You paid ${coinItems[i].$2} × ${coinItems[i].$3} = ${coinItems[i].$2 * coinItems[i].$3} cents.',
          '${coinItems[i].$2 * coinItems[i].$3} $minus ${coinItems[i].$1} = ${coinItems[i].$2 * coinItems[i].$3 - coinItems[i].$1} cents.',
          'Your change is ${_money(coinItems[i].$2 * coinItems[i].$3 - coinItems[i].$1)}.',
        ],
        hint: 'Work out what you paid first, in cents.',
      ),
    for (var i = 0; i < twoItems.length; i++)
      drill(
        id: 'x3chg${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A juice costs ${_money(twoItems[i].$2)} and a cookie costs ${_money(twoItems[i].$3)}. You pay for both with a \$${twoItems[i].$1} bill. How much change do you get, in dollars?',
        answerValue:
            (twoItems[i].$1 * 100 - twoItems[i].$2 - twoItems[i].$3) / 100,
        options: numOptions(
          (twoItems[i].$1 * 100 - twoItems[i].$2 - twoItems[i].$3) / 100,
          [1, -1, 0.5, -0.5],
          'x3chg${i + 4}',
        ),
        steps: [
          'Add the costs: ${twoItems[i].$2} cents + ${twoItems[i].$3} cents = ${twoItems[i].$2 + twoItems[i].$3} cents.',
          '${twoItems[i].$1 * 100} $minus ${twoItems[i].$2 + twoItems[i].$3} = ${twoItems[i].$1 * 100 - twoItems[i].$2 - twoItems[i].$3} cents.',
          'Your change is ${_money(twoItems[i].$1 * 100 - twoItems[i].$2 - twoItems[i].$3)}.',
        ],
        hint: 'Add the two costs before taking them away.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x3chg${i + 8}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A toy costs ${_money(errorItems[i].$2)}. You pay with a \$${errorItems[i].$1} bill and the clerk says your change is ${_money(errorItems[i].$1 * 100 - errorItems[i].$2 + 100)}. How much change should you really get, in dollars?',
        answerValue: (errorItems[i].$1 * 100 - errorItems[i].$2) / 100,
        options: numOptions(
          (errorItems[i].$1 * 100 - errorItems[i].$2) / 100,
          [1, -1, 0.5, -0.5],
          'x3chg${i + 8}',
        ),
        steps: [
          'Work in cents. You paid ${errorItems[i].$1 * 100} cents and the toy costs ${errorItems[i].$2} cents.',
          '${errorItems[i].$1 * 100} $minus ${errorItems[i].$2} = ${errorItems[i].$1 * 100 - errorItems[i].$2} cents.',
          'Your change should be ${_money(errorItems[i].$1 * 100 - errorItems[i].$2)}.',
        ],
        hint: 'Take the cost away from what you paid.',
      ),
    for (var i = 0; i < missingCostItems.length; i++)
      drill(
        id: 'x3chg${i + 11}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'You pay for a game with a \$${missingCostItems[i].$1} bill and get ${_money(missingCostItems[i].$2)} in change. How much did the game cost, in dollars?',
        answerValue:
            (missingCostItems[i].$1 * 100 - missingCostItems[i].$2) / 100,
        options: numOptions(
          (missingCostItems[i].$1 * 100 - missingCostItems[i].$2) / 100,
          [1, -1, 0.5, -0.5],
          'x3chg${i + 11}',
        ),
        steps: [
          'Work in cents. You paid ${missingCostItems[i].$1 * 100} cents and got ${missingCostItems[i].$2} cents back.',
          '${missingCostItems[i].$1 * 100} $minus ${missingCostItems[i].$2} = ${missingCostItems[i].$1 * 100 - missingCostItems[i].$2} cents.',
          'The game cost ${_money(missingCostItems[i].$1 * 100 - missingCostItems[i].$2)}.',
        ],
        hint: 'Take the change away from what you paid.',
      ),
  ];
}
