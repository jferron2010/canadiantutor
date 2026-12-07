// Grade 3 drills and word problems, Ontario Mathematics 2020.
// Number: numbers to 1000, adding and subtracting within 1000,
// multiplication to 7 x 7, division, fractions. Algebra: number
// patterns and simple equations. Data: graphs and probability
// experiments. Spatial Sense: area, perimeter, mass, capacity.
// Financial Literacy: money in dollars and cents, budgets, change.
// Answers are computed from the operands, never typed twice.
// All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade3Drills => [
      ..._placeValue3(),
      ..._add1000(),
      ..._sub1000(),
      ..._mult7(),
      ..._divFacts3(),
      ..._fractionsSet(),
      ..._fractionsWhole3(),
      ..._patterns3(),
      ..._equations3(),
      ..._chart(
        'g3bar',
        'Reading a bar graph',
        'A bar graph shows goals scored in a season. Ana scored 14, Ben scored 9, Cara scored 18, and Dan scored 7.',
        'goals',
        'score',
        const ['Ana', 'Ben', 'Cara', 'Dan'],
        const [14, 9, 18, 7],
      ),
      ..._chart(
        'g3barb',
        'Reading a bar graph',
        'A bar graph shows pages read in a day. Eve read 22, Finn read 16, Gia read 25, and Hal read 11.',
        'pages',
        'read',
        const ['Eve', 'Finn', 'Gia', 'Hal'],
        const [22, 16, 25, 11],
      ),
      ..._chart(
        'g3pic',
        'Reading a pictograph',
        'A pictograph shows fish caught at a lake. Ivy caught 13, Jay caught 8, Kim caught 17, and Lou caught 5. Each picture stands for 1 fish.',
        'fish',
        'catch',
        const ['Ivy', 'Jay', 'Kim', 'Lou'],
        const [13, 8, 17, 5],
      ),
      ..._chart(
        'g3picb',
        'Reading a pictograph',
        'A pictograph shows muffins sold at a fair. Mia sold 19, Ned sold 12, Ola sold 21, and Pam sold 9. Each picture stands for 1 muffin.',
        'muffins',
        'sell',
        const ['Mia', 'Ned', 'Ola', 'Pam'],
        const [19, 12, 21, 9],
      ),
      ..._probabilityExp(),
      ..._area(),
      ..._perimeter(),
      ..._mass(),
      ..._capacity(),
      ..._addMoney3(),
      ..._budgets(),
      ..._change3(),
    ];

List<MathExercise> get grade3WordProblems => [
      ..._wpMult(),
      ..._wpDiv(),
      ..._wpAddSub(),
      ..._wpMoneyArea(),
    ];

const Set<String> grade3McTopics = {
  '3|Fractions of a set',
  '3|Fractions of a whole',
  '3|Reading a bar graph',
  '3|Reading a pictograph',
  '3|Probability experiments',
};

/// Format a number of cents as dollars, such as 275 as $2.75.
String _money(int cents) =>
    '\$${cents ~/ 100}.${(cents % 100).toString().padLeft(2, '0')}';

/// Addition steps that split the second number into its place
/// value parts. The last step states the answer.
List<String> _addSteps3(int a, int b) {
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

/// Subtraction steps that split the number taken away into its
/// place value parts. The last step states the answer.
List<String> _subSteps3(int a, int b) {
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

/// Steps for naming a fraction. The last step states the answer
/// in lowest terms.
List<String> _fracSteps3(int n, int d, String lastLine) {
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

List<MathExercise> _placeValue3() {
  const nums = [347, 582, 916, 274, 638, 805, 491, 760, 1000, 129];
  int answerFor(int n, int i) {
    if (i % 3 == 0) return n ~/ 100;
    if (i % 3 == 1) return (n ~/ 100) % 10;
    return (n ~/ 10) % 10;
  }

  List<String> stepsFor(int n, int i) {
    if (i % 3 == 0) {
      return [
        'Count the full groups of 100 in $n.',
        '$n has ${n ~/ 100} full groups of 100 and ${n % 100} left over.',
        'There are ${n ~/ 100} hundreds in $n.',
      ];
    }
    if (i % 3 == 1) {
      return [
        'Read the places from the right: ones, tens, then hundreds.',
        'The digit in the hundreds place of $n is ${(n ~/ 100) % 10}.',
      ];
    }
    return [
      'Read the places from the right: ones, then tens, then hundreds.',
      'The digit in the tens place of $n is ${(n ~/ 10) % 10}.',
    ];
  }

  return [
    for (var i = 0; i < nums.length; i++)
      drill(
        id: 'g3pv${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question: i % 3 == 0
            ? 'How many hundreds are in ${nums[i]}?'
            : i % 3 == 1
                ? 'What is the hundreds digit in ${nums[i]}?'
                : 'What is the tens digit in ${nums[i]}?',
        answerValue: answerFor(nums[i], i).toDouble(),
        options: numOptions(
          answerFor(nums[i], i).toDouble(),
          [1, -1, 2, 10],
          'g3pv${i + 1}',
        ),
        steps: stepsFor(nums[i], i),
        hint: 'Think about hundreds, tens, and ones.',
      ),
  ];
}

List<MathExercise> _add1000() {
  const pairs = [
    (456, 278),
    (637, 295),
    (384, 467),
    (729, 186),
    (548, 379),
    (865, 128),
    (297, 586),
    (473, 359),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3add${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question: 'What is ${pairs[i].$1} + ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 + pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 + pairs[i].$2).toDouble(),
          [10, -10, 100, -100, 1],
          'g3add${i + 1}',
        ),
        steps: _addSteps3(pairs[i].$1, pairs[i].$2),
        hint: 'Add the parts of the second number one at a time.',
      ),
  ];
}

List<MathExercise> _sub1000() {
  const pairs = [
    (825, 367),
    (704, 258),
    (932, 476),
    (650, 284),
    (817, 539),
    (963, 378),
    (540, 196),
    (786, 459),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3sub${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question: 'What is ${pairs[i].$1} $minus ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 - pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 - pairs[i].$2).toDouble(),
          [10, -10, 100, -100, 1],
          'g3sub${i + 1}',
        ),
        steps: _subSteps3(pairs[i].$1, pairs[i].$2),
        hint: 'Take away the parts of the second number one at a time.',
      ),
  ];
}

List<MathExercise> _mult7() {
  const pairs = [
    (3, 4),
    (5, 6),
    (7, 3),
    (4, 6),
    (6, 6),
    (7, 5),
    (3, 7),
    (6, 4),
    (5, 5),
    (7, 7),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3mul${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question: 'What is ${pairs[i].$1} × ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 * pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 * pairs[i].$2).toDouble(),
          [7, -7, 10, -10, 1],
          'g3mul${i + 1}',
        ),
        steps: [
          '${pairs[i].$1} × ${pairs[i].$2} means ${pairs[i].$1} groups of ${pairs[i].$2}.',
          'Count by ${pairs[i].$2}s: ${List.generate(pairs[i].$1, (n) => pairs[i].$2 * (n + 1)).join(', ')}.',
          '${pairs[i].$1} × ${pairs[i].$2} = ${pairs[i].$1 * pairs[i].$2}.',
        ],
        hint: 'Count by the second number.',
      ),
  ];
}

List<MathExercise> _divFacts3() {
  const pairs = [
    (3, 5),
    (4, 6),
    (5, 4),
    (6, 3),
    (7, 4),
    (4, 8),
    (6, 6),
    (5, 7),
    (3, 9),
    (7, 6),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3div${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'What is ${pairs[i].$1 * pairs[i].$2} ÷ ${pairs[i].$1}?',
        answerValue: pairs[i].$2.toDouble(),
        options: numOptions(
          pairs[i].$2.toDouble(),
          [1, -1, 2, -2, 10],
          'g3div${i + 1}',
        ),
        steps: [
          'Division undoes multiplication.',
          'Ask: ${pairs[i].$1} times what equals ${pairs[i].$1 * pairs[i].$2}?',
          '${pairs[i].$1} × ${pairs[i].$2} = ${pairs[i].$1 * pairs[i].$2}, so ${pairs[i].$1 * pairs[i].$2} ÷ ${pairs[i].$1} = ${pairs[i].$2}.',
        ],
        hint: 'Think of the matching multiplication fact.',
      ),
  ];
}

List<MathExercise> _fractionsSet() {
  const items = [
    (3, 12, 'marbles', 'red', ['1/3', '3/10', '1/12']),
    (2, 8, 'counters', 'blue', ['1/2', '2/10', '1/8']),
    (4, 12, 'buttons', 'green', ['1/4', '4/10', '1/12']),
    (2, 6, 'crayons', 'yellow', ['1/2', '2/8', '1/6']),
    (3, 6, 'beads', 'purple', ['1/3', '3/8', '1/6']),
    (5, 10, 'stickers', 'orange', ['1/5', '5/12', '1/10']),
    (3, 8, 'blocks', 'black', ['1/3', '3/10', '1/2']),
    (4, 8, 'pens', 'red', ['3/8', '4/10', '1/8']),
    (6, 8, 'cups', 'blue', ['1/2', '6/10', '1/4']),
    (2, 4, 'hats', 'green', ['1/4', '3/4', '2/3']),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g3frs${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are ${items[i].$2} ${items[i].$3}. ${items[i].$1} of them are ${items[i].$4}. What fraction of the ${items[i].$3} are ${items[i].$4}?',
        answerValue: items[i].$1 / items[i].$2,
        answerText: fracStr(items[i].$1, items[i].$2),
        options: strOptions(
          fracStr(items[i].$1, items[i].$2),
          items[i].$5,
          'g3frs${i + 1}',
        ),
        steps: _fracSteps3(
          items[i].$1,
          items[i].$2,
          '${fracStr(items[i].$1, items[i].$2)} of the ${items[i].$3} are ${items[i].$4}.',
        ),
        hint: 'The bottom number is the whole set.',
      ),
  ];
}

List<MathExercise> _fractionsWhole3() {
  const items = [
    (1, 8, 'pizza', ['1/4', '1/2', '7/8']),
    (3, 8, 'cake', ['1/3', '1/2', '5/8']),
    (5, 8, 'pie', ['1/2', '3/4', '3/8']),
    (7, 8, 'melon', ['1/2', '3/4', '1/8']),
    (2, 8, 'sandwich', ['1/2', '3/8', '2/10']),
    (4, 8, 'apple', ['1/4', '3/4', '4/10']),
    (6, 8, 'orange', ['1/2', '6/10', '1/4']),
    (1, 4, 'loaf', ['1/2', '1/3', '3/4']),
    (3, 4, 'tart', ['1/2', '3/8', '1/4']),
    (2, 3, 'quiche', ['1/3', '1', '2/5']),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g3frw${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            '${items[i].$3 == 'apple' || items[i].$3 == 'orange' ? 'An' : 'A'} ${items[i].$3} is cut into ${items[i].$2} equal parts. Ana eats ${items[i].$1} ${items[i].$1 == 1 ? 'part' : 'parts'}. What fraction of the ${items[i].$3} does Ana eat?',
        answerValue: items[i].$1 / items[i].$2,
        answerText: fracStr(items[i].$1, items[i].$2),
        options: strOptions(
          fracStr(items[i].$1, items[i].$2),
          items[i].$4,
          'g3frw${i + 1}',
        ),
        steps: _fracSteps3(
          items[i].$1,
          items[i].$2,
          'Ana eats ${fracStr(items[i].$1, items[i].$2)} of the ${items[i].$3}.',
        ),
        hint: 'The bottom number is all the equal parts.',
      ),
  ];
}

List<MathExercise> _patterns3() {
  const items = [
    (6, 'add', 7),
    (45, 'add', 15),
    (120, 'add', 25),
    (96, 'sub', 8),
    (80, 'sub', 10),
    (7, 'mult', 2),
    (3, 'mult', 3),
    (150, 'sub', 25),
  ];
  int term(int start, String kind, int amount, int k) {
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

  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g3pat${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'What comes next in this pattern? ${List.generate(4, (k) => term(items[i].$1, items[i].$2, items[i].$3, k)).join(', ')}, ...',
        answerValue:
            term(items[i].$1, items[i].$2, items[i].$3, 4).toDouble(),
        options: numOptions(
          term(items[i].$1, items[i].$2, items[i].$3, 4).toDouble(),
          [5, -5, 10, -10, 1],
          'g3pat${i + 1}',
        ),
        steps: [
          items[i].$2 == 'add'
              ? 'Each number grows by ${items[i].$3}.'
              : items[i].$2 == 'sub'
                  ? 'Each number goes down by ${items[i].$3}.'
                  : 'Each number is multiplied by ${items[i].$3}.',
          items[i].$2 == 'add'
              ? '${term(items[i].$1, items[i].$2, items[i].$3, 3)} + ${items[i].$3} = ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.'
              : items[i].$2 == 'sub'
                  ? '${term(items[i].$1, items[i].$2, items[i].$3, 3)} $minus ${items[i].$3} = ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.'
                  : '${term(items[i].$1, items[i].$2, items[i].$3, 3)} × ${items[i].$3} = ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.',
          'The next number is ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.',
        ],
        hint: 'Find the rule that links each number to the next.',
      ),
  ];
}

List<MathExercise> _equations3() {
  const addItems = [(27, 48), (36, 29), (54, 38)];
  const subItems = [(35, 72), (48, 91), (26, 64)];
  const multItems = [(4, 6), (6, 5), (7, 3)];
  const divItems = [(3, 8), (5, 6), (4, 9)];
  return [
    for (var i = 0; i < addItems.length; i++)
      drill(
        id: 'g3eq${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Solve for x. x + ${addItems[i].$1} = ${addItems[i].$1 + addItems[i].$2}',
        answerValue: addItems[i].$2.toDouble(),
        options: numOptions(
          addItems[i].$2.toDouble(),
          [1, -1, 10, -10],
          'g3eq${i + 1}',
        ),
        steps: [
          'Undo the addition. Subtract ${addItems[i].$1} from both sides.',
          'x = ${addItems[i].$1 + addItems[i].$2} $minus ${addItems[i].$1}.',
          'x = ${addItems[i].$2}.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    for (var i = 0; i < subItems.length; i++)
      drill(
        id: 'g3eq${i + 4}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Solve for x. x $minus ${subItems[i].$1} = ${subItems[i].$2 - subItems[i].$1}',
        answerValue: subItems[i].$2.toDouble(),
        options: numOptions(
          subItems[i].$2.toDouble(),
          [1, -1, 10, -10],
          'g3eq${i + 4}',
        ),
        steps: [
          'Undo the subtraction. Add ${subItems[i].$1} to both sides.',
          'x = ${subItems[i].$2 - subItems[i].$1} + ${subItems[i].$1}.',
          'x = ${subItems[i].$2}.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    for (var i = 0; i < multItems.length; i++)
      drill(
        id: 'g3eq${i + 7}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Solve for x. ${multItems[i].$1} × x = ${multItems[i].$1 * multItems[i].$2}',
        answerValue: multItems[i].$2.toDouble(),
        options: numOptions(
          multItems[i].$2.toDouble(),
          [1, -1, 2, -2],
          'g3eq${i + 7}',
        ),
        steps: [
          'Undo the multiplication. Divide both sides by ${multItems[i].$1}.',
          'x = ${multItems[i].$1 * multItems[i].$2} ÷ ${multItems[i].$1}.',
          'x = ${multItems[i].$2}.',
        ],
        hint: 'Do the opposite operation to both sides.',
      ),
    for (var i = 0; i < divItems.length; i++)
      drill(
        id: 'g3eq${i + 10}',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'Solve for x. x ÷ ${divItems[i].$1} = ${divItems[i].$2}',
        answerValue: (divItems[i].$1 * divItems[i].$2).toDouble(),
        options: numOptions(
          (divItems[i].$1 * divItems[i].$2).toDouble(),
          [1, -1, 10, -10],
          'g3eq${i + 10}',
        ),
        steps: [
          'Undo the division. Multiply both sides by ${divItems[i].$1}.',
          'x = ${divItems[i].$2} × ${divItems[i].$1}.',
          'x = ${divItems[i].$1 * divItems[i].$2}.',
        ],
        hint: 'Do the opposite operation to both sides.',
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
        grade: GradeLevel.three,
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

List<MathExercise> _probabilityExp() {
  const items = [
    (
      'A bag has 2 red marbles and 4 blue marbles. What is the probability of picking a red marble?',
      2,
      6,
      ['1/2', '2/8', '1/6'],
    ),
    (
      'A spinner has 4 equal parts and 1 part is blue. What is the probability of landing on blue?',
      1,
      4,
      ['1/2', '1/3', '3/4'],
    ),
    (
      'A coin is flipped. What is the probability of landing on heads?',
      1,
      2,
      ['1/4', '1', '1/3'],
    ),
    (
      'A number cube numbered 1 to 6 is rolled. What is the probability of rolling a 3?',
      1,
      6,
      ['1/2', '1/3', '5/6'],
    ),
    (
      'A bag has 3 green balls and 5 yellow balls. What is the probability of picking a green ball?',
      3,
      8,
      ['1/3', '3/10', '1/2'],
    ),
    (
      'A spinner has 8 equal parts and 2 parts are shaded. What is the probability of landing on a shaded part?',
      2,
      8,
      ['1/2', '2/6', '1/8'],
    ),
    (
      'A box has 4 pens and 8 pencils. One item is picked without looking. What is the probability of picking a pen?',
      4,
      12,
      ['1/4', '4/10', '1/12'],
    ),
    (
      'A number cube numbered 1 to 6 is rolled. What is the probability of rolling an even number?',
      3,
      6,
      ['1/3', '3/8', '1/6'],
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g3prb${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        question: items[i].$1,
        answerValue: items[i].$2 / items[i].$3,
        answerText: fracStr(items[i].$2, items[i].$3),
        options: strOptions(
          fracStr(items[i].$2, items[i].$3),
          items[i].$4,
          'g3prb${i + 1}',
        ),
        steps: _fracSteps3(
          items[i].$2,
          items[i].$3,
          'The probability is ${fracStr(items[i].$2, items[i].$3)}.',
        ),
        hint: 'Count the ways it can happen, then count all outcomes.',
      ),
  ];
}

List<MathExercise> _area() {
  const pairs = [
    (4, 6),
    (5, 7),
    (3, 8),
    (6, 6),
    (7, 4),
    (8, 5),
    (4, 9),
    (6, 7),
    (9, 3),
    (5, 5),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3area${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'A rectangle is covered with square tiles. It has ${pairs[i].$1} rows with ${pairs[i].$2} tiles in each row. How many tiles cover the rectangle?',
        answerValue: (pairs[i].$1 * pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 * pairs[i].$2).toDouble(),
          [5, -5, 10, -10, 1],
          'g3area${i + 1}',
        ),
        steps: [
          'Each row has ${pairs[i].$2} tiles and there are ${pairs[i].$1} rows.',
          'Multiply: ${pairs[i].$1} × ${pairs[i].$2} = ${pairs[i].$1 * pairs[i].$2}.',
          'The rectangle is covered by ${pairs[i].$1 * pairs[i].$2} tiles.',
        ],
        hint: 'Multiply the rows by the tiles in each row.',
      ),
  ];
}

List<MathExercise> _perimeter() {
  const pairs = [
    (5, 3),
    (7, 4),
    (6, 6),
    (9, 5),
    (8, 3),
    (10, 6),
    (4, 7),
    (12, 5),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3per${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A rectangle is ${pairs[i].$1} cm long and ${pairs[i].$2} cm wide. What is its perimeter, in centimetres?',
        answerValue: (2 * pairs[i].$1 + 2 * pairs[i].$2).toDouble(),
        options: numOptions(
          (2 * pairs[i].$1 + 2 * pairs[i].$2).toDouble(),
          [2, -2, 5, -5, 10],
          'g3per${i + 1}',
        ),
        steps: [
          'Perimeter is the distance around the shape. Add all four sides.',
          '${pairs[i].$1} + ${pairs[i].$2} + ${pairs[i].$1} + ${pairs[i].$2} = ${2 * pairs[i].$1 + 2 * pairs[i].$2}.',
          'The perimeter is ${2 * pairs[i].$1 + 2 * pairs[i].$2} cm.',
        ],
        hint: 'Add the length and width twice each.',
      ),
  ];
}

List<MathExercise> _mass() {
  const kilos = [2, 3, 5, 7];
  const grams = [2000, 4000, 6000, 9000];
  const addPairs = [(450, 300), (625, 250), (380, 420)];
  return [
    for (var i = 0; i < kilos.length; i++)
      drill(
        id: 'g3mas${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question: 'How many grams are in ${kilos[i]} kilograms?',
        answerValue: (kilos[i] * 1000).toDouble(),
        options: numOptions(
          (kilos[i] * 1000).toDouble(),
          [1000, -1000, 100, -100],
          'g3mas${i + 1}',
        ),
        steps: [
          'One kilogram is 1000 grams.',
          '${kilos[i]} × 1000 = ${kilos[i] * 1000}.',
          'There are ${kilos[i] * 1000} grams in ${kilos[i]} kilograms.',
        ],
        hint: 'Multiply by 1000 to change kilograms into grams.',
      ),
    for (var i = 0; i < grams.length; i++)
      drill(
        id: 'g3mas${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question: 'How many kilograms are in ${grams[i]} grams?',
        answerValue: (grams[i] ~/ 1000).toDouble(),
        options: numOptions(
          (grams[i] ~/ 1000).toDouble(),
          [1, -1, 2, 10],
          'g3mas${i + 5}',
        ),
        steps: [
          'One kilogram is 1000 grams, so group the grams into thousands.',
          '${grams[i]} ÷ 1000 = ${grams[i] ~/ 1000}.',
          'There are ${grams[i] ~/ 1000} kilograms in ${grams[i]} grams.',
        ],
        hint: 'Every 1000 grams make 1 kilogram.',
      ),
    for (var i = 0; i < addPairs.length; i++)
      drill(
        id: 'g3mas${i + 9}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'A bag has a mass of ${addPairs[i].$1} grams and another bag has a mass of ${addPairs[i].$2} grams. What is the total mass, in grams?',
        answerValue: (addPairs[i].$1 + addPairs[i].$2).toDouble(),
        options: numOptions(
          (addPairs[i].$1 + addPairs[i].$2).toDouble(),
          [50, -50, 100, -100],
          'g3mas${i + 9}',
        ),
        steps: [
          'Add the two masses.',
          '${addPairs[i].$1} + ${addPairs[i].$2} = ${addPairs[i].$1 + addPairs[i].$2}.',
          'The total mass is ${addPairs[i].$1 + addPairs[i].$2} grams.',
        ],
        hint: 'Add the masses together.',
      ),
  ];
}

List<MathExercise> _capacity() {
  const litres = [2, 3, 4, 6];
  const millilitres = [3000, 5000, 2000, 8000];
  const addPairs = [(12, 9), (15, 7), (23, 18)];
  return [
    for (var i = 0; i < litres.length; i++)
      drill(
        id: 'g3cap${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question: 'How many millilitres are in ${litres[i]} litres?',
        answerValue: (litres[i] * 1000).toDouble(),
        options: numOptions(
          (litres[i] * 1000).toDouble(),
          [1000, -1000, 100, -100],
          'g3cap${i + 1}',
        ),
        steps: [
          'One litre is 1000 millilitres.',
          '${litres[i]} × 1000 = ${litres[i] * 1000}.',
          'There are ${litres[i] * 1000} millilitres in ${litres[i]} litres.',
        ],
        hint: 'Multiply by 1000 to change litres into millilitres.',
      ),
    for (var i = 0; i < millilitres.length; i++)
      drill(
        id: 'g3cap${i + 5}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'How many litres are in ${millilitres[i]} millilitres?',
        answerValue: (millilitres[i] ~/ 1000).toDouble(),
        options: numOptions(
          (millilitres[i] ~/ 1000).toDouble(),
          [1, -1, 2, 10],
          'g3cap${i + 5}',
        ),
        steps: [
          'One litre is 1000 millilitres, so group the millilitres into thousands.',
          '${millilitres[i]} ÷ 1000 = ${millilitres[i] ~/ 1000}.',
          'There are ${millilitres[i] ~/ 1000} litres in ${millilitres[i]} millilitres.',
        ],
        hint: 'Every 1000 millilitres make 1 litre.',
      ),
    for (var i = 0; i < addPairs.length; i++)
      drill(
        id: 'g3cap${i + 9}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'One tank holds ${addPairs[i].$1} litres of water and another tank holds ${addPairs[i].$2} litres. How many litres do the tanks hold in all?',
        answerValue: (addPairs[i].$1 + addPairs[i].$2).toDouble(),
        options: numOptions(
          (addPairs[i].$1 + addPairs[i].$2).toDouble(),
          [1, -1, 5, -5],
          'g3cap${i + 9}',
        ),
        steps: [
          'Add the two amounts.',
          '${addPairs[i].$1} + ${addPairs[i].$2} = ${addPairs[i].$1 + addPairs[i].$2}.',
          'The tanks hold ${addPairs[i].$1 + addPairs[i].$2} litres in all.',
        ],
        hint: 'Add the amounts together.',
      ),
  ];
}

List<MathExercise> _addMoney3() {
  const pairs = [
    (125, 75),
    (240, 160),
    (315, 285),
    (450, 275),
    (199, 301),
    (525, 150),
    (680, 220),
    (135, 465),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g3mon${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'A book costs ${_money(pairs[i].$1)} and a game costs ${_money(pairs[i].$2)}. What is the total cost in dollars?',
        answerValue: (pairs[i].$1 + pairs[i].$2) / 100,
        options: numOptions(
          (pairs[i].$1 + pairs[i].$2) / 100,
          [1, -1, 0.25, -0.25],
          'g3mon${i + 1}',
        ),
        steps: [
          'Work in cents: ${pairs[i].$1} cents + ${pairs[i].$2} cents = ${pairs[i].$1 + pairs[i].$2} cents.',
          '${pairs[i].$1 + pairs[i].$2} cents is ${_money(pairs[i].$1 + pairs[i].$2)}.',
          'The total cost is ${_money(pairs[i].$1 + pairs[i].$2)}.',
        ],
        hint: 'Add the cents first, then write the total in dollars.',
      ),
  ];
}

List<MathExercise> _budgets() {
  const spend = [
    ('Maya', 50, 'book', 18, 'game', 22),
    ('Liam', 80, 'jacket', 25, 'shoes', 35),
    ('Sara', 100, 'bike helmet', 42, 'snacks', 27),
    ('Emma', 65, 'puzzle', 19, 'paint set', 28),
    ('Noah', 90, 'ball', 33, 'water bottle', 41),
  ];
  const earn = [(25, 4), (30, 3), (45, 2), (20, 6)];
  return [
    for (var i = 0; i < spend.length; i++)
      drill(
        id: 'g3bud${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            '${spend[i].$1} has \$${spend[i].$2}. ${spend[i].$1} buys a ${spend[i].$3} for \$${spend[i].$4} and a ${spend[i].$5} for \$${spend[i].$6}. How many dollars does ${spend[i].$1} have left?',
        answerValue:
            (spend[i].$2 - spend[i].$4 - spend[i].$6).toDouble(),
        options: numOptions(
          (spend[i].$2 - spend[i].$4 - spend[i].$6).toDouble(),
          [5, -5, 10, -10],
          'g3bud${i + 1}',
        ),
        steps: [
          'Add what was spent: \$${spend[i].$4} + \$${spend[i].$6} = \$${spend[i].$4 + spend[i].$6}.',
          'Take that away from what ${spend[i].$1} had: \$${spend[i].$2} $minus \$${spend[i].$4 + spend[i].$6} = \$${spend[i].$2 - spend[i].$4 - spend[i].$6}.',
          '${spend[i].$1} has \$${spend[i].$2 - spend[i].$4 - spend[i].$6} left.',
        ],
        hint: 'Work out what was spent first.',
      ),
    for (var i = 0; i < earn.length; i++)
      drill(
        id: 'g3bud${i + 6}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'Ben saves \$${earn[i].$1} each week for ${earn[i].$2} weeks. How many dollars does Ben save in all?',
        answerValue: (earn[i].$1 * earn[i].$2).toDouble(),
        options: numOptions(
          (earn[i].$1 * earn[i].$2).toDouble(),
          [10, -10, 25, -25],
          'g3bud${i + 6}',
        ),
        steps: [
          'Multiply the weekly saving by the number of weeks.',
          '\$${earn[i].$1} × ${earn[i].$2} = \$${earn[i].$1 * earn[i].$2}.',
          'Ben saves \$${earn[i].$1 * earn[i].$2} in all.',
        ],
        hint: 'Equal amounts each week can be multiplied.',
      ),
  ];
}

List<MathExercise> _change3() {
  const items = [
    (5, 275),
    (10, 460),
    (20, 1275),
    (5, 130),
    (10, 835),
    (20, 1540),
    (10, 725),
    (20, 1890),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g3chg${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A snack costs ${_money(items[i].$2)}. You pay with a \$${items[i].$1} bill. How much change do you get, in dollars?',
        answerValue: (items[i].$1 * 100 - items[i].$2) / 100,
        options: numOptions(
          (items[i].$1 * 100 - items[i].$2) / 100,
          [1, -1, 0.5, -0.5],
          'g3chg${i + 1}',
        ),
        steps: [
          'Work in cents. You paid ${items[i].$1 * 100} cents and the snack costs ${items[i].$2} cents.',
          '${items[i].$1 * 100} $minus ${items[i].$2} = ${items[i].$1 * 100 - items[i].$2} cents.',
          'Your change is ${_money(items[i].$1 * 100 - items[i].$2)}.',
        ],
        hint: 'Take the cost away from what you paid.',
      ),
  ];
}

List<MathExercise> _wpMult() {
  const items = [
    ('Maya', 'stickers', 6, 7, 'packs'),
    ('Liam', 'marbles', 5, 6, 'bags'),
    ('Sofia', 'cookies', 7, 4, 'boxes'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g3wpm${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            '${items[i].$1} buys ${items[i].$3} ${items[i].$5} of ${items[i].$2} with ${items[i].$4} ${items[i].$2} in each one. How many ${items[i].$2} does ${items[i].$1} buy in all?',
        answerValue: (items[i].$3 * items[i].$4).toDouble(),
        steps: [
          'Multiply the number of ${items[i].$5} by the amount in each one.',
          '${items[i].$3} × ${items[i].$4} = ${items[i].$3 * items[i].$4}.',
          '${items[i].$1} buys ${items[i].$3 * items[i].$4} ${items[i].$2} in all.',
        ],
        hint: 'Equal groups can be multiplied.',
      ),
  ];
}

List<MathExercise> _wpDiv() {
  const items = [
    (24, 4, 'muffins', 'trays'),
    (35, 5, 'stickers', 'pages'),
    (42, 6, 'cards', 'piles'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g3wpd${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            '${items[i].$1} ${items[i].$3} are shared equally onto ${items[i].$2} ${items[i].$4}. How many ${items[i].$3} are on each one?',
        answerValue: (items[i].$1 ~/ items[i].$2).toDouble(),
        steps: [
          'Share ${items[i].$1} into ${items[i].$2} equal groups.',
          '${items[i].$1} ÷ ${items[i].$2} = ${items[i].$1 ~/ items[i].$2}.',
          'There are ${items[i].$1 ~/ items[i].$2} ${items[i].$3} on each one.',
        ],
        hint: 'Think of the matching multiplication fact.',
      ),
  ];
}

List<MathExercise> _wpAddSub() {
  const addItems = [
    ('school', 486, 357),
    ('library', 629, 248),
  ];
  const subItems = [
    ('stadium', 875, 468),
    ('fair', 742, 356),
  ];
  return [
    for (var i = 0; i < addItems.length; i++)
      wordProblem(
        id: 'g3wpa${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'A ${addItems[i].$1} collected ${addItems[i].$2} cans in the spring and ${addItems[i].$3} cans in the fall. How many cans were collected in all?',
        answerValue: (addItems[i].$2 + addItems[i].$3).toDouble(),
        steps: _addSteps3(addItems[i].$2, addItems[i].$3),
        hint: 'Add the two amounts.',
      ),
    for (var i = 0; i < subItems.length; i++)
      wordProblem(
        id: 'g3wps${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'A ${subItems[i].$1} had ${subItems[i].$2} tickets. It sold ${subItems[i].$3} tickets. How many tickets are left?',
        answerValue: (subItems[i].$2 - subItems[i].$3).toDouble(),
        steps: _subSteps3(subItems[i].$2, subItems[i].$3),
        hint: 'Take the sold tickets away from the total.',
      ),
  ];
}

List<MathExercise> _wpMoneyArea() {
  const budgetItems = [
    ('Emma', 60, 'kite', 24, 'book', 17),
    ('Ben', 75, 'game', 32, 'snack', 18),
  ];
  const areaItems = [
    (6, 5, 'garden bed'),
    (7, 4, 'patio'),
  ];
  return [
    for (var i = 0; i < budgetItems.length; i++)
      wordProblem(
        id: 'g3wpb${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            '${budgetItems[i].$1} has \$${budgetItems[i].$2}. ${budgetItems[i].$1} buys a ${budgetItems[i].$3} for \$${budgetItems[i].$4} and a ${budgetItems[i].$5} for \$${budgetItems[i].$6}. How many dollars does ${budgetItems[i].$1} have left?',
        answerValue: (budgetItems[i].$2 -
                budgetItems[i].$4 -
                budgetItems[i].$6)
            .toDouble(),
        steps: [
          'Add what was spent: \$${budgetItems[i].$4} + \$${budgetItems[i].$6} = \$${budgetItems[i].$4 + budgetItems[i].$6}.',
          'Take that away from what ${budgetItems[i].$1} had: \$${budgetItems[i].$2} $minus \$${budgetItems[i].$4 + budgetItems[i].$6} = \$${budgetItems[i].$2 - budgetItems[i].$4 - budgetItems[i].$6}.',
          '${budgetItems[i].$1} has \$${budgetItems[i].$2 - budgetItems[i].$4 - budgetItems[i].$6} left.',
        ],
        hint: 'Work out what was spent first.',
      ),
    for (var i = 0; i < areaItems.length; i++)
      wordProblem(
        id: 'g3wpt${i + 1}',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'A ${areaItems[i].$3} is covered with ${areaItems[i].$1} rows of tiles with ${areaItems[i].$2} tiles in each row. How many tiles cover the ${areaItems[i].$3}?',
        answerValue: (areaItems[i].$1 * areaItems[i].$2).toDouble(),
        steps: [
          'Multiply the rows by the tiles in each row.',
          '${areaItems[i].$1} × ${areaItems[i].$2} = ${areaItems[i].$1 * areaItems[i].$2}.',
          'The ${areaItems[i].$3} is covered by ${areaItems[i].$1 * areaItems[i].$2} tiles.',
        ],
        hint: 'Multiply the rows by the tiles in each row.',
      ),
  ];
}
