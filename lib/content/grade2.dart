// Grade 2 drills and word problems, Ontario Mathematics 2020.
// Number: numbers to 200, adding and subtracting within 100,
// equal groups, fractions of a whole. Algebra: growing patterns,
// missing numbers, coding sequences. Data: bar graphs,
// pictographs, probability language. Spatial Sense: measuring
// in centimetres, metres, time to the half hour. Financial
// Literacy: money in cents and change from a dollar.
// Answers are computed from the operands, never typed twice.
// All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade2Drills => [
      ..._placeValue(),
      ..._add100(),
      ..._sub100(),
      ..._skipCount2(),
      ..._equalGroups(),
      ..._fractionsWhole(),
      ..._compareNums(),
      ..._growPattern(),
      ..._missingNumber(),
      ..._coding(),
      ..._chart(
        'g2bar',
        'Reading a bar graph',
        'A bar graph shows points scored in a game. Ana scored 12, Ben scored 8, Cara scored 15, and Dan scored 6.',
        'points',
        'score',
        const ['Ana', 'Ben', 'Cara', 'Dan'],
        const [12, 8, 15, 6],
      ),
      ..._chart(
        'g2barb',
        'Reading a bar graph',
        'A bar graph shows laps swum at the pool. Eve swam 9, Finn swam 14, Gia swam 11, and Hal swam 5.',
        'laps',
        'swim',
        const ['Eve', 'Finn', 'Gia', 'Hal'],
        const [9, 14, 11, 5],
      ),
      ..._chart(
        'g2pic',
        'Reading a pictograph',
        'A pictograph shows votes for a class pet. Ana got 10 votes, Ben got 6 votes, Cara got 14 votes, and Dan got 4 votes. Each picture stands for 1 vote.',
        'votes',
        'get',
        const ['Ana', 'Ben', 'Cara', 'Dan'],
        const [10, 6, 14, 4],
      ),
      ..._chart(
        'g2picb',
        'Reading a pictograph',
        'A pictograph shows seeds planted in a garden. Ivy planted 7, Jay planted 12, Kim planted 9, and Lou planted 3. Each picture stands for 1 seed.',
        'seeds',
        'plant',
        const ['Ivy', 'Jay', 'Kim', 'Lou'],
        const [7, 12, 9, 3],
      ),
      ..._probabilityWords(),
      ..._measureCm(),
      ..._cmAndM(),
      ..._timeHalf(),
      ..._addMoney(),
      ..._changeDollar(),
    ];

List<MathExercise> get grade2WordProblems => [
      ..._wpAdd2(),
      ..._wpSub2(),
      ..._wpGroups(),
      ..._wpMoney(),
    ];

const Set<String> grade2McTopics = {
  '2|Fractions of a whole',
  '2|Comparing numbers',
  '2|Coding sequences',
  '2|Reading a bar graph',
  '2|Reading a pictograph',
  '2|Probability language',
  '2|Telling time',
};

/// Addition steps that split the second number into tens and
/// ones. The last step states the answer.
List<String> _addSteps2(int a, int b) {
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
List<String> _subSteps2(int a, int b) {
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

/// Steps for naming a fraction of a whole. The last step states
/// the answer in lowest terms.
List<String> _fracSteps(int n, int d, String whole) {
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

List<MathExercise> _placeValue() {
  const nums = [47, 83, 126, 159, 95, 170, 132, 68, 200, 114];
  int answerFor(int n, int i) {
    if (i % 3 == 0) return n ~/ 10;
    if (i % 3 == 1) return (n ~/ 10) % 10;
    return n % 10;
  }

  List<String> stepsFor(int n, int i) {
    if (i % 3 == 0) {
      return [
        'Count the full groups of 10 in $n.',
        '$n has ${n ~/ 10} full groups of 10 and ${n % 10} ones left over.',
        'There are ${n ~/ 10} tens in $n.',
      ];
    }
    if (i % 3 == 1) {
      return [
        'Read the places from the right: ones, then tens, then hundreds.',
        'The digit in the tens place of $n is ${(n ~/ 10) % 10}.',
      ];
    }
    return [
      'Read the places from the right: the first digit is the ones place.',
      'The digit in the ones place of $n is ${n % 10}.',
    ];
  }

  return [
    for (var i = 0; i < nums.length; i++)
      drill(
        id: 'g2pv${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question: i % 3 == 0
            ? 'How many tens are in ${nums[i]}?'
            : i % 3 == 1
                ? 'What is the tens digit in ${nums[i]}?'
                : 'What is the ones digit in ${nums[i]}?',
        answerValue: answerFor(nums[i], i).toDouble(),
        options: numOptions(
          answerFor(nums[i], i).toDouble(),
          [1, -1, 2, 10],
          'g2pv${i + 1}',
        ),
        steps: stepsFor(nums[i], i),
        hint: 'Think about hundreds, tens, and ones.',
      ),
  ];
}

List<MathExercise> _add100() {
  const pairs = [
    (46, 37),
    (58, 24),
    (35, 46),
    (67, 28),
    (49, 35),
    (73, 19),
    (26, 58),
    (84, 16),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g2add${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question: 'What is ${pairs[i].$1} + ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 + pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 + pairs[i].$2).toDouble(),
          [1, -1, 10, -10],
          'g2add${i + 1}',
        ),
        steps: _addSteps2(pairs[i].$1, pairs[i].$2),
        hint: 'Add the tens first, then the ones.',
      ),
  ];
}

List<MathExercise> _sub100() {
  const pairs = [
    (72, 35),
    (85, 47),
    (63, 28),
    (91, 54),
    (56, 39),
    (78, 26),
    (94, 67),
    (81, 43),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g2sub${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question: 'What is ${pairs[i].$1} $minus ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 - pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 - pairs[i].$2).toDouble(),
          [1, -1, 10, -10],
          'g2sub${i + 1}',
        ),
        steps: _subSteps2(pairs[i].$1, pairs[i].$2),
        hint: 'Take away the tens first, then the ones.',
      ),
  ];
}

List<MathExercise> _skipCount2() {
  const items = [
    (6, 3),
    (20, 5),
    (30, 10),
    (50, 25),
    (9, 3),
    (12, 4),
    (35, 5),
    (8, 4),
    (75, 25),
    (60, 10),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g2skp${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Count by ${items[i].$2}s. What comes next? ${items[i].$1}, ${items[i].$1 + items[i].$2}, ${items[i].$1 + 2 * items[i].$2}, ...',
        answerValue: (items[i].$1 + 3 * items[i].$2).toDouble(),
        options: numOptions(
          (items[i].$1 + 3 * items[i].$2).toDouble(),
          [items[i].$2.toDouble(), (-items[i].$2).toDouble(), 1, -1],
          'g2skp${i + 1}',
        ),
        steps: [
          'Each number goes up by ${items[i].$2}.',
          '${items[i].$1 + 2 * items[i].$2} + ${items[i].$2} = ${items[i].$1 + 3 * items[i].$2}.',
          'The next number is ${items[i].$1 + 3 * items[i].$2}.',
        ],
        hint: 'Add the same amount each time.',
      ),
  ];
}

List<MathExercise> _equalGroups() {
  const pairs = [
    (3, 4),
    (4, 5),
    (5, 3),
    (6, 2),
    (3, 6),
    (4, 4),
    (5, 5),
    (2, 9),
    (6, 3),
    (7, 2),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g2grp${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'There are ${pairs[i].$1} groups with ${pairs[i].$2} in each group. How many are there in all?',
        answerValue: (pairs[i].$1 * pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 * pairs[i].$2).toDouble(),
          [2, -2, 5, -5],
          'g2grp${i + 1}',
        ),
        steps: [
          '${pairs[i].$1} groups of ${pairs[i].$2} means adding ${pairs[i].$2} again and again.',
          'Add: ${List.generate(pairs[i].$1, (k) => pairs[i].$2).join(' + ')} = ${pairs[i].$1 * pairs[i].$2}.',
          'There are ${pairs[i].$1 * pairs[i].$2} in all.',
        ],
        hint: 'Equal groups can be added or multiplied.',
      ),
  ];
}

List<MathExercise> _fractionsWhole() {
  const items = [
    (1, 2, 'pizza', ['1/3', '1/4', '1']),
    (1, 3, 'cake', ['1/2', '1/4', '2/3']),
    (2, 3, 'pie', ['1/3', '1', '2/5']),
    (1, 4, 'sandwich', ['1/2', '1/3', '3/4']),
    (3, 4, 'melon', ['1/2', '3/8', '1/4']),
    (2, 4, 'apple', ['1/4', '3/4', '2/3']),
    (4, 4, 'orange', ['1/2', '1/4', '3/4']),
    (1, 2, 'loaf', ['1/3', '1/4', '1']),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g2frw${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            '${items[i].$3 == 'apple' || items[i].$3 == 'orange' ? 'An' : 'A'} ${items[i].$3} is cut into ${items[i].$2} equal parts. Sam eats ${items[i].$1} ${items[i].$1 == 1 ? 'part' : 'parts'}. What fraction of the ${items[i].$3} does Sam eat?',
        answerValue: items[i].$1 / items[i].$2,
        answerText: fracStr(items[i].$1, items[i].$2),
        options: strOptions(
          fracStr(items[i].$1, items[i].$2),
          items[i].$4,
          'g2frw${i + 1}',
        ),
        steps: _fracSteps(items[i].$1, items[i].$2, items[i].$3),
        hint: 'The bottom number is all the equal parts.',
      ),
  ];
}

List<MathExercise> _compareNums() {
  const pairs = [
    (47, 82),
    (135, 98),
    (160, 116),
    (89, 98),
    (199, 178),
    (56, 65),
    (120, 102),
    (150, 145),
    (67, 76),
    (180, 171),
  ];
  int big(int a, int b) => a > b ? a : b;
  int small(int a, int b) => a > b ? b : a;
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g2cmp${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'Which number is bigger, ${pairs[i].$1} or ${pairs[i].$2}?',
        answerValue: big(pairs[i].$1, pairs[i].$2).toDouble(),
        answerText: fmtNum(big(pairs[i].$1, pairs[i].$2).toDouble()),
        options: strOptions(
          fmtNum(big(pairs[i].$1, pairs[i].$2).toDouble()),
          [
            fmtNum(small(pairs[i].$1, pairs[i].$2).toDouble()),
            fmtNum((big(pairs[i].$1, pairs[i].$2) + 10).toDouble()),
            fmtNum((big(pairs[i].$1, pairs[i].$2) - 10).toDouble()),
          ],
          'g2cmp${i + 1}',
        ),
        steps: [
          'Compare place by place, starting with the biggest place.',
          '${big(pairs[i].$1, pairs[i].$2)} is more than ${small(pairs[i].$1, pairs[i].$2)}.',
          'The bigger number is ${big(pairs[i].$1, pairs[i].$2)}.',
        ],
        hint: 'Look at the hundreds first, then the tens.',
      ),
  ];
}

List<MathExercise> _growPattern() {
  const items = [
    (5, 4),
    (11, 3),
    (20, 6),
    (7, 5),
    (30, 10),
    (14, 4),
    (25, 5),
    (9, 6),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g2pat${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'What comes next in this pattern? ${List.generate(4, (k) => items[i].$1 + items[i].$2 * k).join(', ')}, ...',
        answerValue: (items[i].$1 + 4 * items[i].$2).toDouble(),
        options: numOptions(
          (items[i].$1 + 4 * items[i].$2).toDouble(),
          [1, -1, 2, -2],
          'g2pat${i + 1}',
        ),
        steps: [
          'Each number grows by ${items[i].$2}.',
          '${items[i].$1 + 3 * items[i].$2} + ${items[i].$2} = ${items[i].$1 + 4 * items[i].$2}.',
          'The next number is ${items[i].$1 + 4 * items[i].$2}.',
        ],
        hint: 'Find how much the pattern grows by.',
      ),
  ];
}

List<MathExercise> _missingNumber() {
  const addItems = [
    (24, 60),
    (35, 82),
    (17, 53),
    (46, 90),
    (28, 71),
  ];
  const subItems = [
    (30, 45),
    (24, 38),
    (15, 57),
    (42, 26),
    (19, 63),
  ];
  return [
    for (var i = 0; i < addItems.length; i++)
      drill(
        id: 'g2eq${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'What number makes this true? ${addItems[i].$1} + ? = ${addItems[i].$2}',
        answerValue: (addItems[i].$2 - addItems[i].$1).toDouble(),
        options: numOptions(
          (addItems[i].$2 - addItems[i].$1).toDouble(),
          [1, -1, 10, -10],
          'g2eq${i + 1}',
        ),
        steps: [
          'Take the known part away from the whole: ${addItems[i].$2} $minus ${addItems[i].$1} = ${addItems[i].$2 - addItems[i].$1}.',
          'Check: ${addItems[i].$1} + ${addItems[i].$2 - addItems[i].$1} = ${addItems[i].$2}.',
          'The missing number is ${addItems[i].$2 - addItems[i].$1}.',
        ],
        hint: 'Subtract to find a missing part.',
      ),
    for (var i = 0; i < subItems.length; i++)
      drill(
        id: 'g2eq${i + 6}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'What number makes this true? ? $minus ${subItems[i].$1} = ${subItems[i].$2}',
        answerValue: (subItems[i].$1 + subItems[i].$2).toDouble(),
        options: numOptions(
          (subItems[i].$1 + subItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'g2eq${i + 6}',
        ),
        steps: [
          'Add the two numbers you know: ${subItems[i].$2} + ${subItems[i].$1} = ${subItems[i].$1 + subItems[i].$2}.',
          'Check: ${subItems[i].$1 + subItems[i].$2} $minus ${subItems[i].$1} = ${subItems[i].$2}.',
          'The missing number is ${subItems[i].$1 + subItems[i].$2}.',
        ],
        hint: 'Add to find a missing starting number.',
      ),
  ];
}

List<MathExercise> _coding() {
  const items = [
    (
      'step, turn, step, turn, step',
      'turn',
      ['step', 'jump', 'sit'],
      'The code takes turns: step, then turn.',
    ),
    (
      'A, B, B, A, B',
      'B',
      ['A', 'C', 'D'],
      'After each A come two Bs.',
    ),
    (
      'forward, forward, back, forward, forward',
      'back',
      ['forward', 'left', 'right'],
      'Two forwards come before each back.',
    ),
    (
      'red light, green light, red light, green light, red light',
      'green light',
      ['red light', 'yellow light', 'blue light'],
      'The lights take turns: red light, then green light.',
    ),
    (
      'hop, hop, skip, hop, hop',
      'skip',
      ['hop', 'jump', 'run'],
      'Two hops come before each skip.',
    ),
    (
      '1, 2, 1, 2, 1',
      '2',
      ['1', '3', '4'],
      'The numbers take turns: 1, then 2.',
    ),
    (
      'left, right, right, left, right',
      'right',
      ['left', 'up', 'down'],
      'After each left come two rights.',
    ),
    (
      'draw a line, draw a dot, draw a line, draw a dot, draw a line',
      'draw a dot',
      ['draw a line', 'draw a star', 'draw a box'],
      'The drawing steps take turns: a line, then a dot.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g2cod${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'A robot follows this code: ${items[i].$1}, ... What does the robot do next?',
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g2cod${i + 1}'),
        steps: [
          items[i].$4,
          'Keep the code going in the same order.',
          'The next part of the code is ${items[i].$2}.',
        ],
        hint: 'A code is a list of steps in order.',
      ),
  ];
}

/// Four questions about one chart: one value, a sum of two, a
/// difference, and the total. All values come from the chart data.
List<MathExercise> _chart(
  String prefix,
  String topic,
  String intro,
  String item,
  String verb,
  List<String> names,
  List<int> values,
) {
  final total = values.fold<int>(0, (sum, v) => sum + v);
  final questions = <(String, int, List<String>)>[
    (
      'How many $item did ${names[2]} $verb?',
      values[2],
      [
        'Find ${names[2]} in the chart.',
        'The count for ${names[2]} is ${values[2]}.',
        '${names[2]} has a count of ${values[2]} $item.',
      ],
    ),
    (
      'How many $item did ${names[0]} and ${names[1]} $verb in all?',
      values[0] + values[1],
      [
        '${names[0]} has ${values[0]} and ${names[1]} has ${values[1]}.',
        '${values[0]} + ${values[1]} = ${values[0] + values[1]}.',
        'In all, the count is ${values[0] + values[1]} $item.',
      ],
    ),
    (
      'How many more $item did ${names[2]} $verb than ${names[3]}?',
      values[2] - values[3],
      [
        '${names[2]} has ${values[2]} and ${names[3]} has ${values[3]}.',
        '${values[2]} $minus ${values[3]} = ${values[2] - values[3]}.',
        '${names[2]} counted ${values[2] - values[3]} more $item.',
      ],
    ),
    (
      'How many $item were counted in all?',
      total,
      [
        'Add all four counts: ${values.join(' + ')}.',
        '${values.join(' + ')} = $total.',
        'In all, $total $item were counted.',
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

const List<String> _probWords = [
  'certain',
  'likely',
  'unlikely',
  'impossible',
];

List<MathExercise> _probabilityWords() {
  const items = [
    (
      'A bag has only red marbles. You pick one marble without looking. How likely is it to be red?',
      'certain',
      'Every marble in the bag is red, so it must happen.',
    ),
    (
      'A bag has only red marbles. You pick one marble without looking. How likely is it to be blue?',
      'impossible',
      'There are no blue marbles, so it cannot happen.',
    ),
    (
      'A spinner is almost all red with one tiny blue part. How likely is it to land on red?',
      'likely',
      'Most of the spinner is red, so red happens most of the time.',
    ),
    (
      'A spinner is almost all red with one tiny blue part. How likely is it to land on blue?',
      'unlikely',
      'Only a tiny part is blue, so blue does not happen often.',
    ),
    (
      'A bag has 9 green marbles and 1 yellow marble. You pick one without looking. How likely is it to be green?',
      'likely',
      'Most of the marbles are green.',
    ),
    (
      'A bag has 9 green marbles and 1 yellow marble. You pick one without looking. How likely is it to be yellow?',
      'unlikely',
      'Only 1 marble is yellow.',
    ),
    (
      'The sun rises every morning. How likely is the sun to rise tomorrow?',
      'certain',
      'The sun rises every day, so it must happen.',
    ),
    (
      'A cow jumps over the moon all by itself. How likely is that to happen?',
      'impossible',
      'Cows cannot jump over the moon, so it cannot happen.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g2prb${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(
          items[i].$2,
          _probWords.where((w) => w != items[i].$2).toList(),
          'g2prb${i + 1}',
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

List<MathExercise> _measureCm() {
  const longer = [
    ('ribbon', 24, 'rope', 57),
    ('pencil', 16, 'stick', 43),
    ('book', 21, 'poster', 68),
    ('crayon', 9, 'ruler', 30),
    ('scarf', 72, 'belt', 95),
  ];
  const together = [
    (35, 28),
    (46, 17),
    (52, 39),
    (24, 66),
    (58, 23),
  ];
  return [
    for (var i = 0; i < longer.length; i++)
      drill(
        id: 'g2cm${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'A ${longer[i].$1} is ${longer[i].$2} cm long. A ${longer[i].$3} is ${longer[i].$4} cm long. How many centimetres longer is the ${longer[i].$3} than the ${longer[i].$1}?',
        answerValue: (longer[i].$4 - longer[i].$2).toDouble(),
        options: numOptions(
          (longer[i].$4 - longer[i].$2).toDouble(),
          [1, -1, 10, -10],
          'g2cm${i + 1}',
        ),
        steps: [
          'Take the shorter length away from the longer length.',
          '${longer[i].$4} $minus ${longer[i].$2} = ${longer[i].$4 - longer[i].$2}.',
          'The ${longer[i].$3} is ${longer[i].$4 - longer[i].$2} cm longer.',
        ],
        hint: 'Subtract the two lengths.',
      ),
    for (var i = 0; i < together.length; i++)
      drill(
        id: 'g2cm${i + 6}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'One ribbon is ${together[i].$1} cm long and another ribbon is ${together[i].$2} cm long. How many centimetres long are they together?',
        answerValue: (together[i].$1 + together[i].$2).toDouble(),
        options: numOptions(
          (together[i].$1 + together[i].$2).toDouble(),
          [1, -1, 10, -10],
          'g2cm${i + 6}',
        ),
        steps: _addSteps2(together[i].$1, together[i].$2),
        hint: 'Add the two lengths.',
      ),
  ];
}

List<MathExercise> _cmAndM() {
  const metres = [2, 3, 5, 7, 4];
  const centimetres = [200, 300, 600, 100, 900];
  return [
    for (var i = 0; i < metres.length; i++)
      drill(
        id: 'g2mt${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question: 'How many centimetres are in ${metres[i]} metres?',
        answerValue: (metres[i] * 100).toDouble(),
        options: numOptions(
          (metres[i] * 100).toDouble(),
          [100, -100, 10, -10],
          'g2mt${i + 1}',
        ),
        steps: [
          'One metre is 100 centimetres.',
          '${metres[i]} × 100 = ${metres[i] * 100}.',
          'There are ${metres[i] * 100} centimetres in ${metres[i]} metres.',
        ],
        hint: 'Multiply by 100 to change metres into centimetres.',
      ),
    for (var i = 0; i < centimetres.length; i++)
      drill(
        id: 'g2mt${i + 6}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question: 'How many metres are in ${centimetres[i]} centimetres?',
        answerValue: (centimetres[i] ~/ 100).toDouble(),
        options: numOptions(
          (centimetres[i] ~/ 100).toDouble(),
          [1, -1, 2, 10],
          'g2mt${i + 6}',
        ),
        steps: [
          'One metre is 100 centimetres, so group the centimetres into hundreds.',
          '${centimetres[i]} ÷ 100 = ${centimetres[i] ~/ 100}.',
          'There are ${centimetres[i] ~/ 100} metres in ${centimetres[i]} centimetres.',
        ],
        hint: 'Every 100 centimetres make 1 metre.',
      ),
  ];
}

List<MathExercise> _timeHalf() {
  const hours = [3, 5, 7, 9, 11, 1, 4, 8];
  return [
    for (var i = 0; i < hours.length; i++)
      drill(
        id: 'g2tim${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'On a clock, the long hand points to 6 and the short hand is halfway between ${hours[i]} and ${hours[i] == 12 ? 1 : hours[i] + 1}. What time is it?',
        answerValue: hours[i] + 0.5,
        answerText: 'half past ${hours[i]}',
        options: strOptions(
          'half past ${hours[i]}',
          [
            'half past ${hours[i] == 12 ? 1 : hours[i] + 1}',
            'half past ${hours[i] == 1 ? 12 : hours[i] - 1}',
            '${hours[i]} o\'clock',
          ],
          'g2tim${i + 1}',
        ),
        steps: [
          'The long hand on 6 means half an hour has passed.',
          'The short hand has passed ${hours[i]} but has not reached ${hours[i] == 12 ? 1 : hours[i] + 1}.',
          'The time is half past ${hours[i]}.',
        ],
        hint: 'Half past means 30 minutes after the hour.',
      ),
  ];
}

List<MathExercise> _addMoney() {
  const items = [
    ('quarter', 25, 'dime', 10, 'nickel', 5),
    ('quarter', 25, 'quarter', 25, 'dime', 10),
    ('dime', 10, 'nickel', 5, 'nickel', 5),
    ('loonie', 100, 'quarter', 25, 'dime', 10),
    ('toonie', 200, 'loonie', 100, 'quarter', 25),
    ('quarter', 25, 'dime', 10, 'dime', 10),
    ('nickel', 5, 'dime', 10, 'quarter', 25),
    ('loonie', 100, 'loonie', 100, 'nickel', 5),
    ('toonie', 200, 'quarter', 25, 'quarter', 25),
    ('dime', 10, 'dime', 10, 'dime', 10),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g2mon${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'You have a ${items[i].$1}, a ${items[i].$3}, and a ${items[i].$5}. How many cents do you have in all?',
        answerValue: (items[i].$2 + items[i].$4 + items[i].$6).toDouble(),
        options: numOptions(
          (items[i].$2 + items[i].$4 + items[i].$6).toDouble(),
          [5, -5, 10, -10],
          'g2mon${i + 1}',
        ),
        steps: [
          'The values are ${items[i].$2} cents, ${items[i].$4} cents, and ${items[i].$6} cents.',
          '${items[i].$2} + ${items[i].$4} = ${items[i].$2 + items[i].$4}, and ${items[i].$2 + items[i].$4} + ${items[i].$6} = ${items[i].$2 + items[i].$4 + items[i].$6}.',
          'You have ${items[i].$2 + items[i].$4 + items[i].$6} cents in all.',
        ],
        hint: 'Add the coin values one at a time.',
      ),
  ];
}

List<MathExercise> _changeDollar() {
  const costs = [25, 40, 55, 70, 35, 60, 85, 50, 15, 90];
  return [
    for (var i = 0; i < costs.length; i++)
      drill(
        id: 'g2chg${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A sticker costs ${costs[i]} cents. You pay with 100 cents. How much change do you get, in cents?',
        answerValue: (100 - costs[i]).toDouble(),
        options: numOptions(
          (100 - costs[i]).toDouble(),
          [5, -5, 10, -10],
          'g2chg${i + 1}',
        ),
        steps: [
          'Change is the money left after paying.',
          '100 $minus ${costs[i]} = ${100 - costs[i]}.',
          'Your change is ${100 - costs[i]} cents.',
        ],
        hint: 'Take the cost away from 100.',
      ),
  ];
}

List<MathExercise> _wpAdd2() {
  const items = [
    ('Maya', 'seashells', 34, 27),
    ('Liam', 'stickers', 46, 38),
    ('Sofia', 'books', 25, 49),
    ('Noah', 'marbles', 57, 26),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g2wpa${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            '${items[i].$1} has ${items[i].$3} ${items[i].$2}. ${items[i].$1} buys ${items[i].$4} more ${items[i].$2}. How many ${items[i].$2} does ${items[i].$1} have now?',
        answerValue: (items[i].$3 + items[i].$4).toDouble(),
        steps: _addSteps2(items[i].$3, items[i].$4),
        hint: 'Buying more means adding.',
      ),
  ];
}

List<MathExercise> _wpSub2() {
  const items = [
    ('Emma', 'cookies', 82, 35),
    ('Lucas', 'cards', 74, 47),
    ('Ava', 'crayons', 93, 58),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g2wps${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            '${items[i].$1} has ${items[i].$3} ${items[i].$2}. ${items[i].$1} gives ${items[i].$4} ${items[i].$2} to friends. How many ${items[i].$2} does ${items[i].$1} have left?',
        answerValue: (items[i].$3 - items[i].$4).toDouble(),
        steps: _subSteps2(items[i].$3, items[i].$4),
        hint: 'Giving some away means subtracting.',
      ),
  ];
}

List<MathExercise> _wpGroups() {
  const items = [
    (4, 6, 'apples', 'bags'),
    (5, 4, 'pencils', 'packs'),
    (3, 8, 'cupcakes', 'boxes'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g2wpg${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'There are ${items[i].$1} ${items[i].$4} with ${items[i].$2} ${items[i].$3} in each one. How many ${items[i].$3} are there in all?',
        answerValue: (items[i].$1 * items[i].$2).toDouble(),
        steps: [
          'Add ${items[i].$2} for each of the ${items[i].$1} ${items[i].$4}: ${List.generate(items[i].$1, (k) => items[i].$2).join(' + ')} = ${items[i].$1 * items[i].$2}.',
          'There are ${items[i].$1 * items[i].$2} ${items[i].$3} in all.',
        ],
        hint: 'Equal groups can be added or multiplied.',
      ),
  ];
}

List<MathExercise> _wpMoney() {
  const items = [
    ('toy ring', 45),
    ('juice box', 65),
  ];
  const coinItems = [
    ('Sara', 'quarter', 25, 'dime', 10, 'nickel', 5),
    ('Ben', 'quarter', 25, 'quarter', 25, 'dime', 10),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g2wpm${i + 1}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A ${items[i].$1} costs ${items[i].$2} cents. Ben pays with 100 cents. How much change does Ben get, in cents?',
        answerValue: (100 - items[i].$2).toDouble(),
        steps: [
          'Take the cost away from what Ben paid: 100 $minus ${items[i].$2} = ${100 - items[i].$2}.',
          'Ben gets ${100 - items[i].$2} cents in change.',
        ],
        hint: 'Change is what is left after paying.',
      ),
    for (var i = 0; i < coinItems.length; i++)
      wordProblem(
        id: 'g2wpm${i + 3}',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            '${coinItems[i].$1} has a ${coinItems[i].$2}, a ${coinItems[i].$4}, and a ${coinItems[i].$6}. How many cents does ${coinItems[i].$1} have in all?',
        answerValue:
            (coinItems[i].$3 + coinItems[i].$5 + coinItems[i].$7)
                .toDouble(),
        steps: [
          'A ${coinItems[i].$2} is worth ${coinItems[i].$3} cents, a ${coinItems[i].$4} is worth ${coinItems[i].$5} cents, and a ${coinItems[i].$6} is worth ${coinItems[i].$7} cents.',
          '${coinItems[i].$3} + ${coinItems[i].$5} = ${coinItems[i].$3 + coinItems[i].$5}, and ${coinItems[i].$3 + coinItems[i].$5} + ${coinItems[i].$7} = ${coinItems[i].$3 + coinItems[i].$5 + coinItems[i].$7}.',
          '${coinItems[i].$1} has ${coinItems[i].$3 + coinItems[i].$5 + coinItems[i].$7} cents in all.',
        ],
        hint: 'Add the value of each coin.',
      ),
  ];
}
