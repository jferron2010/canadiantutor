// Extra grade 2 drills that deepen every grade 2 topic pool.
// Each topic gains new question shapes alongside the shapes the
// original grade 2 file already uses: missing value and inverse
// forms, comparison forms, ordering forms, small applied story
// forms, and error spotting forms. Answers are computed from
// the operands, never typed twice. All user facing text avoids
// dashes, matching the rest of the app.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade2MoreDrills => [
      ..._xPlaceValue(),
      ..._xAdd100(),
      ..._xSub100(),
      ..._xSkipCount(),
      ..._xEqualGroups(),
      ..._xFractionsWhole(),
      ..._xCompareNums(),
      ..._xGrowPattern(),
      ..._xMissingNumber(),
      ..._xCoding(),
      ..._xBarGraph(),
      ..._xPictograph(),
      ..._xProbability(),
      ..._xMeasureCm(),
      ..._xCmAndM(),
      ..._xTimeHalf(),
      ..._xAddMoney(),
      ..._xChangeDollar(),
    ];

/// Addition steps that split the second number into tens and
/// ones. The last step states the answer.
List<String> _xAddSteps(int a, int b) {
  final bt = (b ~/ 10) * 10;
  final bo = b % 10;
  final steps = <String>[
    'Split $b into $bt and $bo.',
    '$a + $bt = ${a + bt}.',
  ];
  if (bo > 0) {
    steps.add('${a + bt} + $bo = ${a + b}.');
  }
  steps.add('$a + $b = ${a + b}.');
  return steps;
}

/// Subtraction steps that split the number taken away into tens
/// and ones. The last step states the answer.
List<String> _xSubSteps(int a, int b) {
  final bt = (b ~/ 10) * 10;
  final bo = b % 10;
  final steps = <String>[
    'Split $b into $bt and $bo.',
    '$a $minus $bt = ${a - bt}.',
  ];
  if (bo > 0) {
    steps.add('${a - bt} $minus $bo = ${a - b}.');
  }
  steps.add('$a $minus $b = ${a - b}.');
  return steps;
}

List<MathExercise> _xPlaceValue() {
  const hundredsDigitNums = [147, 185, 163, 129];
  const buildItems = [
    (1, 4, 7),
    (1, 8, 3),
    (1, 2, 9),
    (1, 6, 5),
  ];
  const moreItems = [58, 134, 91, 176];
  const fewerItems = [73, 148, 96, 182];
  return [
    for (var i = 0; i < hundredsDigitNums.length; i++)
      drill(
        id: 'x2pv${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question: 'What is the hundreds digit in ${hundredsDigitNums[i]}?',
        answerValue: (hundredsDigitNums[i] ~/ 100).toDouble(),
        options: numOptions(
          (hundredsDigitNums[i] ~/ 100).toDouble(),
          [1, 2, -1, 10],
          'x2pv${i + 1}',
        ),
        steps: [
          'Read the places from the right: ones, then tens, then hundreds.',
          'The digit in the hundreds place of ${hundredsDigitNums[i]} is ${hundredsDigitNums[i] ~/ 100}.',
        ],
        hint: 'The hundreds place is the third digit from the right.',
      ),
    for (var i = 0; i < buildItems.length; i++)
      drill(
        id: 'x2pv${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question:
            'What number has ${buildItems[i].$1} hundred, ${buildItems[i].$2} tens, and ${buildItems[i].$3} ones?',
        answerValue:
            (buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3)
                .toDouble(),
        options: numOptions(
          (buildItems[i].$1 * 100 +
                  buildItems[i].$2 * 10 +
                  buildItems[i].$3)
              .toDouble(),
          [10, -10, 1, -1],
          'x2pv${i + 5}',
        ),
        steps: [
          '${buildItems[i].$1} hundred is ${buildItems[i].$1 * 100}, ${buildItems[i].$2} tens is ${buildItems[i].$2 * 10}, and ${buildItems[i].$3} ones is ${buildItems[i].$3}.',
          'Add the parts: ${buildItems[i].$1 * 100} + ${buildItems[i].$2 * 10} + ${buildItems[i].$3} = ${buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3}.',
          'The number is ${buildItems[i].$1 * 100 + buildItems[i].$2 * 10 + buildItems[i].$3}.',
        ],
        hint: 'Add the value of each place together.',
      ),
    for (var i = 0; i < moreItems.length; i++)
      drill(
        id: 'x2pv${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question: 'What number is 10 more than ${moreItems[i]}?',
        answerValue: (moreItems[i] + 10).toDouble(),
        options: numOptions(
          (moreItems[i] + 10).toDouble(),
          [1, -1, 100, -10],
          'x2pv${i + 9}',
        ),
        steps: [
          'Adding 10 grows the tens place by one ten.',
          '${moreItems[i]} + 10 = ${moreItems[i] + 10}.',
          'The number 10 more than ${moreItems[i]} is ${moreItems[i] + 10}.',
        ],
        hint: 'Only the tens place changes when you add 10.',
      ),
    for (var i = 0; i < fewerItems.length; i++)
      drill(
        id: 'x2pv${i + 13}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question: 'What number is 10 less than ${fewerItems[i]}?',
        answerValue: (fewerItems[i] - 10).toDouble(),
        options: numOptions(
          (fewerItems[i] - 10).toDouble(),
          [1, -1, 10, 100],
          'x2pv${i + 13}',
        ),
        steps: [
          'Taking away 10 shrinks the tens place by one ten.',
          '${fewerItems[i]} $minus 10 = ${fewerItems[i] - 10}.',
          'The number 10 less than ${fewerItems[i]} is ${fewerItems[i] - 10}.',
        ],
        hint: 'Only the tens place changes when you take away 10.',
      ),
  ];
}

List<MathExercise> _xAdd100() {
  const storyItems = [
    ('Nora', 'buttons', 38, 45),
    ('Owen', 'shells', 54, 29),
    ('Ruth', 'beads', 47, 36),
    ('Cole', 'coins', 65, 28),
  ];
  const missingItems = [
    (43, 91),
    (56, 84),
    (37, 72),
    (64, 98),
  ];
  const twoStepItems = [
    (28, 35, 17),
    (46, 24, 19),
    (39, 42, 13),
  ];
  const errorItems = [
    (57, 26, 73),
    (48, 35, 93),
    (66, 27, 83),
  ];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x2add${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            '${storyItems[i].$1} collects ${storyItems[i].$3} ${storyItems[i].$2} on Monday and ${storyItems[i].$4} ${storyItems[i].$2} on Tuesday. How many ${storyItems[i].$2} did ${storyItems[i].$1} collect in all?',
        answerValue: (storyItems[i].$3 + storyItems[i].$4).toDouble(),
        options: numOptions(
          (storyItems[i].$3 + storyItems[i].$4).toDouble(),
          [1, -1, 10, -10],
          'x2add${i + 1}',
        ),
        steps: _xAddSteps(storyItems[i].$3, storyItems[i].$4),
        hint: 'Add the two days together.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x2add${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'A jar holds ${missingItems[i].$2} marbles in all. ${missingItems[i].$1} marbles are red and the rest are blue. How many marbles are blue?',
        answerValue: (missingItems[i].$2 - missingItems[i].$1).toDouble(),
        options: numOptions(
          (missingItems[i].$2 - missingItems[i].$1).toDouble(),
          [1, -1, 10, -10],
          'x2add${i + 5}',
        ),
        steps: [
          'Take the red marbles away from the whole jar.',
          ..._xSubSteps(missingItems[i].$2, missingItems[i].$1),
          'There are ${missingItems[i].$2 - missingItems[i].$1} blue marbles.',
        ],
        hint: 'Take the part you know away from the whole.',
      ),
    for (var i = 0; i < twoStepItems.length; i++)
      drill(
        id: 'x2add${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'What is ${twoStepItems[i].$1} + ${twoStepItems[i].$2} + ${twoStepItems[i].$3}?',
        answerValue:
            (twoStepItems[i].$1 + twoStepItems[i].$2 + twoStepItems[i].$3)
                .toDouble(),
        options: numOptions(
          (twoStepItems[i].$1 + twoStepItems[i].$2 + twoStepItems[i].$3)
              .toDouble(),
          [1, -1, 10, -10],
          'x2add${i + 9}',
        ),
        steps: [
          'Add the first two numbers: ${twoStepItems[i].$1} + ${twoStepItems[i].$2} = ${twoStepItems[i].$1 + twoStepItems[i].$2}.',
          'Add the last number: ${twoStepItems[i].$1 + twoStepItems[i].$2} + ${twoStepItems[i].$3} = ${twoStepItems[i].$1 + twoStepItems[i].$2 + twoStepItems[i].$3}.',
          'The total is ${twoStepItems[i].$1 + twoStepItems[i].$2 + twoStepItems[i].$3}.',
        ],
        hint: 'Add two numbers at a time.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x2add${i + 12}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'Sam adds ${errorItems[i].$1} + ${errorItems[i].$2} and gets ${errorItems[i].$3}. What is the right answer?',
        answerValue: (errorItems[i].$1 + errorItems[i].$2).toDouble(),
        options: numOptions(
          (errorItems[i].$1 + errorItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2add${i + 12}',
        ),
        steps: _xAddSteps(errorItems[i].$1, errorItems[i].$2),
        hint: 'Work the sum out yourself and compare.',
      ),
  ];
}

List<MathExercise> _xSub100() {
  const storyItems = [
    ('Lena', 'stickers', 86, 47),
    ('Marco', 'cards', 73, 38),
    ('Tara', 'apples', 92, 56),
    ('Omar', 'pencils', 64, 29),
  ];
  const compareItems = [
    (88, 53, 41),
    (76, 34, 58),
    (95, 62, 47),
    (83, 45, 29),
  ];
  const twoStepItems = [
    (97, 32, 24),
    (85, 26, 31),
    (79, 43, 18),
  ];
  const errorItems = [
    (84, 37, 57),
    (92, 48, 54),
    (71, 26, 55),
  ];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x2sub${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            '${storyItems[i].$1} bakes ${storyItems[i].$3} muffins and sells ${storyItems[i].$4} of them at the fair. How many muffins does ${storyItems[i].$1} have left?',
        answerValue: (storyItems[i].$3 - storyItems[i].$4).toDouble(),
        options: numOptions(
          (storyItems[i].$3 - storyItems[i].$4).toDouble(),
          [1, -1, 10, -10],
          'x2sub${i + 1}',
        ),
        steps: _xSubSteps(storyItems[i].$3, storyItems[i].$4),
        hint: 'Selling some means taking them away.',
      ),
    for (var i = 0; i < compareItems.length; i++)
      drill(
        id: 'x2sub${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'Team A scored ${compareItems[i].$1} points. Team B scored ${compareItems[i].$2} points. How many more points did Team A score than Team B?',
        answerValue: (compareItems[i].$1 - compareItems[i].$2).toDouble(),
        options: numOptions(
          (compareItems[i].$1 - compareItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2sub${i + 5}',
        ),
        steps: _xSubSteps(compareItems[i].$1, compareItems[i].$2),
        hint: 'Take the smaller score away from the bigger score.',
      ),
    for (var i = 0; i < twoStepItems.length; i++)
      drill(
        id: 'x2sub${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'What is ${twoStepItems[i].$1} $minus ${twoStepItems[i].$2} $minus ${twoStepItems[i].$3}?',
        answerValue:
            (twoStepItems[i].$1 - twoStepItems[i].$2 - twoStepItems[i].$3)
                .toDouble(),
        options: numOptions(
          (twoStepItems[i].$1 - twoStepItems[i].$2 - twoStepItems[i].$3)
              .toDouble(),
          [1, -1, 10, -10],
          'x2sub${i + 9}',
        ),
        steps: [
          'Take away the first number: ${twoStepItems[i].$1} $minus ${twoStepItems[i].$2} = ${twoStepItems[i].$1 - twoStepItems[i].$2}.',
          'Take away the next number: ${twoStepItems[i].$1 - twoStepItems[i].$2} $minus ${twoStepItems[i].$3} = ${twoStepItems[i].$1 - twoStepItems[i].$2 - twoStepItems[i].$3}.',
          'The answer is ${twoStepItems[i].$1 - twoStepItems[i].$2 - twoStepItems[i].$3}.',
        ],
        hint: 'Take away one number at a time.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x2sub${i + 12}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'Sam works out ${errorItems[i].$1} $minus ${errorItems[i].$2} and gets ${errorItems[i].$3}. What is the right answer?',
        answerValue: (errorItems[i].$1 - errorItems[i].$2).toDouble(),
        options: numOptions(
          (errorItems[i].$1 - errorItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2sub${i + 12}',
        ),
        steps: _xSubSteps(errorItems[i].$1, errorItems[i].$2),
        hint: 'Work the subtraction out yourself and compare.',
      ),
  ];
}

List<MathExercise> _xSkipCount() {
  const missingItems = [
    (14, 7),
    (18, 6),
    (25, 5),
    (40, 10),
  ];
  const backItems = [
    (40, 5),
    (60, 10),
    (36, 4),
    (75, 25),
  ];
  const beforeItems = [
    (10, 5),
    (21, 3),
    (24, 4),
    (100, 25),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x2skp${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Count by ${missingItems[i].$2}s. What number is missing? ${missingItems[i].$1}, ?, ${missingItems[i].$1 + 2 * missingItems[i].$2}, ${missingItems[i].$1 + 3 * missingItems[i].$2}',
        answerValue: (missingItems[i].$1 + missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 + missingItems[i].$2).toDouble(),
          [
            missingItems[i].$2.toDouble(),
            (-missingItems[i].$2).toDouble(),
            1,
            -1,
          ],
          'x2skp${i + 1}',
        ),
        steps: [
          'Each number goes up by ${missingItems[i].$2}.',
          '${missingItems[i].$1} + ${missingItems[i].$2} = ${missingItems[i].$1 + missingItems[i].$2}.',
          'The missing number is ${missingItems[i].$1 + missingItems[i].$2}.',
        ],
        hint: 'Add the counting step to the number before the gap.',
      ),
    for (var i = 0; i < backItems.length; i++)
      drill(
        id: 'x2skp${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Count back by ${backItems[i].$2}s. What comes next? ${backItems[i].$1}, ${backItems[i].$1 - backItems[i].$2}, ${backItems[i].$1 - 2 * backItems[i].$2}, ...',
        answerValue: (backItems[i].$1 - 3 * backItems[i].$2).toDouble(),
        options: numOptions(
          (backItems[i].$1 - 3 * backItems[i].$2).toDouble(),
          [
            backItems[i].$2.toDouble(),
            (-backItems[i].$2).toDouble(),
            1,
            -1,
          ],
          'x2skp${i + 5}',
        ),
        steps: [
          'Each number goes down by ${backItems[i].$2}.',
          '${backItems[i].$1 - 2 * backItems[i].$2} $minus ${backItems[i].$2} = ${backItems[i].$1 - 3 * backItems[i].$2}.',
          'The next number is ${backItems[i].$1 - 3 * backItems[i].$2}.',
        ],
        hint: 'Take the same amount away each time.',
      ),
    for (var i = 0; i < beforeItems.length; i++)
      drill(
        id: 'x2skp${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'When you count by ${beforeItems[i].$2}s, what number comes just before ${beforeItems[i].$1}?',
        answerValue: (beforeItems[i].$1 - beforeItems[i].$2).toDouble(),
        options: numOptions(
          (beforeItems[i].$1 - beforeItems[i].$2).toDouble(),
          [
            beforeItems[i].$2.toDouble(),
            (-beforeItems[i].$2).toDouble(),
            1,
            -1,
          ],
          'x2skp${i + 9}',
        ),
        steps: [
          'Counting by ${beforeItems[i].$2}s, each step adds ${beforeItems[i].$2}, so step back by taking ${beforeItems[i].$2} away.',
          '${beforeItems[i].$1} $minus ${beforeItems[i].$2} = ${beforeItems[i].$1 - beforeItems[i].$2}.',
          'The number just before ${beforeItems[i].$1} is ${beforeItems[i].$1 - beforeItems[i].$2}.',
        ],
        hint: 'Step backwards by the counting step.',
      ),
  ];
}

List<MathExercise> _xEqualGroups() {
  const shareItems = [
    (12, 3),
    (20, 4),
    (18, 6),
    (24, 8),
  ];
  const storyItems = [
    (4, 7, 'rows', 'chairs', 'classroom'),
    (5, 6, 'shelves', 'books', 'library'),
    (3, 9, 'baskets', 'eggs', 'farm'),
    (6, 4, 'vans', 'kids', 'trip'),
  ];
  const arrayItems = [
    (5, 4),
    (3, 7),
    (6, 5),
    (4, 8),
  ];
  return [
    for (var i = 0; i < shareItems.length; i++)
      drill(
        id: 'x2grp${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            '${shareItems[i].$1} cookies are shared equally onto ${shareItems[i].$2} plates. How many cookies are on each plate?',
        answerValue: (shareItems[i].$1 ~/ shareItems[i].$2).toDouble(),
        options: numOptions(
          (shareItems[i].$1 ~/ shareItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x2grp${i + 1}',
        ),
        steps: [
          'Sharing equally means splitting ${shareItems[i].$1} into ${shareItems[i].$2} equal parts.',
          '${shareItems[i].$2} groups of ${shareItems[i].$1 ~/ shareItems[i].$2} make ${shareItems[i].$2 * (shareItems[i].$1 ~/ shareItems[i].$2)}.',
          'Each plate gets ${shareItems[i].$1 ~/ shareItems[i].$2} cookies.',
        ],
        hint: 'Split the total into equal parts.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x2grp${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'A ${storyItems[i].$5} has ${storyItems[i].$1} ${storyItems[i].$3} with ${storyItems[i].$2} ${storyItems[i].$4} in each one. How many ${storyItems[i].$4} are there in all?',
        answerValue: (storyItems[i].$1 * storyItems[i].$2).toDouble(),
        options: numOptions(
          (storyItems[i].$1 * storyItems[i].$2).toDouble(),
          [2, -2, 5, -5],
          'x2grp${i + 5}',
        ),
        steps: [
          '${storyItems[i].$1} groups of ${storyItems[i].$2} means adding ${storyItems[i].$2} again and again.',
          'Add: ${List.generate(storyItems[i].$1, (k) => storyItems[i].$2).join(' + ')} = ${storyItems[i].$1 * storyItems[i].$2}.',
          'There are ${storyItems[i].$1 * storyItems[i].$2} ${storyItems[i].$4} in all.',
        ],
        hint: 'Equal groups can be added or multiplied.',
      ),
    for (var i = 0; i < arrayItems.length; i++)
      drill(
        id: 'x2grp${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'Stickers are put in ${arrayItems[i].$1} rows with ${arrayItems[i].$2} stickers in each row. How many stickers are there in all?',
        answerValue: (arrayItems[i].$1 * arrayItems[i].$2).toDouble(),
        options: numOptions(
          (arrayItems[i].$1 * arrayItems[i].$2).toDouble(),
          [2, -2, 5, -5],
          'x2grp${i + 9}',
        ),
        steps: [
          'Each row is one group of ${arrayItems[i].$2}.',
          'Add: ${List.generate(arrayItems[i].$1, (k) => arrayItems[i].$2).join(' + ')} = ${arrayItems[i].$1 * arrayItems[i].$2}.',
          'There are ${arrayItems[i].$1 * arrayItems[i].$2} stickers in all.',
        ],
        hint: 'Rows are equal groups too.',
      ),
  ];
}

/// Steps for naming a fraction of a whole. The last step states
/// the answer in lowest terms.
List<String> _xFracSteps(int n, int d, String whole) {
  final steps = <String>[
    'The bottom number counts the equal parts: $d.',
    'The top number counts the parts taken: $n.',
  ];
  if (fracStr(n, d) != '$n/$d') {
    steps.add('$n/$d simplifies to ${fracStr(n, d)}.');
  }
  steps.add('The fraction taken is ${fracStr(n, d)} of the $whole.');
  return steps;
}

List<MathExercise> _xFractionsWhole() {
  const leftItems = [
    (3, 1, 'pie', ['1/3', '1/2', '3/4']),
    (4, 1, 'cake', ['1/2', '1/4', '2/4']),
    (2, 1, 'pizza', ['1/4', '3/4', '1']),
    (4, 3, 'melon', ['1/2', '3/4', '1']),
  ];
  const shadedItems = [
    (2, 4, 'circle', ['1/4', '3/4', '2/3']),
    (3, 6, 'square', ['1/6', '5/6', '2/6']),
    (1, 4, 'rectangle', ['1/2', '3/4', '2/4']),
    (5, 8, 'circle', ['3/8', '1/8', '7/8']),
  ];
  const ribbonItems = [
    (3, 4, ['1/4', '1/2', '1']),
    (2, 3, ['1/3', '1/2', '3/4']),
    (1, 2, ['1/4', '1/3', '1']),
  ];
  const biggerItems = [
    (1, 2, 1, 4, ['1/3', '1/4', '3/4']),
    (3, 4, 1, 4, ['1/4', '1/2', '2/4']),
    (1, 3, 1, 2, ['1/3', '1/4', '3/4']),
  ];
  return [
    for (var i = 0; i < leftItems.length; i++)
      drill(
        id: 'x2frw${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A ${leftItems[i].$3} is cut into ${leftItems[i].$1} equal parts. Sam eats ${leftItems[i].$2} ${leftItems[i].$2 == 1 ? 'part' : 'parts'}. What fraction of the ${leftItems[i].$3} is left?',
        answerValue: (leftItems[i].$1 - leftItems[i].$2) / leftItems[i].$1,
        answerText: fracStr(leftItems[i].$1 - leftItems[i].$2, leftItems[i].$1),
        options: strOptions(
          fracStr(leftItems[i].$1 - leftItems[i].$2, leftItems[i].$1),
          leftItems[i].$4,
          'x2frw${i + 1}',
        ),
        steps: [
          'The ${leftItems[i].$3} has ${leftItems[i].$1} equal parts and ${leftItems[i].$2} ${leftItems[i].$2 == 1 ? 'part is' : 'parts are'} eaten.',
          '${leftItems[i].$1} $minus ${leftItems[i].$2} = ${leftItems[i].$1 - leftItems[i].$2} parts are left.',
          'The fraction left is ${fracStr(leftItems[i].$1 - leftItems[i].$2, leftItems[i].$1)} of the ${leftItems[i].$3}.',
        ],
        hint: 'Count the parts that were not eaten.',
      ),
    for (var i = 0; i < shadedItems.length; i++)
      drill(
        id: 'x2frw${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A ${shadedItems[i].$3} is split into ${shadedItems[i].$2} equal parts and ${shadedItems[i].$1} parts are shaded. Which fraction shows the shaded part?',
        answerValue: shadedItems[i].$1 / shadedItems[i].$2,
        answerText: fracStr(shadedItems[i].$1, shadedItems[i].$2),
        options: strOptions(
          fracStr(shadedItems[i].$1, shadedItems[i].$2),
          shadedItems[i].$4,
          'x2frw${i + 5}',
        ),
        steps: _xFracSteps(shadedItems[i].$1, shadedItems[i].$2, shadedItems[i].$3),
        hint: 'The bottom number is all the equal parts.',
      ),
    for (var i = 0; i < ribbonItems.length; i++)
      drill(
        id: 'x2frw${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A ribbon is cut into ${ribbonItems[i].$2} equal pieces. Mia takes ${ribbonItems[i].$1} ${ribbonItems[i].$1 == 1 ? 'piece' : 'pieces'}. What fraction of the ribbon does Mia take?',
        answerValue: ribbonItems[i].$1 / ribbonItems[i].$2,
        answerText: fracStr(ribbonItems[i].$1, ribbonItems[i].$2),
        options: strOptions(
          fracStr(ribbonItems[i].$1, ribbonItems[i].$2),
          ribbonItems[i].$3,
          'x2frw${i + 9}',
        ),
        steps: _xFracSteps(ribbonItems[i].$1, ribbonItems[i].$2, 'ribbon'),
        hint: 'The bottom number is all the equal pieces.',
      ),
    for (var i = 0; i < biggerItems.length; i++)
      drill(
        id: 'x2frw${i + 12}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'Which fraction is bigger, ${fracStr(biggerItems[i].$1, biggerItems[i].$2)} or ${fracStr(biggerItems[i].$3, biggerItems[i].$4)}?',
        answerValue: biggerItems[i].$1 / biggerItems[i].$2 >
                biggerItems[i].$3 / biggerItems[i].$4
            ? biggerItems[i].$1 / biggerItems[i].$2
            : biggerItems[i].$3 / biggerItems[i].$4,
        answerText: biggerItems[i].$1 / biggerItems[i].$2 >
                biggerItems[i].$3 / biggerItems[i].$4
            ? fracStr(biggerItems[i].$1, biggerItems[i].$2)
            : fracStr(biggerItems[i].$3, biggerItems[i].$4),
        options: strOptions(
          biggerItems[i].$1 / biggerItems[i].$2 >
                  biggerItems[i].$3 / biggerItems[i].$4
              ? fracStr(biggerItems[i].$1, biggerItems[i].$2)
              : fracStr(biggerItems[i].$3, biggerItems[i].$4),
          biggerItems[i].$5,
          'x2frw${i + 12}',
        ),
        steps: [
          'Think of each fraction as parts of the same size whole.',
          '${fracStr(biggerItems[i].$1, biggerItems[i].$2)} covers more of the whole than ${fracStr(biggerItems[i].$3, biggerItems[i].$4)}.',
          'The bigger fraction is ${biggerItems[i].$1 / biggerItems[i].$2 > biggerItems[i].$3 / biggerItems[i].$4 ? fracStr(biggerItems[i].$1, biggerItems[i].$2) : fracStr(biggerItems[i].$3, biggerItems[i].$4)}.',
        ],
        hint: 'Picture both fractions on the same size whole.',
      ),
  ];
}

List<MathExercise> _xCompareNums() {
  const smallerPairs = [
    (74, 47),
    (118, 151),
    (92, 89),
    (165, 176),
  ];
  const orderItems = [
    (63, 96, 78),
    (124, 98, 141),
    (57, 75, 59),
    (183, 168, 175),
  ];
  const betweenItems = [
    (40, 60),
    (110, 130),
    (85, 95),
    (150, 170),
  ];
  int big(int a, int b) => a > b ? a : b;
  int small(int a, int b) => a > b ? b : a;
  return [
    for (var i = 0; i < smallerPairs.length; i++)
      drill(
        id: 'x2cmp${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'Which number is smaller, ${smallerPairs[i].$1} or ${smallerPairs[i].$2}?',
        answerValue: small(smallerPairs[i].$1, smallerPairs[i].$2).toDouble(),
        answerText: fmtNum(small(smallerPairs[i].$1, smallerPairs[i].$2).toDouble()),
        options: strOptions(
          fmtNum(small(smallerPairs[i].$1, smallerPairs[i].$2).toDouble()),
          [
            fmtNum(big(smallerPairs[i].$1, smallerPairs[i].$2).toDouble()),
            fmtNum((small(smallerPairs[i].$1, smallerPairs[i].$2) + 10).toDouble()),
            fmtNum((small(smallerPairs[i].$1, smallerPairs[i].$2) - 10).toDouble()),
          ],
          'x2cmp${i + 1}',
        ),
        steps: [
          'Compare place by place, starting with the biggest place.',
          '${small(smallerPairs[i].$1, smallerPairs[i].$2)} is less than ${big(smallerPairs[i].$1, smallerPairs[i].$2)}.',
          'The smaller number is ${small(smallerPairs[i].$1, smallerPairs[i].$2)}.',
        ],
        hint: 'Look at the hundreds first, then the tens.',
      ),
    for (var i = 0; i < orderItems.length; i++)
      drill(
        id: 'x2cmp${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question: i.isEven
            ? 'Which number is the biggest, ${orderItems[i].$1}, ${orderItems[i].$2}, or ${orderItems[i].$3}?'
            : 'Which number is the smallest, ${orderItems[i].$1}, ${orderItems[i].$2}, or ${orderItems[i].$3}?',
        answerValue: (i.isEven
                ? [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                    .reduce((a, b) => a > b ? a : b)
                : [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                    .reduce((a, b) => a < b ? a : b))
            .toDouble(),
        answerText: fmtNum((i.isEven
                ? [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                    .reduce((a, b) => a > b ? a : b)
                : [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                    .reduce((a, b) => a < b ? a : b))
            .toDouble()),
        options: strOptions(
          fmtNum((i.isEven
                  ? [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                      .reduce((a, b) => a > b ? a : b)
                  : [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                      .reduce((a, b) => a < b ? a : b))
              .toDouble()),
          [
            fmtNum([orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                .reduce((a, b) => a > b ? a : b)
                .toDouble()),
            fmtNum([orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                .reduce((a, b) => a < b ? a : b)
                .toDouble()),
            fmtNum(((orderItems[i].$1 + orderItems[i].$2 + orderItems[i].$3) -
                        [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                            .reduce((a, b) => a > b ? a : b) -
                        [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                            .reduce((a, b) => a < b ? a : b))
                    .toDouble()),
          ]
              .where((o) =>
                  o !=
                  fmtNum((i.isEven
                          ? [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                              .reduce((a, b) => a > b ? a : b)
                          : [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                              .reduce((a, b) => a < b ? a : b))
                      .toDouble()))
              .toList()
                ..add(fmtNum(((i.isEven
                            ? [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                                .reduce((a, b) => a > b ? a : b)
                            : [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]
                                .reduce((a, b) => a < b ? a : b)) +
                        10)
                    .toDouble())),
          'x2cmp${i + 5}',
        ),
        steps: [
          'Compare all three numbers place by place, starting with the biggest place.',
          'In order from smallest to biggest the numbers are ${([orderItems[i].$1, orderItems[i].$2, orderItems[i].$3]..sort()).join(', ')}.',
          'The ${i.isEven ? 'biggest' : 'smallest'} number is ${(i.isEven ? [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3].reduce((a, b) => a > b ? a : b) : [orderItems[i].$1, orderItems[i].$2, orderItems[i].$3].reduce((a, b) => a < b ? a : b))}.',
        ],
        hint: 'Compare the hundreds first, then the tens, then the ones.',
      ),
    for (var i = 0; i < betweenItems.length; i++)
      drill(
        id: 'x2cmp${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'Which number comes between ${betweenItems[i].$1} and ${betweenItems[i].$2}?',
        answerValue: ((betweenItems[i].$1 + betweenItems[i].$2) ~/ 2).toDouble(),
        answerText:
            fmtNum(((betweenItems[i].$1 + betweenItems[i].$2) ~/ 2).toDouble()),
        options: strOptions(
          fmtNum(((betweenItems[i].$1 + betweenItems[i].$2) ~/ 2).toDouble()),
          [
            fmtNum((betweenItems[i].$1 - 10).toDouble()),
            fmtNum((betweenItems[i].$2 + 10).toDouble()),
            fmtNum((betweenItems[i].$2 + 20).toDouble()),
          ],
          'x2cmp${i + 9}',
        ),
        steps: [
          'A number between ${betweenItems[i].$1} and ${betweenItems[i].$2} is more than ${betweenItems[i].$1} and less than ${betweenItems[i].$2}.',
          '${(betweenItems[i].$1 + betweenItems[i].$2) ~/ 2} sits halfway between them.',
          'The number between them is ${(betweenItems[i].$1 + betweenItems[i].$2) ~/ 2}.',
        ],
        hint: 'The answer must be more than the first number and less than the second.',
      ),
  ];
}

List<MathExercise> _xGrowPattern() {
  const missingItems = [
    (8, 5),
    (13, 4),
    (22, 6),
    (31, 7),
  ];
  const shrinkItems = [
    (50, 5),
    (44, 4),
    (70, 10),
    (38, 6),
  ];
  const ruleItems = [
    (6, 7),
    (15, 5),
    (24, 8),
  ];
  const plantItems = [
    (12, 3, 4),
    (20, 5, 3),
    (9, 4, 5),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x2pat${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'What number is missing in this pattern? ${missingItems[i].$1}, ${missingItems[i].$1 + missingItems[i].$2}, ?, ${missingItems[i].$1 + 3 * missingItems[i].$2}, ${missingItems[i].$1 + 4 * missingItems[i].$2}',
        answerValue: (missingItems[i].$1 + 2 * missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 + 2 * missingItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x2pat${i + 1}',
        ),
        steps: [
          'Each number grows by ${missingItems[i].$2}.',
          '${missingItems[i].$1 + missingItems[i].$2} + ${missingItems[i].$2} = ${missingItems[i].$1 + 2 * missingItems[i].$2}.',
          'The missing number is ${missingItems[i].$1 + 2 * missingItems[i].$2}.',
        ],
        hint: 'Find how much the pattern grows by.',
      ),
    for (var i = 0; i < shrinkItems.length; i++)
      drill(
        id: 'x2pat${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'What comes next in this pattern? ${List.generate(4, (k) => shrinkItems[i].$1 - shrinkItems[i].$2 * k).join(', ')}, ...',
        answerValue: (shrinkItems[i].$1 - 4 * shrinkItems[i].$2).toDouble(),
        options: numOptions(
          (shrinkItems[i].$1 - 4 * shrinkItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x2pat${i + 5}',
        ),
        steps: [
          'Each number shrinks by ${shrinkItems[i].$2}.',
          '${shrinkItems[i].$1 - 3 * shrinkItems[i].$2} $minus ${shrinkItems[i].$2} = ${shrinkItems[i].$1 - 4 * shrinkItems[i].$2}.',
          'The next number is ${shrinkItems[i].$1 - 4 * shrinkItems[i].$2}.',
        ],
        hint: 'Find how much the pattern shrinks by.',
      ),
    for (var i = 0; i < ruleItems.length; i++)
      drill(
        id: 'x2pat${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'Look at this pattern: ${List.generate(4, (k) => ruleItems[i].$1 + ruleItems[i].$2 * k).join(', ')}. By how much does each number grow?',
        answerValue: ruleItems[i].$2.toDouble(),
        options: numOptions(
          ruleItems[i].$2.toDouble(),
          [1, -1, 2, -2],
          'x2pat${i + 9}',
        ),
        steps: [
          'Take the first number away from the second number.',
          '${ruleItems[i].$1 + ruleItems[i].$2} $minus ${ruleItems[i].$1} = ${ruleItems[i].$2}.',
          'Each number grows by ${ruleItems[i].$2}.',
        ],
        hint: 'Subtract one number from the number after it.',
      ),
    for (var i = 0; i < plantItems.length; i++)
      drill(
        id: 'x2pat${i + 12}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'A sunflower is ${plantItems[i].$1} cm tall. It grows ${plantItems[i].$2} cm each week. How tall will it be after ${plantItems[i].$3} weeks?',
        answerValue: (plantItems[i].$1 + plantItems[i].$2 * plantItems[i].$3)
            .toDouble(),
        options: numOptions(
          (plantItems[i].$1 + plantItems[i].$2 * plantItems[i].$3).toDouble(),
          [1, -1, 2, -2],
          'x2pat${i + 12}',
        ),
        steps: [
          'In ${plantItems[i].$3} weeks the sunflower grows ${plantItems[i].$2} + ${List.generate(plantItems[i].$3 - 1, (k) => plantItems[i].$2).join(' + ')} = ${plantItems[i].$2 * plantItems[i].$3} cm.',
          '${plantItems[i].$1} + ${plantItems[i].$2 * plantItems[i].$3} = ${plantItems[i].$1 + plantItems[i].$2 * plantItems[i].$3}.',
          'After ${plantItems[i].$3} weeks it will be ${plantItems[i].$1 + plantItems[i].$2 * plantItems[i].$3} cm tall.',
        ],
        hint: 'Add the same growth for each week.',
      ),
  ];
}

List<MathExercise> _xMissingNumber() {
  const firstAddItems = [
    (38, 85),
    (27, 64),
    (49, 93),
  ];
  const subAwayItems = [
    (76, 34),
    (88, 51),
    (65, 28),
  ];
  const resultItems = [
    (47, 35),
    (58, 29),
    (36, 48),
  ];
  const storyItems = [
    ('Priya', 'stickers', 29, 74),
    ('Devon', 'marbles', 43, 91),
    ('Alma', 'books', 35, 68),
  ];
  return [
    for (var i = 0; i < firstAddItems.length; i++)
      drill(
        id: 'x2eq${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'What number makes this true? ? + ${firstAddItems[i].$1} = ${firstAddItems[i].$2}',
        answerValue: (firstAddItems[i].$2 - firstAddItems[i].$1).toDouble(),
        options: numOptions(
          (firstAddItems[i].$2 - firstAddItems[i].$1).toDouble(),
          [1, -1, 10, -10],
          'x2eq${i + 1}',
        ),
        steps: [
          'Take the known part away from the whole: ${firstAddItems[i].$2} $minus ${firstAddItems[i].$1} = ${firstAddItems[i].$2 - firstAddItems[i].$1}.',
          'Check: ${firstAddItems[i].$2 - firstAddItems[i].$1} + ${firstAddItems[i].$1} = ${firstAddItems[i].$2}.',
          'The missing number is ${firstAddItems[i].$2 - firstAddItems[i].$1}.',
        ],
        hint: 'Subtract to find a missing part.',
      ),
    for (var i = 0; i < subAwayItems.length; i++)
      drill(
        id: 'x2eq${i + 4}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'What number makes this true? ${subAwayItems[i].$1} $minus ? = ${subAwayItems[i].$2}',
        answerValue: (subAwayItems[i].$1 - subAwayItems[i].$2).toDouble(),
        options: numOptions(
          (subAwayItems[i].$1 - subAwayItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2eq${i + 4}',
        ),
        steps: [
          'Take the result away from the starting number: ${subAwayItems[i].$1} $minus ${subAwayItems[i].$2} = ${subAwayItems[i].$1 - subAwayItems[i].$2}.',
          'Check: ${subAwayItems[i].$1} $minus ${subAwayItems[i].$1 - subAwayItems[i].$2} = ${subAwayItems[i].$2}.',
          'The missing number is ${subAwayItems[i].$1 - subAwayItems[i].$2}.',
        ],
        hint: 'Subtract the result from the start.',
      ),
    for (var i = 0; i < resultItems.length; i++)
      drill(
        id: 'x2eq${i + 7}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'What number makes this true? ${resultItems[i].$1} + ${resultItems[i].$2} = ?',
        answerValue: (resultItems[i].$1 + resultItems[i].$2).toDouble(),
        options: numOptions(
          (resultItems[i].$1 + resultItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2eq${i + 7}',
        ),
        steps: [
          ..._xAddSteps(resultItems[i].$1, resultItems[i].$2),
          'The missing number is ${resultItems[i].$1 + resultItems[i].$2}.',
        ],
        hint: 'Add the two parts to find the whole.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x2eq${i + 10}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            '${storyItems[i].$1} had some ${storyItems[i].$2}. ${storyItems[i].$1} buys ${storyItems[i].$3} more and now has ${storyItems[i].$4}. How many ${storyItems[i].$2} did ${storyItems[i].$1} start with?',
        answerValue: (storyItems[i].$4 - storyItems[i].$3).toDouble(),
        options: numOptions(
          (storyItems[i].$4 - storyItems[i].$3).toDouble(),
          [1, -1, 10, -10],
          'x2eq${i + 10}',
        ),
        steps: [
          'Take the new ${storyItems[i].$2} away from the total.',
          ..._xSubSteps(storyItems[i].$4, storyItems[i].$3),
          '${storyItems[i].$1} started with ${storyItems[i].$4 - storyItems[i].$3} ${storyItems[i].$2}.',
        ],
        hint: 'Work backwards from the total.',
      ),
  ];
}

List<MathExercise> _xCoding() {
  const danceItems = [
    (
      'clap, spin, clap, spin, clap',
      'spin',
      ['clap', 'jump', 'bow'],
      'The dance takes turns: clap, then spin.',
    ),
    (
      'stomp, stomp, clap, stomp, stomp',
      'clap',
      ['stomp', 'spin', 'jump'],
      'Two stomps come before each clap.',
    ),
    (
      'wave, bow, wave, bow, wave',
      'bow',
      ['wave', 'spin', 'clap'],
      'The dance takes turns: wave, then bow.',
    ),
    (
      'tap, tap, tap, spin, tap, tap',
      'tap',
      ['spin', 'clap', 'jump'],
      'Three taps come before each spin, and the pattern starts again.',
    ),
  ];
  const missingItems = [
    (
      'jump, turn, jump, ?, jump, turn',
      'turn',
      ['jump', 'spin', 'sit'],
      'The code goes jump, turn, jump, turn in order.',
    ),
    (
      'A, A, B, A, ?, B',
      'A',
      ['B', 'C', 'D'],
      'The code goes A, A, B in order, again and again.',
    ),
    (
      'up, down, down, up, ?, down',
      'down',
      ['up', 'left', 'right'],
      'The code goes up, down, down in order, again and again.',
    ),
    (
      'beep, beep, boop, beep, ?, boop',
      'beep',
      ['boop', 'buzz', 'click'],
      'The code goes beep, beep, boop in order, again and again.',
    ),
  ];
  const afterItems = [
    (
      'circle, square, triangle, circle, square, triangle',
      'triangle',
      'circle',
      ['square', 'star', 'moon'],
      'The shapes go in order: circle, then square, then triangle, then back to circle.',
    ),
    (
      'sun, moon, star, sun, moon, star',
      'star',
      'sun',
      ['moon', 'cloud', 'rain'],
      'The pictures go in order: sun, then moon, then star, then back to sun.',
    ),
    (
      'dog, cat, bird, dog, cat, bird',
      'bird',
      'dog',
      ['cat', 'fish', 'frog'],
      'The animals go in order: dog, then cat, then bird, then back to dog.',
    ),
  ];
  const lightItems = [
    (
      'flash, flash, glow, flash, flash',
      'glow',
      ['flash', 'dark', 'blink'],
      'Two flashes come before each glow.',
    ),
    (
      'blink, glow, blink, glow, blink',
      'glow',
      ['blink', 'flash', 'dark'],
      'The lights take turns: blink, then glow.',
    ),
    (
      'on, on, off, on, on',
      'off',
      ['on', 'dim', 'bright'],
      'Two ons come before each off.',
    ),
  ];
  return [
    for (var i = 0; i < danceItems.length; i++)
      drill(
        id: 'x2cod${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'A dance code is: ${danceItems[i].$1}, ... What move comes next in the dance?',
        answerValue: 0,
        answerText: danceItems[i].$2,
        options: strOptions(danceItems[i].$2, danceItems[i].$3, 'x2cod${i + 1}'),
        steps: [
          danceItems[i].$4,
          'Keep the code going in the same order.',
          'The next move is ${danceItems[i].$2}.',
        ],
        hint: 'A code is a list of steps in order.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x2cod${i + 5}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'A robot follows this code: ${missingItems[i].$1}. What step is missing?',
        answerValue: 0,
        answerText: missingItems[i].$2,
        options:
            strOptions(missingItems[i].$2, missingItems[i].$3, 'x2cod${i + 5}'),
        steps: [
          missingItems[i].$4,
          'Fill the gap so the code keeps its order.',
          'The missing step is ${missingItems[i].$2}.',
        ],
        hint: 'Look at the steps on both sides of the gap.',
      ),
    for (var i = 0; i < afterItems.length; i++)
      drill(
        id: 'x2cod${i + 9}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'A code repeats in this order: ${afterItems[i].$1}. What comes after ${afterItems[i].$2} each time?',
        answerValue: 0,
        answerText: afterItems[i].$3,
        options:
            strOptions(afterItems[i].$3, afterItems[i].$4, 'x2cod${i + 9}'),
        steps: [
          afterItems[i].$5,
          'When the order starts again, ${afterItems[i].$3} follows ${afterItems[i].$2}.',
          'The step after ${afterItems[i].$2} is ${afterItems[i].$3}.',
        ],
        hint: 'A repeating code starts over in the same order.',
      ),
    for (var i = 0; i < lightItems.length; i++)
      drill(
        id: 'x2cod${i + 12}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'A light show follows this code: ${lightItems[i].$1}, ... What does the light show do next?',
        answerValue: 0,
        answerText: lightItems[i].$2,
        options:
            strOptions(lightItems[i].$2, lightItems[i].$3, 'x2cod${i + 12}'),
        steps: [
          lightItems[i].$4,
          'Keep the code going in the same order.',
          'The next part of the code is ${lightItems[i].$2}.',
        ],
        hint: 'A code is a list of steps in order.',
      ),
  ];
}

/// Seven questions about one chart, all with wordings the
/// original grade 2 charts do not use: a single value, a pair
/// total, a fewer comparison, the grand total, a triple total,
/// a catch up difference, and the biggest to smallest gap.
List<MathExercise> _xChart(
  String prefix,
  String topic,
  String intro,
  String item,
  List<String> names,
  List<int> values,
) {
  final total = values.fold<int>(0, (sum, v) => sum + v);
  final biggest = values.reduce((a, b) => a > b ? a : b);
  final smallest = values.reduce((a, b) => a < b ? a : b);
  final questions = <(String, int, List<String>)>[
    (
      'How many $item are shown for ${names[1]} in the chart?',
      values[1],
      [
        'Find ${names[1]} in the chart.',
        'The count for ${names[1]} is ${values[1]}.',
        '${names[1]} has a count of ${values[1]} $item.',
      ],
    ),
    (
      'What is the total number of $item for ${names[0]} and ${names[3]} together?',
      values[0] + values[3],
      [
        '${names[0]} has ${values[0]} and ${names[3]} has ${values[3]}.',
        '${values[0]} + ${values[3]} = ${values[0] + values[3]}.',
        'Together, the total is ${values[0] + values[3]} $item.',
      ],
    ),
    (
      'How many fewer $item does ${names[3]} have than ${names[1]}?',
      values[1] - values[3],
      [
        '${names[1]} has ${values[1]} and ${names[3]} has ${values[3]}.',
        '${values[1]} $minus ${values[3]} = ${values[1] - values[3]}.',
        '${names[3]} has ${values[1] - values[3]} fewer $item.',
      ],
    ),
    (
      'If you add the $item for all four friends together, what do you get?',
      total,
      [
        'Add all four counts: ${values.join(' + ')}.',
        '${values.join(' + ')} = $total.',
        'In all, the total is $total $item.',
      ],
    ),
    (
      'How many $item do ${names[0]}, ${names[1]}, and ${names[2]} have in all?',
      values[0] + values[1] + values[2],
      [
        'Add the three counts: ${values[0]} + ${values[1]} + ${values[2]}.',
        '${values[0]} + ${values[1]} = ${values[0] + values[1]}, and ${values[0] + values[1]} + ${values[2]} = ${values[0] + values[1] + values[2]}.',
        'In all, the count is ${values[0] + values[1] + values[2]} $item.',
      ],
    ),
    (
      'How many more $item must ${names[3]} get to catch up to ${names[2]}?',
      values[2] - values[3],
      [
        '${names[2]} has ${values[2]} and ${names[3]} has ${values[3]}.',
        '${values[2]} $minus ${values[3]} = ${values[2] - values[3]}.',
        '${names[3]} must get ${values[2] - values[3]} more $item to catch up.',
      ],
    ),
    (
      'What is the difference between the biggest count and the smallest count in the chart?',
      biggest - smallest,
      [
        'The biggest count is $biggest and the smallest count is $smallest.',
        '$biggest $minus $smallest = ${biggest - smallest}.',
        'The difference is ${biggest - smallest} $item.',
      ],
    ),
  ];
  return [
    for (var i = 0; i < questions.length; i++)
      drill(
        id: '$prefix${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: topic,
        question: '$intro ${questions[i].$1}',
        answerValue: questions[i].$2.toDouble(),
        options: numOptions(
          questions[i].$2.toDouble(),
          [1, -1, 2, -2],
          '$prefix${i + 1}',
        ),
        steps: questions[i].$3,
        hint: 'Read the numbers in the chart first.',
      ),
  ];
}

List<MathExercise> _xBarGraph() => [
      ..._xChart(
        'x2bar',
        'Reading a bar graph',
        'A bar graph shows books read in a month. Ana read 11, Ben read 7, Cara read 14, and Dan read 5.',
        'books',
        const ['Ana', 'Ben', 'Cara', 'Dan'],
        const [11, 7, 14, 5],
      ),
      ..._xChart(
        'x2barb',
        'Reading a bar graph',
        'A bar graph shows goals scored in a season. Eve scored 8, Finn scored 13, Gia scored 10, and Hal scored 4.',
        'goals',
        const ['Eve', 'Finn', 'Gia', 'Hal'],
        const [8, 13, 10, 4],
      ),
    ];

List<MathExercise> _xPictograph() => [
      ..._xChart(
        'x2pic',
        'Reading a pictograph',
        'A pictograph shows apples picked at an orchard. Ivy picked 9, Jay picked 13, Kim picked 6, and Lou picked 4. Each picture stands for 1 apple.',
        'apples',
        const ['Ivy', 'Jay', 'Kim', 'Lou'],
        const [9, 13, 6, 4],
      ),
      ..._xChart(
        'x2picb',
        'Reading a pictograph',
        'A pictograph shows stars earned in class. Ana earned 12, Ben earned 8, Cara earned 15, and Dan earned 7. Each picture stands for 1 star.',
        'stars',
        const ['Ana', 'Ben', 'Cara', 'Dan'],
        const [12, 8, 15, 7],
      ),
    ];

const List<String> _xProbWords = [
  'certain',
  'likely',
  'unlikely',
  'impossible',
];

List<MathExercise> _xProbability() {
  const items = [
    (
      'A jar has 8 red pens and 2 blue pens. You pick one pen without looking. How likely is it to be red?',
      'likely',
      'Most of the pens are red.',
    ),
    (
      'A jar has 8 red pens and 2 blue pens. You pick one pen without looking. How likely is it to be blue?',
      'unlikely',
      'Only 2 pens are blue.',
    ),
    (
      'You roll a normal die with sides 1 to 6. How likely is it to land on 7?',
      'impossible',
      'A normal die has no side with 7 on it.',
    ),
    (
      'You roll a normal die with sides 1 to 6. How likely is it to land on a number less than 7?',
      'certain',
      'Every side of the die shows a number less than 7.',
    ),
    (
      'A box holds only blue blocks. You take one block out without looking. How likely is it to be blue?',
      'certain',
      'Every block in the box is blue, so it must happen.',
    ),
    (
      'A box holds only blue blocks. You take one block out without looking. How likely is it to be green?',
      'impossible',
      'There are no green blocks, so it cannot happen.',
    ),
    (
      'The weather report says snow is almost sure to fall all day tomorrow. How likely is it to snow tomorrow?',
      'likely',
      'Snow is expected for most of the day.',
    ),
    (
      'Most of a spinner is purple and a tiny sliver is orange. How likely is it to land on purple?',
      'likely',
      'Most of the spinner is purple, so purple happens most of the time.',
    ),
    (
      'Most of a spinner is purple and a tiny sliver is orange. How likely is it to land on orange?',
      'unlikely',
      'Only a tiny sliver is orange, so orange does not happen often.',
    ),
    (
      'A bag has 1 black sock and 9 white socks. You pick one sock without looking. How likely is it to be black?',
      'unlikely',
      'Only 1 sock is black.',
    ),
    (
      'A bag has 1 black sock and 9 white socks. You pick one sock without looking. How likely is it to be white?',
      'likely',
      'Most of the socks are white.',
    ),
    (
      'Every day ends with night. How likely is it to be night after today?',
      'certain',
      'Night comes every day, so it must happen.',
    ),
    (
      'How likely is it that a month has 40 days?',
      'impossible',
      'No month has more than 31 days, so it cannot happen.',
    ),
    (
      'A fish grows wings and flies to the moon. How likely is that to happen?',
      'impossible',
      'Fish cannot grow wings or fly, so it cannot happen.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'x2prb${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(
          items[i].$2,
          _xProbWords.where((w) => w != items[i].$2).toList(),
          'x2prb${i + 1}',
        ),
        steps: [
          'Think about whether it must happen, might happen, or cannot happen.',
          items[i].$3,
          'The best word is ${items[i].$2}.',
        ],
        hint: 'Certain means it must happen. Impossible means it cannot happen.',
      ),
  ];
}

List<MathExercise> _xMeasureCm() {
  const missingItems = [
    (78, 45),
    (63, 28),
    (91, 57),
  ];
  const threeItems = [
    (24, 35, 18),
    (31, 27, 22),
    (19, 44, 26),
  ];
  const shortItems = [64, 47, 82];
  const errorItems = [
    (58, 31, 17),
    (73, 45, 38),
    (64, 29, 25),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x2cm${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'Two ribbons together are ${missingItems[i].$1} cm long. One ribbon is ${missingItems[i].$2} cm long. How many centimetres long is the other ribbon?',
        answerValue: (missingItems[i].$1 - missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 - missingItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2cm${i + 1}',
        ),
        steps: _xSubSteps(missingItems[i].$1, missingItems[i].$2),
        hint: 'Take the ribbon you know away from the total length.',
      ),
    for (var i = 0; i < threeItems.length; i++)
      drill(
        id: 'x2cm${i + 4}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'A red string is ${threeItems[i].$1} cm long, a blue string is ${threeItems[i].$2} cm long, and a green string is ${threeItems[i].$3} cm long. How many centimetres long are the three strings together?',
        answerValue:
            (threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3).toDouble(),
        options: numOptions(
          (threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3).toDouble(),
          [1, -1, 10, -10],
          'x2cm${i + 4}',
        ),
        steps: [
          'Add the first two lengths: ${threeItems[i].$1} + ${threeItems[i].$2} = ${threeItems[i].$1 + threeItems[i].$2}.',
          'Add the last length: ${threeItems[i].$1 + threeItems[i].$2} + ${threeItems[i].$3} = ${threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3}.',
          'Together the strings are ${threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3} cm long.',
        ],
        hint: 'Add the lengths two at a time.',
      ),
    for (var i = 0; i < shortItems.length; i++)
      drill(
        id: 'x2cm${i + 7}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'A rope is ${shortItems[i]} cm long. How many centimetres short of 100 cm is the rope?',
        answerValue: (100 - shortItems[i]).toDouble(),
        options: numOptions(
          (100 - shortItems[i]).toDouble(),
          [1, -1, 10, -10],
          'x2cm${i + 7}',
        ),
        steps: _xSubSteps(100, shortItems[i]),
        hint: 'Take the rope length away from 100.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x2cm${i + 10}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'Mia says a ${errorItems[i].$1} cm board is ${errorItems[i].$3} cm longer than a ${errorItems[i].$2} cm board. What is the right difference, in centimetres?',
        answerValue: (errorItems[i].$1 - errorItems[i].$2).toDouble(),
        options: numOptions(
          (errorItems[i].$1 - errorItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'x2cm${i + 10}',
        ),
        steps: _xSubSteps(errorItems[i].$1, errorItems[i].$2),
        hint: 'Subtract the two lengths yourself and compare.',
      ),
  ];
}

List<MathExercise> _xCmAndM() {
  const ropeItems = [6, 8, 9];
  const hallItems = [400, 700, 800];
  const ribbonPairs = [
    (2, 4),
    (3, 1),
    (5, 2),
  ];
  const growItems = [35, 72, 58];
  return [
    for (var i = 0; i < ropeItems.length; i++)
      drill(
        id: 'x2mt${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'A rope is ${ropeItems[i]} metres long. How many centimetres long is the rope?',
        answerValue: (ropeItems[i] * 100).toDouble(),
        options: numOptions(
          (ropeItems[i] * 100).toDouble(),
          [100, -100, 10, -10],
          'x2mt${i + 1}',
        ),
        steps: [
          'One metre is 100 centimetres.',
          '${ropeItems[i]} × 100 = ${ropeItems[i] * 100}.',
          'The rope is ${ropeItems[i] * 100} centimetres long.',
        ],
        hint: 'Multiply by 100 to change metres into centimetres.',
      ),
    for (var i = 0; i < hallItems.length; i++)
      drill(
        id: 'x2mt${i + 4}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'A hallway is ${hallItems[i]} centimetres long. How many metres long is the hallway?',
        answerValue: (hallItems[i] ~/ 100).toDouble(),
        options: numOptions(
          (hallItems[i] ~/ 100).toDouble(),
          [1, -1, 2, 10],
          'x2mt${i + 4}',
        ),
        steps: [
          'One metre is 100 centimetres, so group the centimetres into hundreds.',
          '${hallItems[i]} ÷ 100 = ${hallItems[i] ~/ 100}.',
          'The hallway is ${hallItems[i] ~/ 100} metres long.',
        ],
        hint: 'Every 100 centimetres make 1 metre.',
      ),
    for (var i = 0; i < ribbonPairs.length; i++)
      drill(
        id: 'x2mt${i + 7}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'Nora has ${ribbonPairs[i].$1} metres of ribbon and ${ribbonPairs[i].$2} metres of ribbon. How many centimetres of ribbon does Nora have in all?',
        answerValue: ((ribbonPairs[i].$1 + ribbonPairs[i].$2) * 100).toDouble(),
        options: numOptions(
          ((ribbonPairs[i].$1 + ribbonPairs[i].$2) * 100).toDouble(),
          [100, -100, 10, -10],
          'x2mt${i + 7}',
        ),
        steps: [
          'Add the metres first: ${ribbonPairs[i].$1} + ${ribbonPairs[i].$2} = ${ribbonPairs[i].$1 + ribbonPairs[i].$2} metres.',
          'One metre is 100 centimetres, so ${ribbonPairs[i].$1 + ribbonPairs[i].$2} × 100 = ${(ribbonPairs[i].$1 + ribbonPairs[i].$2) * 100}.',
          'Nora has ${(ribbonPairs[i].$1 + ribbonPairs[i].$2) * 100} centimetres of ribbon in all.',
        ],
        hint: 'Add the metres, then change the total into centimetres.',
      ),
    for (var i = 0; i < growItems.length; i++)
      drill(
        id: 'x2mt${i + 10}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'A string is ${growItems[i]} centimetres long. How many more centimetres are needed to make the string 1 metre long?',
        answerValue: (100 - growItems[i]).toDouble(),
        options: numOptions(
          (100 - growItems[i]).toDouble(),
          [1, -1, 10, -10],
          'x2mt${i + 10}',
        ),
        steps: [
          'One metre is 100 centimetres.',
          ..._xSubSteps(100, growItems[i]),
          'The string needs ${100 - growItems[i]} more centimetres to make 1 metre.',
        ],
        hint: 'Take the string length away from 100 centimetres.',
      ),
  ];
}

List<MathExercise> _xTimeHalf() {
  const clockItems = [2, 6, 10, 12, 5];
  const laterItems = [4, 7, 2, 9];
  const storyItems = [
    ('Lunch starts', 6),
    ('Story time starts', 8),
    ('The bus leaves', 3),
    ('Gym class starts', 10),
    ('Dinner is served', 5),
  ];
  return [
    for (var i = 0; i < clockItems.length; i++)
      drill(
        id: 'x2tim${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'On a clock, the long hand points to 12 and the short hand points straight at ${clockItems[i]}. What time is it?',
        answerValue: clockItems[i].toDouble(),
        answerText: '${clockItems[i]} o\'clock',
        options: strOptions(
          '${clockItems[i]} o\'clock',
          [
            'half past ${clockItems[i]}',
            'half past ${clockItems[i] == 12 ? 1 : clockItems[i] + 1}',
            'half past ${clockItems[i] == 1 ? 12 : clockItems[i] - 1}',
          ],
          'x2tim${i + 1}',
        ),
        steps: [
          'The long hand on 12 means a new hour is just starting.',
          'The short hand points straight at ${clockItems[i]}.',
          'The time is ${clockItems[i]} o\'clock.',
        ],
        hint: 'When the long hand points to 12, the time is on the hour.',
      ),
    for (var i = 0; i < laterItems.length; i++)
      drill(
        id: 'x2tim${i + 6}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'It is half past ${laterItems[i]} now. What time will it be half an hour later?',
        answerValue: (laterItems[i] + 1).toDouble(),
        answerText: '${laterItems[i] + 1} o\'clock',
        options: strOptions(
          '${laterItems[i] + 1} o\'clock',
          [
            'half past ${laterItems[i]}',
            'half past ${laterItems[i] + 1}',
            '${laterItems[i]} o\'clock',
          ],
          'x2tim${i + 6}',
        ),
        steps: [
          'Half past ${laterItems[i]} is 30 minutes after ${laterItems[i]} o\'clock.',
          'Half an hour later the long hand comes back to 12 at the next hour.',
          'The time will be ${laterItems[i] + 1} o\'clock.',
        ],
        hint: 'Half an hour after half past is the next hour on the dot.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x2tim${i + 10}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            '${storyItems[i].$1} when the long hand points to 6 and the short hand is halfway between ${storyItems[i].$2} and ${storyItems[i].$2 + 1}. What time is it?',
        answerValue: storyItems[i].$2 + 0.5,
        answerText: 'half past ${storyItems[i].$2}',
        options: strOptions(
          'half past ${storyItems[i].$2}',
          [
            'half past ${storyItems[i].$2 + 1}',
            '${storyItems[i].$2} o\'clock',
            '${storyItems[i].$2 + 1} o\'clock',
          ],
          'x2tim${i + 10}',
        ),
        steps: [
          'The long hand on 6 means half an hour has passed.',
          'The short hand has passed ${storyItems[i].$2} but has not reached ${storyItems[i].$2 + 1}.',
          'The time is half past ${storyItems[i].$2}.',
        ],
        hint: 'Half past means 30 minutes after the hour.',
      ),
  ];
}

List<MathExercise> _xAddMoney() {
  const twoItems = [
    ('quarter', 25, 'dime', 10),
    ('loonie', 100, 'quarter', 25),
    ('dime', 10, 'nickel', 5),
  ];
  const fourItems = [
    ('quarter', 25, 'dime', 10, 'nickel', 5, 'quarter', 25),
    ('loonie', 100, 'quarter', 25, 'dime', 10, 'nickel', 5),
    ('toonie', 200, 'loonie', 100, 'dime', 10, 'dime', 10),
  ];
  const findItems = [
    ('Ben', 'quarter', 25, 'dime', 10),
    ('Sara', 'loonie', 100, 'quarter', 25),
    ('Mia', 'toonie', 200, 'dime', 10),
  ];
  const errorItems = [
    ('quarter', 25, 'dime', 10, 45),
    ('loonie', 100, 'quarter', 25, 115),
    ('toonie', 200, 'loonie', 100, 250),
  ];
  return [
    for (var i = 0; i < twoItems.length; i++)
      drill(
        id: 'x2mon${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'You have a ${twoItems[i].$1} and a ${twoItems[i].$3}. How many cents do you have in all?',
        answerValue: (twoItems[i].$2 + twoItems[i].$4).toDouble(),
        options: numOptions(
          (twoItems[i].$2 + twoItems[i].$4).toDouble(),
          [5, -5, 10, -10],
          'x2mon${i + 1}',
        ),
        steps: [
          'The values are ${twoItems[i].$2} cents and ${twoItems[i].$4} cents.',
          '${twoItems[i].$2} + ${twoItems[i].$4} = ${twoItems[i].$2 + twoItems[i].$4}.',
          'You have ${twoItems[i].$2 + twoItems[i].$4} cents in all.',
        ],
        hint: 'Add the coin values one at a time.',
      ),
    for (var i = 0; i < fourItems.length; i++)
      drill(
        id: 'x2mon${i + 4}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'You have a ${fourItems[i].$1}, a ${fourItems[i].$3}, a ${fourItems[i].$5}, and a ${fourItems[i].$7}. How many cents do you have in all?',
        answerValue:
            (fourItems[i].$2 + fourItems[i].$4 + fourItems[i].$6 + fourItems[i].$8)
                .toDouble(),
        options: numOptions(
          (fourItems[i].$2 + fourItems[i].$4 + fourItems[i].$6 + fourItems[i].$8)
              .toDouble(),
          [5, -5, 10, -10],
          'x2mon${i + 4}',
        ),
        steps: [
          'The values are ${fourItems[i].$2} cents, ${fourItems[i].$4} cents, ${fourItems[i].$6} cents, and ${fourItems[i].$8} cents.',
          '${fourItems[i].$2} + ${fourItems[i].$4} = ${fourItems[i].$2 + fourItems[i].$4}, then + ${fourItems[i].$6} = ${fourItems[i].$2 + fourItems[i].$4 + fourItems[i].$6}, then + ${fourItems[i].$8} = ${fourItems[i].$2 + fourItems[i].$4 + fourItems[i].$6 + fourItems[i].$8}.',
          'You have ${fourItems[i].$2 + fourItems[i].$4 + fourItems[i].$6 + fourItems[i].$8} cents in all.',
        ],
        hint: 'Add the coin values one at a time.',
      ),
    for (var i = 0; i < findItems.length; i++)
      drill(
        id: 'x2mon${i + 7}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            '${findItems[i].$1} finds a ${findItems[i].$2} and a ${findItems[i].$4} under the couch. How many cents did ${findItems[i].$1} find?',
        answerValue: (findItems[i].$3 + findItems[i].$5).toDouble(),
        options: numOptions(
          (findItems[i].$3 + findItems[i].$5).toDouble(),
          [5, -5, 10, -10],
          'x2mon${i + 7}',
        ),
        steps: [
          'A ${findItems[i].$2} is worth ${findItems[i].$3} cents and a ${findItems[i].$4} is worth ${findItems[i].$5} cents.',
          '${findItems[i].$3} + ${findItems[i].$5} = ${findItems[i].$3 + findItems[i].$5}.',
          '${findItems[i].$1} found ${findItems[i].$3 + findItems[i].$5} cents.',
        ],
        hint: 'Add the value of each coin found.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x2mon${i + 10}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'Mia says a ${errorItems[i].$1} and a ${errorItems[i].$3} are worth ${errorItems[i].$5} cents in all. What is the right total, in cents?',
        answerValue: (errorItems[i].$2 + errorItems[i].$4).toDouble(),
        options: numOptions(
          (errorItems[i].$2 + errorItems[i].$4).toDouble(),
          [5, -5, 10, -10],
          'x2mon${i + 10}',
        ),
        steps: [
          'A ${errorItems[i].$1} is worth ${errorItems[i].$2} cents and a ${errorItems[i].$3} is worth ${errorItems[i].$4} cents.',
          '${errorItems[i].$2} + ${errorItems[i].$4} = ${errorItems[i].$2 + errorItems[i].$4}.',
          'The right total is ${errorItems[i].$2 + errorItems[i].$4} cents.',
        ],
        hint: 'Add the true coin values yourself.',
      ),
  ];
}

List<MathExercise> _xChangeDollar() {
  const loonieItems = [35, 65, 80];
  const twoBuyItems = [
    (30, 25),
    (45, 35),
    (20, 55),
  ];
  const costItems = [30, 45, 60];
  const errorItems = [
    (45, 65),
    (70, 20),
    (30, 80),
  ];
  return [
    for (var i = 0; i < loonieItems.length; i++)
      drill(
        id: 'x2chg${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A muffin costs ${loonieItems[i]} cents. You pay with a loonie. How much change do you get, in cents?',
        answerValue: (100 - loonieItems[i]).toDouble(),
        options: numOptions(
          (100 - loonieItems[i]).toDouble(),
          [5, -5, 10, -10],
          'x2chg${i + 1}',
        ),
        steps: [
          'A loonie is worth 100 cents.',
          '100 $minus ${loonieItems[i]} = ${100 - loonieItems[i]}.',
          'Your change is ${100 - loonieItems[i]} cents.',
        ],
        hint: 'A loonie is 100 cents. Take the cost away from 100.',
      ),
    for (var i = 0; i < twoBuyItems.length; i++)
      drill(
        id: 'x2chg${i + 4}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A pen costs ${twoBuyItems[i].$1} cents and a pad costs ${twoBuyItems[i].$2} cents. You pay with 100 cents for both. How much change do you get, in cents?',
        answerValue: (100 - twoBuyItems[i].$1 - twoBuyItems[i].$2).toDouble(),
        options: numOptions(
          (100 - twoBuyItems[i].$1 - twoBuyItems[i].$2).toDouble(),
          [5, -5, 10, -10],
          'x2chg${i + 4}',
        ),
        steps: [
          'Add the two costs first: ${twoBuyItems[i].$1} + ${twoBuyItems[i].$2} = ${twoBuyItems[i].$1 + twoBuyItems[i].$2}.',
          '100 $minus ${twoBuyItems[i].$1 + twoBuyItems[i].$2} = ${100 - twoBuyItems[i].$1 - twoBuyItems[i].$2}.',
          'Your change is ${100 - twoBuyItems[i].$1 - twoBuyItems[i].$2} cents.',
        ],
        hint: 'Find the total cost first, then take it away from 100.',
      ),
    for (var i = 0; i < costItems.length; i++)
      drill(
        id: 'x2chg${i + 7}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'You pay with 100 cents and get ${costItems[i]} cents in change. How many cents did the toy cost?',
        answerValue: (100 - costItems[i]).toDouble(),
        options: numOptions(
          (100 - costItems[i]).toDouble(),
          [5, -5, 10, -10],
          'x2chg${i + 7}',
        ),
        steps: [
          'The cost and the change add up to what you paid.',
          '100 $minus ${costItems[i]} = ${100 - costItems[i]}.',
          'The toy cost ${100 - costItems[i]} cents.',
        ],
        hint: 'Take the change away from 100.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x2chg${i + 10}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'Sam pays for a ${errorItems[i].$1} cent apple with 100 cents and says the change is ${errorItems[i].$2} cents. What is the right change, in cents?',
        answerValue: (100 - errorItems[i].$1).toDouble(),
        options: numOptions(
          (100 - errorItems[i].$1).toDouble(),
          [5, -5, 10, -10],
          'x2chg${i + 10}',
        ),
        steps: [
          'Change is the money left after paying.',
          '100 $minus ${errorItems[i].$1} = ${100 - errorItems[i].$1}.',
          'The right change is ${100 - errorItems[i].$1} cents.',
        ],
        hint: 'Take the cost away from 100 yourself.',
      ),
  ];
}
