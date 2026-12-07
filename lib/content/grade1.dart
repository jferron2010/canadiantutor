// Grade 1 drills and word problems, Ontario Mathematics 2020.
// Number: counting to 50, adding and subtracting within 20,
// composing numbers, equal sharing. Algebra: repeating and
// number patterns. Data: sorting, pictographs, tally charts.
// Spatial Sense: 2D and 3D shapes, lengths, time to the hour.
// Financial Literacy: coin values and adding coins.
// Answers are computed from the operands, never typed twice.
// All user facing text avoids dashes.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade1Drills => [
      ..._countAfter(),
      ..._countBefore(),
      ..._skipCount(),
      ..._add20(),
      ..._sub20(),
      ..._compose(),
      ..._share(),
      ..._repeatPattern(),
      ..._numberPattern(),
      ..._sorting(),
      ..._chart(
        'g1pic',
        'Reading a pictograph',
        'A pictograph shows stickers collected in a week. Ana collected 6, Ben collected 4, Cara collected 9, and Dan collected 2. Each picture stands for 1 sticker.',
        'stickers',
        'collect',
        const ['Ana', 'Ben', 'Cara', 'Dan'],
        const [6, 4, 9, 2],
      ),
      ..._chart(
        'g1picb',
        'Reading a pictograph',
        'A pictograph shows books read in a week. Eve read 3, Finn read 7, Gia read 5, and Hal read 4. Each picture stands for 1 book.',
        'books',
        'read',
        const ['Eve', 'Finn', 'Gia', 'Hal'],
        const [3, 7, 5, 4],
      ),
      ..._chart(
        'g1tal',
        'Reading a tally chart',
        'A tally chart shows birds seen at the park. Ivy saw 8, Jay saw 3, Kim saw 6, and Lou saw 5.',
        'birds',
        'see',
        const ['Ivy', 'Jay', 'Kim', 'Lou'],
        const [8, 3, 6, 5],
      ),
      ..._chart(
        'g1talb',
        'Reading a tally chart',
        'A tally chart shows cars counted on a street. Mia counted 4, Ned counted 9, Ola counted 7, and Pam counted 2.',
        'cars',
        'count',
        const ['Mia', 'Ned', 'Ola', 'Pam'],
        const [4, 9, 7, 2],
      ),
      ..._shapes2d(),
      ..._shapes3d(),
      ..._sides(),
      ..._lengths(),
      ..._timeHour(),
      ..._coinValues(),
      ..._addCoins(),
    ];

List<MathExercise> get grade1WordProblems => [
      ..._wpAdd(),
      ..._wpSub(),
      ..._wpShare(),
      ..._wpCoins(),
    ];

const Set<String> grade1McTopics = {
  '1|Repeating patterns',
  '1|Sorting and counting',
  '1|Reading a pictograph',
  '1|Reading a tally chart',
  '1|Naming 2D shapes',
  '1|Naming 3D shapes',
  '1|Comparing lengths',
  '1|Time to the hour',
};

List<MathExercise> _countAfter() {
  const starts = [3, 9, 14, 18, 23, 27, 34, 39, 44, 47];
  return [
    for (var i = 0; i < starts.length; i++)
      drill(
        id: 'g1cnt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question: 'What number comes right after ${starts[i]}?',
        answerValue: (starts[i] + 1).toDouble(),
        options: numOptions(
          (starts[i] + 1).toDouble(),
          [1, -1, 2, 10],
          'g1cnt${i + 1}',
        ),
        steps: [
          'Count up by 1 from ${starts[i]}.',
          'After ${starts[i]} comes ${starts[i] + 1}.',
          'The number after ${starts[i]} is ${starts[i] + 1}.',
        ],
        hint: 'Say the counting numbers in order.',
      ),
  ];
}

List<MathExercise> _countBefore() {
  const starts = [8, 11, 15, 19, 20, 26, 31, 38, 44, 50];
  return [
    for (var i = 0; i < starts.length; i++)
      drill(
        id: 'g1cbk${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question: 'What number comes right before ${starts[i]}?',
        answerValue: (starts[i] - 1).toDouble(),
        options: numOptions(
          (starts[i] - 1).toDouble(),
          [1, -1, 2, -2],
          'g1cbk${i + 1}',
        ),
        steps: [
          'Count back by 1 from ${starts[i]}.',
          'Before ${starts[i]} comes ${starts[i] - 1}.',
          'The number before ${starts[i]} is ${starts[i] - 1}.',
        ],
        hint: 'Count backwards from the number.',
      ),
  ];
}

List<MathExercise> _skipCount() {
  const items = [
    (2, 2),
    (5, 5),
    (10, 10),
    (4, 2),
    (15, 5),
    (20, 10),
    (6, 2),
    (25, 5),
    (30, 10),
    (12, 2),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1skp${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Count by ${items[i].$2}s. What comes next? ${items[i].$1}, ${items[i].$1 + items[i].$2}, ${items[i].$1 + 2 * items[i].$2}, ...',
        answerValue: (items[i].$1 + 3 * items[i].$2).toDouble(),
        options: numOptions(
          (items[i].$1 + 3 * items[i].$2).toDouble(),
          [items[i].$2.toDouble(), (-items[i].$2).toDouble(), 1, -1],
          'g1skp${i + 1}',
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

List<MathExercise> _add20() {
  const pairs = [
    (5, 3),
    (7, 4),
    (9, 6),
    (8, 5),
    (12, 3),
    (6, 7),
    (11, 5),
    (9, 9),
    (14, 4),
    (7, 8),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g1add${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question: 'What is ${pairs[i].$1} + ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 + pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 + pairs[i].$2).toDouble(),
          [1, -1, 2, -2],
          'g1add${i + 1}',
        ),
        steps: [
          'Start at ${pairs[i].$1} and count on ${pairs[i].$2} more.',
          'Counting on: ${List.generate(pairs[i].$2, (n) => pairs[i].$1 + n + 1).join(', ')}.',
          '${pairs[i].$1} + ${pairs[i].$2} = ${pairs[i].$1 + pairs[i].$2}.',
        ],
        hint: 'Start at the bigger number and count on.',
      ),
  ];
}

List<MathExercise> _sub20() {
  const pairs = [
    (9, 4),
    (12, 5),
    (15, 6),
    (18, 7),
    (11, 3),
    (14, 8),
    (20, 9),
    (13, 5),
    (16, 7),
    (10, 6),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g1sub${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question: 'What is ${pairs[i].$1} $minus ${pairs[i].$2}?',
        answerValue: (pairs[i].$1 - pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 - pairs[i].$2).toDouble(),
          [1, -1, 2, -2],
          'g1sub${i + 1}',
        ),
        steps: [
          'Start at ${pairs[i].$1} and count back ${pairs[i].$2}.',
          'Counting back: ${List.generate(pairs[i].$2, (n) => pairs[i].$1 - n - 1).join(', ')}.',
          '${pairs[i].$1} $minus ${pairs[i].$2} = ${pairs[i].$1 - pairs[i].$2}.',
        ],
        hint: 'Count back from the first number.',
      ),
  ];
}

List<MathExercise> _compose() {
  const pairs = [
    (10, 6),
    (12, 5),
    (15, 7),
    (18, 9),
    (11, 4),
    (14, 6),
    (20, 8),
    (13, 5),
    (16, 9),
    (17, 8),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g1cmp${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'What number makes this true? ${pairs[i].$2} + ? = ${pairs[i].$1}',
        answerValue: (pairs[i].$1 - pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 - pairs[i].$2).toDouble(),
          [1, -1, 2, -2],
          'g1cmp${i + 1}',
        ),
        steps: [
          'Take the part you know away from the whole: ${pairs[i].$1} $minus ${pairs[i].$2} = ${pairs[i].$1 - pairs[i].$2}.',
          'Check: ${pairs[i].$2} + ${pairs[i].$1 - pairs[i].$2} = ${pairs[i].$1}.',
          'The missing number is ${pairs[i].$1 - pairs[i].$2}.',
        ],
        hint: 'The two parts make the whole number.',
      ),
  ];
}

List<MathExercise> _share() {
  const pairs = [
    (6, 2),
    (8, 2),
    (9, 3),
    (12, 3),
    (10, 2),
    (12, 2),
    (15, 3),
    (8, 4),
    (20, 4),
    (16, 4),
  ];
  return [
    for (var i = 0; i < pairs.length; i++)
      drill(
        id: 'g1shr${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            '${pairs[i].$1} cookies are shared equally among ${pairs[i].$2} friends. How many cookies does each friend get?',
        answerValue: (pairs[i].$1 ~/ pairs[i].$2).toDouble(),
        options: numOptions(
          (pairs[i].$1 ~/ pairs[i].$2).toDouble(),
          [1, -1, 2, -2],
          'g1shr${i + 1}',
        ),
        steps: [
          'Give 1 cookie to each friend, again and again, until all ${pairs[i].$1} cookies are gone.',
          'Each friend ends up with the same number: ${pairs[i].$1} ÷ ${pairs[i].$2} = ${pairs[i].$1 ~/ pairs[i].$2}.',
          'Each friend gets ${pairs[i].$1 ~/ pairs[i].$2} cookies.',
        ],
        hint: 'Sharing equally means every group is the same size.',
      ),
  ];
}

List<MathExercise> _repeatPattern() {
  const items = [
    (
      'red, blue, red, blue, red',
      'blue',
      ['red', 'green', 'yellow'],
      'The colours take turns: red, then blue.',
    ),
    (
      'circle, square, circle, square, circle',
      'square',
      ['circle', 'triangle', 'star'],
      'The shapes take turns: circle, then square.',
    ),
    (
      'cat, dog, cat, dog, cat',
      'dog',
      ['cat', 'bird', 'fish'],
      'The animals take turns: cat, then dog.',
    ),
    (
      'up, down, up, down, up',
      'down',
      ['up', 'left', 'right'],
      'The words take turns: up, then down.',
    ),
    (
      'sun, moon, sun, moon, sun',
      'moon',
      ['sun', 'star', 'cloud'],
      'The pictures take turns: sun, then moon.',
    ),
    (
      'clap, stomp, clap, stomp, clap',
      'stomp',
      ['clap', 'jump', 'spin'],
      'The actions take turns: clap, then stomp.',
    ),
    (
      'apple, apple, banana, apple, apple',
      'banana',
      ['apple', 'orange', 'grape'],
      'Two apples come before each banana.',
    ),
    (
      'big, small, small, big, small',
      'small',
      ['big', 'tall', 'short'],
      'After each big come two smalls.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1pat${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question: 'What comes next in this pattern? ${items[i].$1}, ...',
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g1pat${i + 1}'),
        steps: [
          items[i].$4,
          'Keep the pattern going in the same order.',
          'The next one is ${items[i].$2}.',
        ],
        hint: 'Look for the part that repeats.',
      ),
  ];
}

List<MathExercise> _numberPattern() {
  const items = [
    (4, 2, false),
    (10, 5, false),
    (7, 3, false),
    (20, 2, true),
    (35, 5, true),
    (12, 3, true),
    (30, 10, false),
    (48, 10, true),
  ];
  int term(int start, int change, bool down, int k) =>
      down ? start - change * k : start + change * k;
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1npt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'What comes next in this pattern? ${List.generate(4, (k) => term(items[i].$1, items[i].$2, items[i].$3, k)).join(', ')}, ...',
        answerValue:
            term(items[i].$1, items[i].$2, items[i].$3, 4).toDouble(),
        options: numOptions(
          term(items[i].$1, items[i].$2, items[i].$3, 4).toDouble(),
          [1, -1, 2, -2],
          'g1npt${i + 1}',
        ),
        steps: [
          items[i].$3
              ? 'Each number goes down by ${items[i].$2}.'
              : 'Each number goes up by ${items[i].$2}.',
          items[i].$3
              ? '${term(items[i].$1, items[i].$2, items[i].$3, 3)} $minus ${items[i].$2} = ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.'
              : '${term(items[i].$1, items[i].$2, items[i].$3, 3)} + ${items[i].$2} = ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.',
          'The next number is ${term(items[i].$1, items[i].$2, items[i].$3, 4)}.',
        ],
        hint: 'Find how much the numbers change by.',
      ),
  ];
}

List<MathExercise> _sorting() {
  const items = [
    ('dogs', 7, 'cats', 4, 'birds'),
    ('apples', 5, 'oranges', 9, 'pears'),
    ('cars', 8, 'trucks', 3, 'buses'),
    ('roses', 10, 'tulips', 6, 'daisies'),
    ('boys', 9, 'girls', 12, 'teachers'),
    ('frogs', 6, 'ducks', 11, 'fish'),
    ('red pens', 13, 'blue pens', 8, 'green pens'),
    ('cups', 4, 'plates', 7, 'bowls'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1srt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'A class sorted and counted objects. There are ${items[i].$2} ${items[i].$1} and ${items[i].$4} ${items[i].$3}. Which group is bigger?',
        answerValue: 0,
        answerText: items[i].$2 > items[i].$4 ? items[i].$1 : items[i].$3,
        options: strOptions(
          items[i].$2 > items[i].$4 ? items[i].$1 : items[i].$3,
          [
            items[i].$2 > items[i].$4 ? items[i].$3 : items[i].$1,
            items[i].$5,
            'the groups are equal',
          ],
          'g1srt${i + 1}',
        ),
        steps: [
          'Compare the two counts: ${items[i].$2} and ${items[i].$4}.',
          '${items[i].$2 > items[i].$4 ? items[i].$2 : items[i].$4} is more than ${items[i].$2 > items[i].$4 ? items[i].$4 : items[i].$2}.',
          'The bigger group is ${items[i].$2 > items[i].$4 ? items[i].$1 : items[i].$3}.',
        ],
        hint: 'The group with the bigger count is bigger.',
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
        grade: GradeLevel.one,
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

List<MathExercise> _shapes2d() {
  const items = [
    (
      'Which shape has 3 sides and 3 corners?',
      'triangle',
      ['square', 'circle', 'oval'],
      'A triangle has 3 sides and 3 corners.',
    ),
    (
      'Which shape has 4 equal sides and 4 corners?',
      'square',
      ['rectangle', 'triangle', 'circle'],
      'A square has 4 equal sides.',
    ),
    (
      'Which shape has 2 long sides and 2 short sides?',
      'rectangle',
      ['square', 'oval', 'pentagon'],
      'A rectangle has 2 long sides and 2 short sides.',
    ),
    (
      'Which shape is round and has no corners?',
      'circle',
      ['oval', 'triangle', 'hexagon'],
      'A circle is round with no straight sides.',
    ),
    (
      'Which shape has 5 sides and 5 corners?',
      'pentagon',
      ['hexagon', 'square', 'triangle'],
      'A pentagon has 5 sides.',
    ),
    (
      'Which shape has 6 sides and 6 corners?',
      'hexagon',
      ['pentagon', 'octagon', 'square'],
      'A hexagon has 6 sides.',
    ),
    (
      'Which shape looks like a stretched circle?',
      'oval',
      ['circle', 'diamond', 'rectangle'],
      'An oval is like a circle stretched out.',
    ),
    (
      'Which shape has 4 sides and looks like a tilted square?',
      'diamond',
      ['triangle', 'oval', 'circle'],
      'A diamond has 4 sides.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1sh2${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g1sh2${i + 1}'),
        steps: [
          'Think about the clues in the question.',
          items[i].$4,
          'The shape is ${items[i].$2}.',
        ],
        hint: 'Count the sides in your head.',
      ),
  ];
}

List<MathExercise> _shapes3d() {
  const items = [
    (
      'Which solid has 6 square faces?',
      'cube',
      ['sphere', 'cone', 'cylinder'],
      'A cube has 6 faces, and each face is a square.',
    ),
    (
      'Which solid is round like a ball and can roll?',
      'sphere',
      ['cube', 'pyramid', 'cone'],
      'A sphere is round like a ball.',
    ),
    (
      'Which solid has a point at the top and a round bottom?',
      'cone',
      ['cylinder', 'cube', 'sphere'],
      'A cone has one point and one round flat bottom.',
    ),
    (
      'Which solid is shaped like a soup can?',
      'cylinder',
      ['cone', 'pyramid', 'cube'],
      'A cylinder has 2 round flat ends and a curved side.',
    ),
    (
      'Which solid has a square bottom and triangle sides that meet at a point?',
      'pyramid',
      ['cylinder', 'sphere', 'cone'],
      'A pyramid has triangle sides that meet at one point.',
    ),
    (
      'Which solid looks like a block with all square faces?',
      'cube',
      ['cone', 'sphere', 'cylinder'],
      'A block with all square faces is a cube.',
    ),
    (
      'Which solid has no flat faces and no corners?',
      'sphere',
      ['pyramid', 'cube', 'cylinder'],
      'A sphere is all curved, with no flat faces.',
    ),
    (
      'Which solid looks like an ice cream holder with a point at the bottom?',
      'cone',
      ['cube', 'sphere', 'pyramid'],
      'An ice cream cone is shaped like a cone.',
    ),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1sh3${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question: items[i].$1,
        answerValue: 0,
        answerText: items[i].$2,
        options: strOptions(items[i].$2, items[i].$3, 'g1sh3${i + 1}'),
        steps: [
          'Think about the clues in the question.',
          items[i].$4,
          'The solid is ${items[i].$2}.',
        ],
        hint: 'Picture the solid in your head.',
      ),
  ];
}

List<MathExercise> _sides() {
  const items = [
    ('triangle', 3),
    ('square', 4),
    ('rectangle', 4),
    ('pentagon', 5),
    ('hexagon', 6),
    ('octagon', 8),
    ('circle', 0),
    ('oval', 0),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1sid${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question:
            'How many straight sides does ${items[i].$1 == 'oval' ? 'an' : 'a'} ${items[i].$1} have?',
        answerValue: items[i].$2.toDouble(),
        options: numOptions(
          items[i].$2.toDouble(),
          [1, -1, 2, -2],
          'g1sid${i + 1}',
        ),
        steps: [
          'Trace around ${items[i].$1 == 'oval' ? 'an' : 'a'} ${items[i].$1} and count each straight side.',
          '${items[i].$1 == 'oval' ? 'An' : 'A'} ${items[i].$1} has ${items[i].$2} straight sides.',
        ],
        hint: 'Count the straight edges only.',
      ),
  ];
}

List<MathExercise> _lengths() {
  const items = [
    ('pencil', 14, 'crayon', 9),
    ('ribbon', 22, 'string', 18),
    ('book', 25, 'notebook', 30),
    ('stick', 40, 'ruler', 30),
    ('scarf', 85, 'belt', 60),
    ('paper clip', 3, 'eraser', 5),
    ('rope', 48, 'yarn', 35),
    ('ribbon', 16, 'lace', 21),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1len${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'A ${items[i].$1} is ${items[i].$2} cm long. A ${items[i].$3} is ${items[i].$4} cm long. Which one is longer?',
        answerValue: 0,
        answerText: items[i].$2 > items[i].$4 ? items[i].$1 : items[i].$3,
        options: strOptions(
          items[i].$2 > items[i].$4 ? items[i].$1 : items[i].$3,
          [
            items[i].$2 > items[i].$4 ? items[i].$3 : items[i].$1,
            'the same length',
            'neither one',
          ],
          'g1len${i + 1}',
        ),
        steps: [
          'Compare the lengths: ${items[i].$2} cm and ${items[i].$4} cm.',
          '${items[i].$2 > items[i].$4 ? items[i].$2 : items[i].$4} cm is more than ${items[i].$2 > items[i].$4 ? items[i].$4 : items[i].$2} cm.',
          'The ${items[i].$2 > items[i].$4 ? items[i].$1 : items[i].$3} is longer.',
        ],
        hint: 'The bigger number of centimetres is longer.',
      ),
  ];
}

List<String> _timeOptions(int h) {
  return [
    '${h == 12 ? 1 : h + 1} o\'clock',
    '${h == 1 ? 12 : h - 1} o\'clock',
    '${(h + 5) % 12 == 0 ? 12 : (h + 5) % 12} o\'clock',
  ];
}

List<MathExercise> _timeHour() {
  const hours = [2, 4, 6, 8, 10, 12, 1, 3, 5, 7];
  return [
    for (var i = 0; i < hours.length; i++)
      drill(
        id: 'g1tim${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'On a clock, the short hand points to ${hours[i]} and the long hand points to 12. What time is it?',
        answerValue: hours[i].toDouble(),
        answerText: '${hours[i]} o\'clock',
        options: strOptions(
          '${hours[i]} o\'clock',
          _timeOptions(hours[i]),
          'g1tim${i + 1}',
        ),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to ${hours[i]}.',
          'The time is ${hours[i]} o\'clock.',
        ],
        hint: 'The short hand tells the hour.',
      ),
  ];
}

List<MathExercise> _coinValues() {
  const items = [
    ('nickel', 'nickels', 5, 1),
    ('dime', 'dimes', 10, 1),
    ('quarter', 'quarters', 25, 1),
    ('loonie', 'loonies', 100, 1),
    ('toonie', 'toonies', 200, 1),
    ('nickel', 'nickels', 5, 2),
    ('dime', 'dimes', 10, 3),
    ('quarter', 'quarters', 25, 2),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1cnv${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question: items[i].$4 == 1
            ? 'How many cents is one ${items[i].$1} worth?'
            : 'How many cents are ${items[i].$4} ${items[i].$2} worth?',
        answerValue: (items[i].$3 * items[i].$4).toDouble(),
        options: numOptions(
          (items[i].$3 * items[i].$4).toDouble(),
          [5, -5, 10, -10],
          'g1cnv${i + 1}',
        ),
        steps: items[i].$4 == 1
            ? [
                'One ${items[i].$1} is worth ${items[i].$3} cents.',
                'The value is ${items[i].$3} cents.',
              ]
            : [
                'One ${items[i].$1} is worth ${items[i].$3} cents.',
                '${items[i].$4} × ${items[i].$3} = ${items[i].$3 * items[i].$4}.',
                '${items[i].$4} ${items[i].$2} are worth ${items[i].$3 * items[i].$4} cents.',
              ],
        hint: 'Each coin has its own value in cents.',
      ),
  ];
}

List<MathExercise> _addCoins() {
  const items = [
    ('nickel', 5, 'dime', 10),
    ('dime', 10, 'quarter', 25),
    ('nickel', 5, 'quarter', 25),
    ('quarter', 25, 'quarter', 25),
    ('loonie', 100, 'quarter', 25),
    ('dime', 10, 'dime', 10),
    ('nickel', 5, 'nickel', 5),
    ('toonie', 200, 'loonie', 100),
    ('loonie', 100, 'dime', 10),
    ('quarter', 25, 'nickel', 5),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      drill(
        id: 'g1adc${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'You have one ${items[i].$1} and one ${items[i].$3}. How many cents do you have in all?',
        answerValue: (items[i].$2 + items[i].$4).toDouble(),
        options: numOptions(
          (items[i].$2 + items[i].$4).toDouble(),
          [5, -5, 10, -10],
          'g1adc${i + 1}',
        ),
        steps: [
          'A ${items[i].$1} is worth ${items[i].$2} cents and a ${items[i].$3} is worth ${items[i].$4} cents.',
          '${items[i].$2} + ${items[i].$4} = ${items[i].$2 + items[i].$4}.',
          'In all, you have ${items[i].$2 + items[i].$4} cents.',
        ],
        hint: 'Find the value of each coin, then add.',
      ),
  ];
}

List<MathExercise> _wpAdd() {
  const items = [
    ('Maya', 'marbles', 6, 4),
    ('Liam', 'stickers', 9, 5),
    ('Sofia', 'crayons', 7, 8),
    ('Noah', 'apples', 5, 6),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g1wpa${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            '${items[i].$1} has ${items[i].$3} ${items[i].$2}. ${items[i].$1} finds ${items[i].$4} more ${items[i].$2}. How many ${items[i].$2} does ${items[i].$1} have now?',
        answerValue: (items[i].$3 + items[i].$4).toDouble(),
        steps: [
          'Start with ${items[i].$3} ${items[i].$2}.',
          'Add the ones found: ${items[i].$3} + ${items[i].$4} = ${items[i].$3 + items[i].$4}.',
          '${items[i].$1} has ${items[i].$3 + items[i].$4} ${items[i].$2} now.',
        ],
        hint: 'Finding more means adding.',
      ),
  ];
}

List<MathExercise> _wpSub() {
  const items = [
    ('Emma', 'cookies', 12, 4),
    ('Lucas', 'books', 15, 6),
    ('Ava', 'balloons', 11, 3),
    ('Ethan', 'cards', 14, 5),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g1wps${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            '${items[i].$1} has ${items[i].$3} ${items[i].$2}. ${items[i].$1} gives ${items[i].$4} ${items[i].$2} to a friend. How many ${items[i].$2} does ${items[i].$1} have left?',
        answerValue: (items[i].$3 - items[i].$4).toDouble(),
        steps: [
          'Start with ${items[i].$3} ${items[i].$2}.',
          'Take away the ones given: ${items[i].$3} $minus ${items[i].$4} = ${items[i].$3 - items[i].$4}.',
          '${items[i].$1} has ${items[i].$3 - items[i].$4} ${items[i].$2} left.',
        ],
        hint: 'Giving some away means subtracting.',
      ),
  ];
}

List<MathExercise> _wpShare() {
  const items = [
    (6, 2, 'cookies'),
    (10, 2, 'grapes'),
    (12, 3, 'orange slices'),
    (8, 4, 'crackers'),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g1wph${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            '${items[i].$1} ${items[i].$3} are shared equally among ${items[i].$2} friends. How many ${items[i].$3} does each friend get?',
        answerValue: (items[i].$1 ~/ items[i].$2).toDouble(),
        steps: [
          'Share ${items[i].$1} into ${items[i].$2} equal groups.',
          '${items[i].$1} ÷ ${items[i].$2} = ${items[i].$1 ~/ items[i].$2}.',
          'Each friend gets ${items[i].$1 ~/ items[i].$2} ${items[i].$3}.',
        ],
        hint: 'Each group must be the same size.',
      ),
  ];
}

List<MathExercise> _wpCoins() {
  const items = [
    ('dime', 10, 'nickel', 5),
    ('quarter', 25, 'dime', 10),
  ];
  return [
    for (var i = 0; i < items.length; i++)
      wordProblem(
        id: 'g1wpc${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'A ${items[i].$1} and a ${items[i].$3} are in a piggy bank. How many cents are in the piggy bank?',
        answerValue: (items[i].$2 + items[i].$4).toDouble(),
        steps: [
          'A ${items[i].$1} is worth ${items[i].$2} cents and a ${items[i].$3} is worth ${items[i].$4} cents.',
          '${items[i].$2} + ${items[i].$4} = ${items[i].$2 + items[i].$4}.',
          'There are ${items[i].$2 + items[i].$4} cents in the piggy bank.',
        ],
        hint: 'Add the value of each coin.',
      ),
  ];
}
