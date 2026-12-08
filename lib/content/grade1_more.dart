// Extra grade 1 drills that deepen every grade 1 topic pool.
// Each topic gains new question shapes alongside the shapes the
// original grade 1 file already uses: missing value and inverse
// forms, comparison forms, ordering forms, small applied story
// forms, and error spotting forms. Answers are computed from
// the operands, never typed twice. All user facing text avoids
// dashes, matching the rest of the app.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get grade1MoreDrills => [
      ..._xCount50(),
      ..._xCountBack(),
      ..._xSkipCount(),
      ..._xAdd20(),
      ..._xSub20(),
      ..._xCompose(),
      ..._xShare(),
      ..._xRepeatPattern(),
      ..._xNumberPattern(),
      ..._xSorting(),
      ..._xChart(
        'x1pic',
        'Reading a pictograph',
        'A pictograph shows shells found at the beach. Zoe found 7, Sam found 5, Sara found 9, and Dan found 3. Each picture stands for 1 shell.',
        'shells',
        'find',
        const ['Zoe', 'Sam', 'Sara', 'Dan'],
        const [7, 5, 9, 3],
      ),
      ..._xChart(
        'x1pib',
        'Reading a pictograph',
        'A pictograph shows leaves found at the park. Ava found 8, Finn found 6, Gia found 10, and Hal found 4. Each picture stands for 1 leaf.',
        'leaves',
        'find',
        const ['Ava', 'Finn', 'Gia', 'Hal'],
        const [8, 6, 10, 4],
      ),
      ..._xChart(
        'x1tal',
        'Reading a tally chart',
        'A tally chart shows frogs seen at a pond. Ivy saw 9, Jay saw 4, Kim saw 7, and Lou saw 3.',
        'frogs',
        'see',
        const ['Ivy', 'Jay', 'Kim', 'Lou'],
        const [9, 4, 7, 3],
      ),
      ..._xChart(
        'x1tab',
        'Reading a tally chart',
        'A tally chart shows goals scored in a game. Mia scored 5, Ned scored 8, Ola scored 6, and Pam scored 2.',
        'goals',
        'score',
        const ['Mia', 'Ned', 'Ola', 'Pam'],
        const [5, 8, 6, 2],
      ),
      ..._xShapes2d(),
      ..._xShapes3d(),
      ..._xSides(),
      ..._xLengths(),
      ..._xTimeHour(),
      ..._xCoinValues(),
      ..._xAddCoins(),
    ];

List<MathExercise> _xCount50() {
  const missingStarts = [12, 23, 31, 42];
  const oneMoreNums = [7, 16, 28, 39];
  const storyItems = [
    ('Sam', 'stickers', 15),
    ('Mia', 'shells', 26),
    ('Ava', 'beads', 33),
    ('Jay', 'rocks', 44),
  ];
  return [
    for (var i = 0; i < missingStarts.length; i++)
      drill(
        id: 'x1cnt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            'Count: ${missingStarts[i]}, ?, ${missingStarts[i] + 2}, ${missingStarts[i] + 3}. What number is missing?',
        answerValue: (missingStarts[i] + 1).toDouble(),
        options: numOptions(
          (missingStarts[i] + 1).toDouble(),
          [1, -1, 2, 10],
          'x1cnt${i + 1}',
        ),
        steps: [
          'Count up by 1: ${missingStarts[i]}, ${missingStarts[i] + 1}, ${missingStarts[i] + 2}, ${missingStarts[i] + 3}.',
          'The missing number is ${missingStarts[i] + 1}.',
        ],
        hint: 'Say the counting numbers in order.',
      ),
    for (var i = 0; i < oneMoreNums.length; i++)
      drill(
        id: 'x1cnm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question: 'What number is one more than ${oneMoreNums[i]}?',
        answerValue: (oneMoreNums[i] + 1).toDouble(),
        options: numOptions(
          (oneMoreNums[i] + 1).toDouble(),
          [1, -1, 2, 10],
          'x1cnm${i + 1}',
        ),
        steps: [
          'One more means add 1: ${oneMoreNums[i]} + 1 = ${oneMoreNums[i] + 1}.',
          'One more than ${oneMoreNums[i]} is ${oneMoreNums[i] + 1}.',
        ],
        hint: 'Count up by 1 from the number.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1cns${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            '${storyItems[i].$1} has ${storyItems[i].$3} ${storyItems[i].$2}. ${storyItems[i].$1} gets 1 more. How many ${storyItems[i].$2} does ${storyItems[i].$1} have now?',
        answerValue: (storyItems[i].$3 + 1).toDouble(),
        options: numOptions(
          (storyItems[i].$3 + 1).toDouble(),
          [1, -1, 2, 10],
          'x1cns${i + 1}',
        ),
        steps: [
          'Start with ${storyItems[i].$3} ${storyItems[i].$2}.',
          'Add 1 more: ${storyItems[i].$3} + 1 = ${storyItems[i].$3 + 1}.',
          '${storyItems[i].$1} has ${storyItems[i].$3 + 1} ${storyItems[i].$2} now.',
        ],
        hint: 'Getting 1 more means the count goes up by 1.',
      ),
  ];
}

List<MathExercise> _xCountBack() {
  const oneLessNums = [9, 17, 24, 36];
  const missingStarts = [20, 29, 38, 47];
  const storyItems = [
    ('Ana', 'grapes', 12),
    ('Ben', 'berries', 19),
    ('Cara', 'cherries', 27),
    ('Dan', 'plums', 35),
  ];
  return [
    for (var i = 0; i < oneLessNums.length; i++)
      drill(
        id: 'x1cbm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question: 'What number is one less than ${oneLessNums[i]}?',
        answerValue: (oneLessNums[i] - 1).toDouble(),
        options: numOptions(
          (oneLessNums[i] - 1).toDouble(),
          [1, -1, 2, -2],
          'x1cbm${i + 1}',
        ),
        steps: [
          'One less means take away 1: ${oneLessNums[i]} $minus 1 = ${oneLessNums[i] - 1}.',
          'One less than ${oneLessNums[i]} is ${oneLessNums[i] - 1}.',
        ],
        hint: 'Count back by 1 from the number.',
      ),
    for (var i = 0; i < missingStarts.length; i++)
      drill(
        id: 'x1cbk${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            'Count back: ${missingStarts[i]}, ${missingStarts[i] - 1}, ?, ${missingStarts[i] - 3}. What number is missing?',
        answerValue: (missingStarts[i] - 2).toDouble(),
        options: numOptions(
          (missingStarts[i] - 2).toDouble(),
          [1, -1, 2, -2],
          'x1cbk${i + 1}',
        ),
        steps: [
          'Count back by 1: ${missingStarts[i]}, ${missingStarts[i] - 1}, ${missingStarts[i] - 2}, ${missingStarts[i] - 3}.',
          'The missing number is ${missingStarts[i] - 2}.',
        ],
        hint: 'Say the numbers counting backwards.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1cbs${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            '${storyItems[i].$1} has ${storyItems[i].$3} ${storyItems[i].$2}. ${storyItems[i].$1} eats 1. How many ${storyItems[i].$2} does ${storyItems[i].$1} have now?',
        answerValue: (storyItems[i].$3 - 1).toDouble(),
        options: numOptions(
          (storyItems[i].$3 - 1).toDouble(),
          [1, -1, 2, -2],
          'x1cbs${i + 1}',
        ),
        steps: [
          'Start with ${storyItems[i].$3} ${storyItems[i].$2}.',
          'Take away 1: ${storyItems[i].$3} $minus 1 = ${storyItems[i].$3 - 1}.',
          '${storyItems[i].$1} has ${storyItems[i].$3 - 1} ${storyItems[i].$2} now.',
        ],
        hint: 'Eating 1 means the count goes down by 1.',
      ),
  ];
}

List<MathExercise> _xSkipCount() {
  const missingItems = [
    (2, 6),
    (5, 10),
    (10, 20),
    (2, 14),
  ];
  const storyItems = [
    ('Mia', 5, 5),
    ('Sam', 10, 10),
    ('Zoe', 2, 8),
    ('Ava', 5, 20),
  ];
  const landItems = [
    (3, 2),
    (4, 5),
    (6, 10),
    (9, 2),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x1skm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Count by ${missingItems[i].$1}s: ${missingItems[i].$2}, ${missingItems[i].$2 + missingItems[i].$1}, ?, ${missingItems[i].$2 + 3 * missingItems[i].$1}. What number is missing?',
        answerValue:
            (missingItems[i].$2 + 2 * missingItems[i].$1).toDouble(),
        options: numOptions(
          (missingItems[i].$2 + 2 * missingItems[i].$1).toDouble(),
          [
            missingItems[i].$1.toDouble(),
            (-missingItems[i].$1).toDouble(),
            1,
            -1,
          ],
          'x1skm${i + 1}',
        ),
        steps: [
          'Each number goes up by ${missingItems[i].$1}.',
          '${missingItems[i].$2 + missingItems[i].$1} + ${missingItems[i].$1} = ${missingItems[i].$2 + 2 * missingItems[i].$1}.',
          'The missing number is ${missingItems[i].$2 + 2 * missingItems[i].$1}.',
        ],
        hint: 'Add the same amount each time.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1sks${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            '${storyItems[i].$1} counts by ${storyItems[i].$2}s. ${storyItems[i].$1} says ${storyItems[i].$3}, ${storyItems[i].$3 + storyItems[i].$2}, ${storyItems[i].$3 + 2 * storyItems[i].$2}. What does ${storyItems[i].$1} say next?',
        answerValue:
            (storyItems[i].$3 + 3 * storyItems[i].$2).toDouble(),
        options: numOptions(
          (storyItems[i].$3 + 3 * storyItems[i].$2).toDouble(),
          [
            storyItems[i].$2.toDouble(),
            (-storyItems[i].$2).toDouble(),
            1,
            -1,
          ],
          'x1sks${i + 1}',
        ),
        steps: [
          'Each number goes up by ${storyItems[i].$2}.',
          '${storyItems[i].$3 + 2 * storyItems[i].$2} + ${storyItems[i].$2} = ${storyItems[i].$3 + 3 * storyItems[i].$2}.',
          'The next number is ${storyItems[i].$3 + 3 * storyItems[i].$2}.',
        ],
        hint: 'Keep adding the same amount.',
      ),
    for (var i = 0; i < landItems.length; i++)
      drill(
        id: 'x1skl${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Start at ${landItems[i].$1}. Count on by ${landItems[i].$2}s two times. What number do you land on?',
        answerValue: (landItems[i].$1 + 2 * landItems[i].$2).toDouble(),
        options: numOptions(
          (landItems[i].$1 + 2 * landItems[i].$2).toDouble(),
          [
            landItems[i].$2.toDouble(),
            (-landItems[i].$2).toDouble(),
            1,
            -1,
          ],
          'x1skl${i + 1}',
        ),
        steps: [
          'Count on by ${landItems[i].$2} once: ${landItems[i].$1} + ${landItems[i].$2} = ${landItems[i].$1 + landItems[i].$2}.',
          'Count on by ${landItems[i].$2} again: ${landItems[i].$1 + landItems[i].$2} + ${landItems[i].$2} = ${landItems[i].$1 + 2 * landItems[i].$2}.',
          'You land on ${landItems[i].$1 + 2 * landItems[i].$2}.',
        ],
        hint: 'Add the skip amount two times.',
      ),
  ];
}

List<MathExercise> _xAdd20() {
  const storyItems = [
    ('Maya', 'marbles', 8, 3),
    ('Liam', 'stickers', 6, 5),
    ('Sofia', 'crayons', 9, 4),
    ('Noah', 'apples', 7, 6),
  ];
  const missingItems = [
    (4, 13),
    (6, 15),
    (3, 11),
    (7, 16),
  ];
  const threeItems = [
    (3, 4, 5),
    (6, 2, 7),
    (5, 5, 4),
    (8, 3, 6),
  ];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1ads${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            '${storyItems[i].$1} has ${storyItems[i].$3} ${storyItems[i].$2}. A friend gives ${storyItems[i].$1} ${storyItems[i].$4} more ${storyItems[i].$2}. How many ${storyItems[i].$2} does ${storyItems[i].$1} have in all?',
        answerValue: (storyItems[i].$3 + storyItems[i].$4).toDouble(),
        options: numOptions(
          (storyItems[i].$3 + storyItems[i].$4).toDouble(),
          [1, -1, 2, -2],
          'x1ads${i + 1}',
        ),
        steps: [
          'Start with ${storyItems[i].$3} ${storyItems[i].$2}.',
          'Add the ones given: ${storyItems[i].$3} + ${storyItems[i].$4} = ${storyItems[i].$3 + storyItems[i].$4}.',
          '${storyItems[i].$1} has ${storyItems[i].$3 + storyItems[i].$4} ${storyItems[i].$2} in all.',
        ],
        hint: 'Getting more means adding.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x1adm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'What number makes this true? ? + ${missingItems[i].$1} = ${missingItems[i].$2}',
        answerValue: (missingItems[i].$2 - missingItems[i].$1).toDouble(),
        options: numOptions(
          (missingItems[i].$2 - missingItems[i].$1).toDouble(),
          [1, -1, 2, -2],
          'x1adm${i + 1}',
        ),
        steps: [
          'The two parts make ${missingItems[i].$2} in all.',
          'Take away the part you know: ${missingItems[i].$2} $minus ${missingItems[i].$1} = ${missingItems[i].$2 - missingItems[i].$1}.',
          'Check: ${missingItems[i].$2 - missingItems[i].$1} + ${missingItems[i].$1} = ${missingItems[i].$2}.',
          'The missing number is ${missingItems[i].$2 - missingItems[i].$1}.',
        ],
        hint: 'The two parts make the whole number.',
      ),
    for (var i = 0; i < threeItems.length; i++)
      drill(
        id: 'x1adt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'What is ${threeItems[i].$1} + ${threeItems[i].$2} + ${threeItems[i].$3}?',
        answerValue:
            (threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3)
                .toDouble(),
        options: numOptions(
          (threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3)
              .toDouble(),
          [1, -1, 2, -2],
          'x1adt${i + 1}',
        ),
        steps: [
          'Add the first two: ${threeItems[i].$1} + ${threeItems[i].$2} = ${threeItems[i].$1 + threeItems[i].$2}.',
          'Add the last one: ${threeItems[i].$1 + threeItems[i].$2} + ${threeItems[i].$3} = ${threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3}.',
          '${threeItems[i].$1} + ${threeItems[i].$2} + ${threeItems[i].$3} = ${threeItems[i].$1 + threeItems[i].$2 + threeItems[i].$3}.',
        ],
        hint: 'Add two numbers first, then add the last one.',
      ),
  ];
}

List<MathExercise> _xSub20() {
  const storyItems = [
    ('Emma', 'cookies', 13, 5),
    ('Lucas', 'books', 17, 6),
    ('Ava', 'balloons', 14, 7),
    ('Ethan', 'cards', 16, 8),
  ];
  const missingItems = [
    (12, 7),
    (15, 9),
    (18, 11),
    (11, 5),
  ];
  const doubleItems = [
    (15, 3, 2),
    (17, 4, 3),
    (19, 5, 4),
    (14, 2, 5),
  ];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1sus${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            '${storyItems[i].$1} has ${storyItems[i].$3} ${storyItems[i].$2}. ${storyItems[i].$1} gives ${storyItems[i].$4} to a friend. How many ${storyItems[i].$2} are left?',
        answerValue: (storyItems[i].$3 - storyItems[i].$4).toDouble(),
        options: numOptions(
          (storyItems[i].$3 - storyItems[i].$4).toDouble(),
          [1, -1, 2, -2],
          'x1sus${i + 1}',
        ),
        steps: [
          'Start with ${storyItems[i].$3} ${storyItems[i].$2}.',
          'Take away the ones given: ${storyItems[i].$3} $minus ${storyItems[i].$4} = ${storyItems[i].$3 - storyItems[i].$4}.',
          '${storyItems[i].$1} has ${storyItems[i].$3 - storyItems[i].$4} ${storyItems[i].$2} left.',
        ],
        hint: 'Giving some away means subtracting.',
      ),
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x1sum${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'What number makes this true? ${missingItems[i].$1} $minus ? = ${missingItems[i].$2}',
        answerValue: (missingItems[i].$1 - missingItems[i].$2).toDouble(),
        options: numOptions(
          (missingItems[i].$1 - missingItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x1sum${i + 1}',
        ),
        steps: [
          'Start at ${missingItems[i].$1} and end at ${missingItems[i].$2}.',
          'Find how much was taken away: ${missingItems[i].$1} $minus ${missingItems[i].$2} = ${missingItems[i].$1 - missingItems[i].$2}.',
          'Check: ${missingItems[i].$1} $minus ${missingItems[i].$1 - missingItems[i].$2} = ${missingItems[i].$2}.',
          'The missing number is ${missingItems[i].$1 - missingItems[i].$2}.',
        ],
        hint: 'Count back from the first number to the answer.',
      ),
    for (var i = 0; i < doubleItems.length; i++)
      drill(
        id: 'x1sud${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'What is ${doubleItems[i].$1} $minus ${doubleItems[i].$2} $minus ${doubleItems[i].$3}?',
        answerValue:
            (doubleItems[i].$1 - doubleItems[i].$2 - doubleItems[i].$3)
                .toDouble(),
        options: numOptions(
          (doubleItems[i].$1 - doubleItems[i].$2 - doubleItems[i].$3)
              .toDouble(),
          [1, -1, 2, -2],
          'x1sud${i + 1}',
        ),
        steps: [
          'Take away ${doubleItems[i].$2} first: ${doubleItems[i].$1} $minus ${doubleItems[i].$2} = ${doubleItems[i].$1 - doubleItems[i].$2}.',
          'Take away ${doubleItems[i].$3} next: ${doubleItems[i].$1 - doubleItems[i].$2} $minus ${doubleItems[i].$3} = ${doubleItems[i].$1 - doubleItems[i].$2 - doubleItems[i].$3}.',
          '${doubleItems[i].$1} $minus ${doubleItems[i].$2} $minus ${doubleItems[i].$3} = ${doubleItems[i].$1 - doubleItems[i].$2 - doubleItems[i].$3}.',
        ],
        hint: 'Take away one number at a time.',
      ),
  ];
}

List<MathExercise> _xCompose() {
  const missingFirst = [
    (13, 6),
    (16, 8),
    (19, 7),
    (15, 9),
  ];
  const tensOnes = [
    (1, 4),
    (1, 9),
    (2, 0),
    (1, 2),
  ];
  const storyItems = [
    ('Sam', 14, 5),
    ('Mia', 17, 9),
    ('Ava', 12, 4),
    ('Jay', 18, 7),
  ];
  return [
    for (var i = 0; i < missingFirst.length; i++)
      drill(
        id: 'x1cmf${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'What number makes this true? ? + ${missingFirst[i].$2} = ${missingFirst[i].$1}',
        answerValue: (missingFirst[i].$1 - missingFirst[i].$2).toDouble(),
        options: numOptions(
          (missingFirst[i].$1 - missingFirst[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x1cmf${i + 1}',
        ),
        steps: [
          'Take the part you know away from the whole: ${missingFirst[i].$1} $minus ${missingFirst[i].$2} = ${missingFirst[i].$1 - missingFirst[i].$2}.',
          'Check: ${missingFirst[i].$1 - missingFirst[i].$2} + ${missingFirst[i].$2} = ${missingFirst[i].$1}.',
          'The missing number is ${missingFirst[i].$1 - missingFirst[i].$2}.',
        ],
        hint: 'The two parts make the whole number.',
      ),
    for (var i = 0; i < tensOnes.length; i++)
      drill(
        id: 'x1cmt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'A number has ${tensOnes[i].$1 * 10} in the tens place and ${tensOnes[i].$2} in the ones place. What is the number?',
        answerValue: (tensOnes[i].$1 * 10 + tensOnes[i].$2).toDouble(),
        options: numOptions(
          (tensOnes[i].$1 * 10 + tensOnes[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x1cmt${i + 1}',
        ),
        steps: [
          'The tens place tells you ${tensOnes[i].$1 * 10}.',
          'Add the ones: ${tensOnes[i].$1 * 10} + ${tensOnes[i].$2} = ${tensOnes[i].$1 * 10 + tensOnes[i].$2}.',
          'The number is ${tensOnes[i].$1 * 10 + tensOnes[i].$2}.',
        ],
        hint: 'Put the tens and the ones together.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1cms${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            '${storyItems[i].$1} has ${storyItems[i].$2} beads in all. ${storyItems[i].$3} beads are red. The rest are blue. How many beads are blue?',
        answerValue: (storyItems[i].$2 - storyItems[i].$3).toDouble(),
        options: numOptions(
          (storyItems[i].$2 - storyItems[i].$3).toDouble(),
          [1, -1, 2, -2],
          'x1cms${i + 1}',
        ),
        steps: [
          'The whole is ${storyItems[i].$2} beads.',
          'Take away the red beads: ${storyItems[i].$2} $minus ${storyItems[i].$3} = ${storyItems[i].$2 - storyItems[i].$3}.',
          '${storyItems[i].$2 - storyItems[i].$3} beads are blue.',
        ],
        hint: 'The red part and the blue part make the whole.',
      ),
  ];
}

List<MathExercise> _xShare() {
  const appleItems = [
    (18, 3),
    (14, 2),
    (20, 5),
    (15, 5),
  ];
  const totalItems = [
    (3, 4),
    (2, 6),
    (4, 3),
    (5, 2),
  ];
  const groupItems = [
    (12, 3),
    (16, 4),
    (10, 5),
    (18, 6),
  ];
  return [
    for (var i = 0; i < appleItems.length; i++)
      drill(
        id: 'x1sha${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            '${appleItems[i].$1} apples are shared equally by ${appleItems[i].$2} kids. How many apples does each kid get?',
        answerValue: (appleItems[i].$1 ~/ appleItems[i].$2).toDouble(),
        options: numOptions(
          (appleItems[i].$1 ~/ appleItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x1sha${i + 1}',
        ),
        steps: [
          'Give 1 apple to each kid, again and again, until all ${appleItems[i].$1} apples are gone.',
          'Each kid ends up with the same number: ${appleItems[i].$1} ÷ ${appleItems[i].$2} = ${appleItems[i].$1 ~/ appleItems[i].$2}.',
          'Each kid gets ${appleItems[i].$1 ~/ appleItems[i].$2} apples.',
        ],
        hint: 'Sharing equally means every group is the same size.',
      ),
    for (var i = 0; i < totalItems.length; i++)
      drill(
        id: 'x1sht${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            'Each of ${totalItems[i].$1} friends gets ${totalItems[i].$2} stickers. How many stickers were shared in all?',
        answerValue: (totalItems[i].$1 * totalItems[i].$2).toDouble(),
        options: numOptions(
          (totalItems[i].$1 * totalItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x1sht${i + 1}',
        ),
        steps: [
          'There are ${totalItems[i].$1} friends and each one gets ${totalItems[i].$2} stickers.',
          'Multiply: ${totalItems[i].$1} × ${totalItems[i].$2} = ${totalItems[i].$1 * totalItems[i].$2}.',
          '${totalItems[i].$1 * totalItems[i].$2} stickers were shared in all.',
        ],
        hint: 'Equal groups can be counted by multiplying.',
      ),
    for (var i = 0; i < groupItems.length; i++)
      drill(
        id: 'x1shg${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            '${groupItems[i].$1} crayons are put into groups of ${groupItems[i].$2}. How many groups are there?',
        answerValue: (groupItems[i].$1 ~/ groupItems[i].$2).toDouble(),
        options: numOptions(
          (groupItems[i].$1 ~/ groupItems[i].$2).toDouble(),
          [1, -1, 2, -2],
          'x1shg${i + 1}',
        ),
        steps: [
          'Put ${groupItems[i].$1} crayons into groups of ${groupItems[i].$2}.',
          'Count the groups: ${groupItems[i].$1} ÷ ${groupItems[i].$2} = ${groupItems[i].$1 ~/ groupItems[i].$2}.',
          'There are ${groupItems[i].$1 ~/ groupItems[i].$2} groups.',
        ],
        hint: 'Each group must be the same size.',
      ),
  ];
}

List<MathExercise> _xRepeatPattern() {
  const missingItems = [
    (
      'red, blue, ?, blue, red, blue',
      'red',
      ['blue', 'green', 'yellow'],
      'The colours take turns: red, then blue.',
    ),
    (
      'circle, ?, circle, square, circle, square',
      'square',
      ['circle', 'triangle', 'star'],
      'The shapes take turns: circle, then square.',
    ),
    (
      'cat, dog, cat, ?, cat, dog',
      'dog',
      ['cat', 'bird', 'fish'],
      'The animals take turns: cat, then dog.',
    ),
    (
      'up, ?, up, down, up, down',
      'down',
      ['up', 'left', 'right'],
      'The words take turns: up, then down.',
    ),
    (
      'sun, moon, sun, ?, sun, moon',
      'moon',
      ['sun', 'star', 'cloud'],
      'The pictures take turns: sun, then moon.',
    ),
    (
      'clap, ?, clap, stomp, clap, stomp',
      'stomp',
      ['clap', 'jump', 'spin'],
      'The actions take turns: clap, then stomp.',
    ),
    (
      'apple, banana, ?, banana, apple, banana',
      'apple',
      ['banana', 'orange', 'grape'],
      'The fruits take turns: apple, then banana.',
    ),
  ];
  const startItems = [
    (
      '?, blue, red, blue, red, blue',
      'red',
      ['blue', 'green', 'yellow'],
      'The colours take turns: red, then blue.',
    ),
    (
      '?, square, circle, square, circle, square',
      'circle',
      ['square', 'triangle', 'star'],
      'The shapes take turns: circle, then square.',
    ),
    (
      '?, dog, cat, dog, cat, dog',
      'cat',
      ['dog', 'bird', 'fish'],
      'The animals take turns: cat, then dog.',
    ),
    (
      '?, down, up, down, up, down',
      'up',
      ['down', 'left', 'right'],
      'The words take turns: up, then down.',
    ),
    (
      '?, moon, sun, moon, sun, moon',
      'sun',
      ['moon', 'star', 'cloud'],
      'The pictures take turns: sun, then moon.',
    ),
    (
      '?, stomp, clap, stomp, clap, stomp',
      'clap',
      ['stomp', 'jump', 'spin'],
      'The actions take turns: clap, then stomp.',
    ),
    (
      '?, grape, apple, grape, apple, grape',
      'apple',
      ['grape', 'orange', 'banana'],
      'The fruits take turns: apple, then grape.',
    ),
  ];
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x1rpm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'A pattern goes ${missingItems[i].$1}. What word is missing?',
        answerValue: 0,
        answerText: missingItems[i].$2,
        options:
            strOptions(missingItems[i].$2, missingItems[i].$3, 'x1rpm${i + 1}'),
        steps: [
          missingItems[i].$4,
          'Fill in the missing word to keep the pattern going.',
          'The missing word is ${missingItems[i].$2}.',
        ],
        hint: 'Look for the part that repeats.',
      ),
    for (var i = 0; i < startItems.length; i++)
      drill(
        id: 'x1rps${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'A pattern starts with a missing word: ${startItems[i].$1}. What word is missing at the start?',
        answerValue: 0,
        answerText: startItems[i].$2,
        options:
            strOptions(startItems[i].$2, startItems[i].$3, 'x1rps${i + 1}'),
        steps: [
          startItems[i].$4,
          'Work backwards from the words you can see.',
          'The missing word at the start is ${startItems[i].$2}.',
        ],
        hint: 'The pattern repeats the same two words in order.',
      ),
  ];
}

List<MathExercise> _xNumberPattern() {
  const missingItems = [
    (6, 3, false),
    (15, 5, false),
    (40, 10, true),
    (24, 4, true),
    (9, 2, false),
  ];
  const firstItems = [
    (8, 3, false),
    (30, 5, true),
    (12, 10, false),
    (45, 5, true),
    (7, 2, false),
  ];
  const twoStepItems = [
    (5, 5, false),
    (30, 5, true),
    (11, 3, false),
    (36, 4, true),
  ];
  int term(int start, int change, bool down, int k) =>
      down ? start - change * k : start + change * k;
  return [
    for (var i = 0; i < missingItems.length; i++)
      drill(
        id: 'x1npm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'What number is missing? ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 0)}, ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)}, ?, ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 3)}, ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 4)}',
        answerValue:
            term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)
                .toDouble(),
        options: numOptions(
          term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)
              .toDouble(),
          [1, -1, 2, -2],
          'x1npm${i + 1}',
        ),
        steps: [
          missingItems[i].$3
              ? 'Each number goes down by ${missingItems[i].$2}.'
              : 'Each number goes up by ${missingItems[i].$2}.',
          missingItems[i].$3
              ? '${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)} $minus ${missingItems[i].$2} = ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.'
              : '${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 1)} + ${missingItems[i].$2} = ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.',
          'The missing number is ${term(missingItems[i].$1, missingItems[i].$2, missingItems[i].$3, 2)}.',
        ],
        hint: 'Find how much the numbers change by.',
      ),
    for (var i = 0; i < firstItems.length; i++)
      drill(
        id: 'x1npf${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A pattern goes ?, ${firstItems[i].$1}, ${term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, 1)}, ${term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, 2)}. Each number goes ${firstItems[i].$3 ? 'down' : 'up'} by ${firstItems[i].$2}. What number starts the pattern?',
        answerValue:
            term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, -1)
                .toDouble(),
        options: numOptions(
          term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, -1)
              .toDouble(),
          [1, -1, 2, -2],
          'x1npf${i + 1}',
        ),
        steps: [
          firstItems[i].$3
              ? 'Each number goes down by ${firstItems[i].$2}, so the first number is bigger.'
              : 'Each number goes up by ${firstItems[i].$2}, so the first number is smaller.',
          firstItems[i].$3
              ? '${firstItems[i].$1} + ${firstItems[i].$2} = ${term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, -1)}.'
              : '${firstItems[i].$1} $minus ${firstItems[i].$2} = ${term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, -1)}.',
          'The pattern starts with ${term(firstItems[i].$1, firstItems[i].$2, firstItems[i].$3, -1)}.',
        ],
        hint: 'Work backwards from the first number you can see.',
      ),
    for (var i = 0; i < twoStepItems.length; i++)
      drill(
        id: 'x1npt${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A pattern goes ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 0)}, ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 1)}, ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)}. What number comes two steps after ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)}?',
        answerValue:
            term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)
                .toDouble(),
        options: numOptions(
          term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)
              .toDouble(),
          [1, -1, 2, -2],
          'x1npt${i + 1}',
        ),
        steps: [
          twoStepItems[i].$3
              ? 'Each number goes down by ${twoStepItems[i].$2}.'
              : 'Each number goes up by ${twoStepItems[i].$2}.',
          twoStepItems[i].$3
              ? 'One step after ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)} is ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 3)}: ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)} $minus ${twoStepItems[i].$2} = ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 3)}.'
              : 'One step after ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)} is ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 3)}: ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)} + ${twoStepItems[i].$2} = ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 3)}.',
          twoStepItems[i].$3
              ? 'Two steps after is ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)}: ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 3)} $minus ${twoStepItems[i].$2} = ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)}.'
              : 'Two steps after is ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)}: ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 3)} + ${twoStepItems[i].$2} = ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)}.',
          'The number two steps after ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 2)} is ${term(twoStepItems[i].$1, twoStepItems[i].$2, twoStepItems[i].$3, 4)}.',
        ],
        hint: 'Take the pattern step two times.',
      ),
  ];
}

List<MathExercise> _xSorting() {
  const smallerItems = [
    ('dogs', 9, 'cats', 5, 'birds'),
    ('apples', 4, 'oranges', 8, 'pears'),
    ('cars', 11, 'trucks', 6, 'buses'),
    ('roses', 7, 'tulips', 12, 'daisies'),
    ('frogs', 10, 'ducks', 3, 'fish'),
  ];
  const biggestItems = [
    ('pencils', 6, 'pens', 11, 'markers', 8, 'pens', 11),
    ('red balls', 7, 'blue balls', 12, 'green balls', 9, 'blue balls', 12),
    ('seals', 4, 'whales', 9, 'sharks', 6, 'whales', 9),
    ('cups', 13, 'plates', 9, 'bowls', 5, 'cups', 13),
    ('ants', 15, 'bees', 10, 'bugs', 12, 'ants', 15),
  ];
  const fewestItems = [
    ('hats', 8, 'mitts', 3, 'scarves', 6, 'mitts', 3),
    ('keys', 5, 'coins', 9, 'cards', 7, 'keys', 5),
    ('shells', 12, 'rocks', 4, 'sticks', 10, 'rocks', 4),
    ('plums', 6, 'peaches', 11, 'pears', 8, 'plums', 6),
  ];
  return [
    for (var i = 0; i < smallerItems.length; i++)
      drill(
        id: 'x1srs${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'A class sorted and counted objects. There are ${smallerItems[i].$2} ${smallerItems[i].$1} and ${smallerItems[i].$4} ${smallerItems[i].$3}. Which group is smaller?',
        answerValue: 0,
        answerText: smallerItems[i].$2 < smallerItems[i].$4
            ? smallerItems[i].$1
            : smallerItems[i].$3,
        options: strOptions(
          smallerItems[i].$2 < smallerItems[i].$4
              ? smallerItems[i].$1
              : smallerItems[i].$3,
          [
            smallerItems[i].$2 < smallerItems[i].$4
                ? smallerItems[i].$3
                : smallerItems[i].$1,
            smallerItems[i].$5,
            'the groups are equal',
          ],
          'x1srs${i + 1}',
        ),
        steps: [
          'Compare the two counts: ${smallerItems[i].$2} and ${smallerItems[i].$4}.',
          '${smallerItems[i].$2 < smallerItems[i].$4 ? smallerItems[i].$2 : smallerItems[i].$4} is less than ${smallerItems[i].$2 < smallerItems[i].$4 ? smallerItems[i].$4 : smallerItems[i].$2}.',
          'The smaller group is ${smallerItems[i].$2 < smallerItems[i].$4 ? smallerItems[i].$1 : smallerItems[i].$3}.',
        ],
        hint: 'The group with the smaller count is smaller.',
      ),
    for (var i = 0; i < biggestItems.length; i++)
      drill(
        id: 'x1srb${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'A class sorted and counted objects. There are ${biggestItems[i].$2} ${biggestItems[i].$1}, ${biggestItems[i].$4} ${biggestItems[i].$3}, and ${biggestItems[i].$6} ${biggestItems[i].$5}. Which group is the biggest?',
        answerValue: 0,
        answerText: biggestItems[i].$7,
        options: strOptions(
          biggestItems[i].$7,
          [
            biggestItems[i].$7 == biggestItems[i].$1
                ? biggestItems[i].$3
                : biggestItems[i].$1,
            biggestItems[i].$7 == biggestItems[i].$5
                ? biggestItems[i].$3
                : biggestItems[i].$5,
            'the groups are equal',
          ],
          'x1srb${i + 1}',
        ),
        steps: [
          'Compare the three counts: ${biggestItems[i].$2}, ${biggestItems[i].$4}, and ${biggestItems[i].$6}.',
          'The biggest count is ${biggestItems[i].$8}.',
          'The biggest group is ${biggestItems[i].$7}.',
        ],
        hint: 'Find the group with the biggest count.',
      ),
    for (var i = 0; i < fewestItems.length; i++)
      drill(
        id: 'x1srf${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'A class sorted and counted objects. There are ${fewestItems[i].$2} ${fewestItems[i].$1}, ${fewestItems[i].$4} ${fewestItems[i].$3}, and ${fewestItems[i].$6} ${fewestItems[i].$5}. Which group has the fewest?',
        answerValue: 0,
        answerText: fewestItems[i].$7,
        options: strOptions(
          fewestItems[i].$7,
          [
            fewestItems[i].$7 == fewestItems[i].$1
                ? fewestItems[i].$3
                : fewestItems[i].$1,
            fewestItems[i].$7 == fewestItems[i].$5
                ? fewestItems[i].$3
                : fewestItems[i].$5,
            'the groups are equal',
          ],
          'x1srf${i + 1}',
        ),
        steps: [
          'Compare the three counts: ${fewestItems[i].$2}, ${fewestItems[i].$4}, and ${fewestItems[i].$6}.',
          'The smallest count is ${fewestItems[i].$8}.',
          'The group with the fewest is ${fewestItems[i].$7}.',
        ],
        hint: 'Find the group with the smallest count.',
      ),
  ];
}

/// Seven questions about one chart: one value, a sum of two, a
/// more difference, a fewer difference, a sum of three, a pair
/// against one difference, and the total. All values come from
/// the chart data.
List<MathExercise> _xChart(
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
      'How many $item did ${names[1]} $verb?',
      values[1],
      [
        'Find ${names[1]} in the chart.',
        'The count for ${names[1]} is ${values[1]}.',
        '${names[1]} has a count of ${values[1]} $item.',
      ],
    ),
    (
      'How many $item did ${names[0]} and ${names[2]} $verb in all?',
      values[0] + values[2],
      [
        '${names[0]} has ${values[0]} and ${names[2]} has ${values[2]}.',
        '${values[0]} + ${values[2]} = ${values[0] + values[2]}.',
        'In all, the count is ${values[0] + values[2]} $item.',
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
      'How many fewer $item did ${names[3]} $verb than ${names[0]}?',
      values[0] - values[3],
      [
        '${names[0]} has ${values[0]} and ${names[3]} has ${values[3]}.',
        '${values[0]} $minus ${values[3]} = ${values[0] - values[3]}.',
        '${names[3]} counted ${values[0] - values[3]} fewer $item.',
      ],
    ),
    (
      'How many $item did ${names[0]}, ${names[1]}, and ${names[3]} $verb in all?',
      values[0] + values[1] + values[3],
      [
        'Add the three counts: ${values[0]} + ${values[1]} + ${values[3]}.',
        '${values[0]} + ${values[1]} + ${values[3]} = ${values[0] + values[1] + values[3]}.',
        'In all, the count is ${values[0] + values[1] + values[3]} $item.',
      ],
    ),
    (
      'How many more $item did ${names[0]} and ${names[1]} $verb than ${names[2]}?',
      values[0] + values[1] - values[2],
      [
        '${names[0]} and ${names[1]} have ${values[0]} + ${values[1]} = ${values[0] + values[1]} in all.',
        '${names[2]} has ${values[2]}.',
        '${values[0] + values[1]} $minus ${values[2]} = ${values[0] + values[1] - values[2]}.',
        'They counted ${values[0] + values[1] - values[2]} more $item.',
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

List<MathExercise> _xShapes2d() {
  const objectItems = [
    (
      'A clock face is most like which shape?',
      'circle',
      ['square', 'triangle', 'oval'],
      'A clock face is round with no straight sides.',
    ),
    (
      'A slice of pizza is most like which shape?',
      'triangle',
      ['circle', 'square', 'rectangle'],
      'A pizza slice has 3 sides.',
    ),
    (
      'A book cover is most like which shape?',
      'rectangle',
      ['triangle', 'circle', 'pentagon'],
      'A book cover has 2 long sides and 2 short sides.',
    ),
    (
      'A stop sign is most like which shape?',
      'octagon',
      ['hexagon', 'square', 'circle'],
      'A stop sign has 8 sides.',
    ),
    (
      'A kite is most like which shape?',
      'diamond',
      ['oval', 'circle', 'triangle'],
      'A kite has 4 sides and looks like a tilted square.',
    ),
    (
      'An egg is most like which shape?',
      'oval',
      ['circle', 'square', 'hexagon'],
      'An egg is like a circle stretched out.',
    ),
    (
      'A honeycomb cell is most like which shape?',
      'hexagon',
      ['pentagon', 'square', 'oval'],
      'A honeycomb cell has 6 sides.',
    ),
  ];
  const errorItems = [
    (
      'Sam',
      '3 sides',
      'square',
      'triangle',
      ['square', 'circle', 'oval'],
      'A triangle has 3 sides and 3 corners.',
    ),
    (
      'Mia',
      '4 equal sides',
      'circle',
      'square',
      ['circle', 'triangle', 'rectangle'],
      'A square has 4 equal sides.',
    ),
    (
      'Ava',
      '5 sides',
      'hexagon',
      'pentagon',
      ['hexagon', 'square', 'triangle'],
      'A pentagon has 5 sides.',
    ),
    (
      'Ben',
      '6 sides',
      'pentagon',
      'hexagon',
      ['pentagon', 'octagon', 'square'],
      'A hexagon has 6 sides.',
    ),
    (
      'Zoe',
      'no corners and is round',
      'oval',
      'circle',
      ['oval', 'triangle', 'hexagon'],
      'A circle is round with no straight sides.',
    ),
    (
      'Jay',
      '2 long sides and 2 short sides',
      'square',
      'rectangle',
      ['square', 'oval', 'pentagon'],
      'A rectangle has 2 long sides and 2 short sides.',
    ),
    (
      'Kim',
      '4 sides and looks like a tilted square',
      'triangle',
      'diamond',
      ['triangle', 'oval', 'circle'],
      'A diamond has 4 sides.',
    ),
  ];
  return [
    for (var i = 0; i < objectItems.length; i++)
      drill(
        id: 'x1s2o${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question: objectItems[i].$1,
        answerValue: 0,
        answerText: objectItems[i].$2,
        options: strOptions(objectItems[i].$2, objectItems[i].$3, 'x1s2o${i + 1}'),
        steps: [
          'Think about the clues in the question.',
          objectItems[i].$4,
          'The shape is ${objectItems[i].$2}.',
        ],
        hint: 'Picture the object in your head.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x1s2e${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question:
            '${errorItems[i].$1} says the shape with ${errorItems[i].$2} is a ${errorItems[i].$3}. What shape is it really?',
        answerValue: 0,
        answerText: errorItems[i].$4,
        options: strOptions(errorItems[i].$4, errorItems[i].$5, 'x1s2e${i + 1}'),
        steps: [
          errorItems[i].$6,
          '${errorItems[i].$1} said ${errorItems[i].$3}, but that is not right.',
          'The shape really is a ${errorItems[i].$4}.',
        ],
        hint: 'Use the clue to find the right shape.',
      ),
  ];
}

List<MathExercise> _xShapes3d() {
  const objectItems = [
    (
      'A ball is most like which solid?',
      'sphere',
      ['cube', 'cone', 'cylinder'],
      'A sphere is round like a ball.',
    ),
    (
      'A soup can is most like which solid?',
      'cylinder',
      ['cone', 'pyramid', 'cube'],
      'A cylinder has 2 round flat ends and a curved side.',
    ),
    (
      'A party hat is most like which solid?',
      'cone',
      ['cylinder', 'cube', 'sphere'],
      'A cone has one point and one round flat bottom.',
    ),
    (
      'A toy block is most like which solid?',
      'cube',
      ['cone', 'sphere', 'cylinder'],
      'A cube has 6 faces, and each face is a square.',
    ),
    (
      'A tent with a square bottom is most like which solid?',
      'pyramid',
      ['cylinder', 'sphere', 'cone'],
      'A pyramid has triangle sides that meet at one point.',
    ),
    (
      'A marble is most like which solid?',
      'sphere',
      ['pyramid', 'cube', 'cone'],
      'A sphere is all curved, with no flat faces.',
    ),
    (
      'A juice can is most like which solid?',
      'cylinder',
      ['cone', 'pyramid', 'sphere'],
      'A cylinder is shaped like a can.',
    ),
  ];
  const errorItems = [
    (
      'Sam',
      'ball',
      'cube',
      'sphere',
      ['cube', 'pyramid', 'cone'],
      'A sphere is round like a ball.',
    ),
    (
      'Mia',
      'soup can',
      'cone',
      'cylinder',
      ['cone', 'cube', 'sphere'],
      'A cylinder has 2 round flat ends and a curved side.',
    ),
    (
      'Ava',
      'party hat',
      'cylinder',
      'cone',
      ['cylinder', 'cube', 'sphere'],
      'A cone has one point and one round flat bottom.',
    ),
    (
      'Ben',
      'toy block',
      'sphere',
      'cube',
      ['sphere', 'cone', 'cylinder'],
      'A cube has 6 faces, and each face is a square.',
    ),
    (
      'Zoe',
      'tent with a square bottom',
      'cone',
      'pyramid',
      ['cone', 'cylinder', 'sphere'],
      'A pyramid has triangle sides that meet at one point.',
    ),
    (
      'Jay',
      'marble',
      'cube',
      'sphere',
      ['cube', 'pyramid', 'cone'],
      'A sphere is all curved, with no flat faces.',
    ),
    (
      'Kim',
      'tin can',
      'pyramid',
      'cylinder',
      ['pyramid', 'cube', 'sphere'],
      'A cylinder is shaped like a can.',
    ),
  ];
  return [
    for (var i = 0; i < objectItems.length; i++)
      drill(
        id: 'x1s3o${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question: objectItems[i].$1,
        answerValue: 0,
        answerText: objectItems[i].$2,
        options: strOptions(objectItems[i].$2, objectItems[i].$3, 'x1s3o${i + 1}'),
        steps: [
          'Think about the clues in the question.',
          objectItems[i].$4,
          'The solid is ${objectItems[i].$2}.',
        ],
        hint: 'Picture the object in your head.',
      ),
    for (var i = 0; i < errorItems.length; i++)
      drill(
        id: 'x1s3e${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question:
            '${errorItems[i].$1} says a ${errorItems[i].$2} is a ${errorItems[i].$3}. Which solid is it really?',
        answerValue: 0,
        answerText: errorItems[i].$4,
        options: strOptions(errorItems[i].$4, errorItems[i].$5, 'x1s3e${i + 1}'),
        steps: [
          errorItems[i].$6,
          '${errorItems[i].$1} said ${errorItems[i].$3}, but that is not right.',
          'The solid really is a ${errorItems[i].$4}.',
        ],
        hint: 'Picture the solid in your head.',
      ),
  ];
}

List<MathExercise> _xSides() {
  const cornerItems = [
    ('triangle', 3),
    ('square', 4),
    ('pentagon', 5),
    ('hexagon', 6),
    ('rectangle', 4),
  ];
  const pairItems = [
    ('square', 4, 'triangle', 3),
    ('pentagon', 5, 'square', 4),
    ('hexagon', 6, 'triangle', 3),
    ('octagon', 8, 'pentagon', 5),
    ('rectangle', 4, 'hexagon', 6),
  ];
  const moreItems = [
    ('square', 4, 'triangle', 3),
    ('hexagon', 6, 'pentagon', 5),
    ('octagon', 8, 'square', 4),
    ('pentagon', 5, 'triangle', 3),
  ];
  return [
    for (var i = 0; i < cornerItems.length; i++)
      drill(
        id: 'x1sic${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question: 'How many corners does a ${cornerItems[i].$1} have?',
        answerValue: cornerItems[i].$2.toDouble(),
        options: numOptions(
          cornerItems[i].$2.toDouble(),
          [1, -1, 2, -2],
          'x1sic${i + 1}',
        ),
        steps: [
          'Trace around a ${cornerItems[i].$1} and count each corner.',
          'A ${cornerItems[i].$1} has ${cornerItems[i].$2} corners.',
        ],
        hint: 'Count the corners where the sides meet.',
      ),
    for (var i = 0; i < pairItems.length; i++)
      drill(
        id: 'x1sip${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question:
            'How many straight sides do a ${pairItems[i].$1} and a ${pairItems[i].$3} have in all?',
        answerValue: (pairItems[i].$2 + pairItems[i].$4).toDouble(),
        options: numOptions(
          (pairItems[i].$2 + pairItems[i].$4).toDouble(),
          [1, -1, 2, -2],
          'x1sip${i + 1}',
        ),
        steps: [
          'A ${pairItems[i].$1} has ${pairItems[i].$2} straight sides.',
          'A ${pairItems[i].$3} has ${pairItems[i].$4} straight sides.',
          'Add them: ${pairItems[i].$2} + ${pairItems[i].$4} = ${pairItems[i].$2 + pairItems[i].$4}.',
          'In all, they have ${pairItems[i].$2 + pairItems[i].$4} straight sides.',
        ],
        hint: 'Count the sides of each shape, then add.',
      ),
    for (var i = 0; i < moreItems.length; i++)
      drill(
        id: 'x1sim${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question:
            'How many more straight sides does a ${moreItems[i].$1} have than a ${moreItems[i].$3}?',
        answerValue: (moreItems[i].$2 - moreItems[i].$4).toDouble(),
        options: numOptions(
          (moreItems[i].$2 - moreItems[i].$4).toDouble(),
          [1, -1, 2, -2],
          'x1sim${i + 1}',
        ),
        steps: [
          'A ${moreItems[i].$1} has ${moreItems[i].$2} straight sides and a ${moreItems[i].$3} has ${moreItems[i].$4} straight sides.',
          '${moreItems[i].$2} $minus ${moreItems[i].$4} = ${moreItems[i].$2 - moreItems[i].$4}.',
          'The ${moreItems[i].$1} has ${moreItems[i].$2 - moreItems[i].$4} more straight sides than the ${moreItems[i].$3}.',
        ],
        hint: 'Subtract the smaller side count from the bigger one.',
      ),
  ];
}

List<MathExercise> _xLengths() {
  const shorterItems = [
    ('pencil', 15, 'crayon', 8),
    ('ribbon', 24, 'string', 19),
    ('book', 28, 'notebook', 22),
    ('stick', 35, 'ruler', 30),
    ('scarf', 70, 'belt', 90),
  ];
  const longestItems = [
    ('rope', 45, 'yarn', 30, 'string', 38),
    ('ribbon', 18, 'lace', 25, 'cord', 20),
    ('paper clip', 4, 'eraser', 6, 'pin', 3),
    ('scarf', 80, 'belt', 65, 'tie', 72),
    ('stick', 50, 'branch', 42, 'twig', 35),
  ];
  const shortestItems = [
    ('crayon', 9, 'pencil', 16, 'pen', 12),
    ('rope', 40, 'yarn', 55, 'string', 48),
    ('book', 26, 'card', 15, 'poster', 60),
    ('ribbon', 21, 'lace', 17, 'cord', 29),
  ];
  String longestOf(List<(String, int)> items) {
    var best = items[0];
    for (final it in items) {
      if (it.$2 > best.$2) best = it;
    }
    return best.$1;
  }

  String shortestOf(List<(String, int)> items) {
    var best = items[0];
    for (final it in items) {
      if (it.$2 < best.$2) best = it;
    }
    return best.$1;
  }

  int biggestOf(List<(String, int)> items) {
    var best = items[0].$2;
    for (final it in items) {
      if (it.$2 > best) best = it.$2;
    }
    return best;
  }

  int smallestOf(List<(String, int)> items) {
    var best = items[0].$2;
    for (final it in items) {
      if (it.$2 < best) best = it.$2;
    }
    return best;
  }

  return [
    for (var i = 0; i < shorterItems.length; i++)
      drill(
        id: 'x1les${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'A ${shorterItems[i].$1} is ${shorterItems[i].$2} cm long. A ${shorterItems[i].$3} is ${shorterItems[i].$4} cm long. Which one is shorter?',
        answerValue: 0,
        answerText: shorterItems[i].$2 < shorterItems[i].$4
            ? shorterItems[i].$1
            : shorterItems[i].$3,
        options: strOptions(
          shorterItems[i].$2 < shorterItems[i].$4
              ? shorterItems[i].$1
              : shorterItems[i].$3,
          [
            shorterItems[i].$2 < shorterItems[i].$4
                ? shorterItems[i].$3
                : shorterItems[i].$1,
            'the same length',
            'neither one',
          ],
          'x1les${i + 1}',
        ),
        steps: [
          'Compare the lengths: ${shorterItems[i].$2} cm and ${shorterItems[i].$4} cm.',
          '${shorterItems[i].$2 < shorterItems[i].$4 ? shorterItems[i].$2 : shorterItems[i].$4} cm is less than ${shorterItems[i].$2 < shorterItems[i].$4 ? shorterItems[i].$4 : shorterItems[i].$2} cm.',
          'The ${shorterItems[i].$2 < shorterItems[i].$4 ? shorterItems[i].$1 : shorterItems[i].$3} is shorter.',
        ],
        hint: 'The smaller number of centimetres is shorter.',
      ),
    for (var i = 0; i < longestItems.length; i++)
      drill(
        id: 'x1lel${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'A ${longestItems[i].$1} is ${longestItems[i].$2} cm long. A ${longestItems[i].$3} is ${longestItems[i].$4} cm long. A ${longestItems[i].$5} is ${longestItems[i].$6} cm long. Which one is the longest?',
        answerValue: 0,
        answerText: longestOf([
          (longestItems[i].$1, longestItems[i].$2),
          (longestItems[i].$3, longestItems[i].$4),
          (longestItems[i].$5, longestItems[i].$6),
        ]),
        options: strOptions(
          longestOf([
            (longestItems[i].$1, longestItems[i].$2),
            (longestItems[i].$3, longestItems[i].$4),
            (longestItems[i].$5, longestItems[i].$6),
          ]),
          [
            longestItems[i].$1 ==
                    longestOf([
                      (longestItems[i].$1, longestItems[i].$2),
                      (longestItems[i].$3, longestItems[i].$4),
                      (longestItems[i].$5, longestItems[i].$6),
                    ])
                ? longestItems[i].$3
                : longestItems[i].$1,
            longestItems[i].$5 ==
                    longestOf([
                      (longestItems[i].$1, longestItems[i].$2),
                      (longestItems[i].$3, longestItems[i].$4),
                      (longestItems[i].$5, longestItems[i].$6),
                    ])
                ? longestItems[i].$3
                : longestItems[i].$5,
            'the same length',
          ],
          'x1lel${i + 1}',
        ),
        steps: [
          'Compare the lengths: ${longestItems[i].$2} cm, ${longestItems[i].$4} cm, and ${longestItems[i].$6} cm.',
          'The biggest length is ${biggestOf([(longestItems[i].$1, longestItems[i].$2), (longestItems[i].$3, longestItems[i].$4), (longestItems[i].$5, longestItems[i].$6)])} cm.',
          'The ${longestOf([(longestItems[i].$1, longestItems[i].$2), (longestItems[i].$3, longestItems[i].$4), (longestItems[i].$5, longestItems[i].$6)])} is the longest.',
        ],
        hint: 'The biggest number of centimetres is the longest.',
      ),
    for (var i = 0; i < shortestItems.length; i++)
      drill(
        id: 'x1let${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'A ${shortestItems[i].$1} is ${shortestItems[i].$2} cm long. A ${shortestItems[i].$3} is ${shortestItems[i].$4} cm long. A ${shortestItems[i].$5} is ${shortestItems[i].$6} cm long. Which one is the shortest?',
        answerValue: 0,
        answerText: shortestOf([
          (shortestItems[i].$1, shortestItems[i].$2),
          (shortestItems[i].$3, shortestItems[i].$4),
          (shortestItems[i].$5, shortestItems[i].$6),
        ]),
        options: strOptions(
          shortestOf([
            (shortestItems[i].$1, shortestItems[i].$2),
            (shortestItems[i].$3, shortestItems[i].$4),
            (shortestItems[i].$5, shortestItems[i].$6),
          ]),
          [
            shortestItems[i].$1 ==
                    shortestOf([
                      (shortestItems[i].$1, shortestItems[i].$2),
                      (shortestItems[i].$3, shortestItems[i].$4),
                      (shortestItems[i].$5, shortestItems[i].$6),
                    ])
                ? shortestItems[i].$3
                : shortestItems[i].$1,
            shortestItems[i].$5 ==
                    shortestOf([
                      (shortestItems[i].$1, shortestItems[i].$2),
                      (shortestItems[i].$3, shortestItems[i].$4),
                      (shortestItems[i].$5, shortestItems[i].$6),
                    ])
                ? shortestItems[i].$3
                : shortestItems[i].$5,
            'the same length',
          ],
          'x1let${i + 1}',
        ),
        steps: [
          'Compare the lengths: ${shortestItems[i].$2} cm, ${shortestItems[i].$4} cm, and ${shortestItems[i].$6} cm.',
          'The smallest length is ${smallestOf([(shortestItems[i].$1, shortestItems[i].$2), (shortestItems[i].$3, shortestItems[i].$4), (shortestItems[i].$5, shortestItems[i].$6)])} cm.',
          'The ${shortestOf([(shortestItems[i].$1, shortestItems[i].$2), (shortestItems[i].$3, shortestItems[i].$4), (shortestItems[i].$5, shortestItems[i].$6)])} is the shortest.',
        ],
        hint: 'The smallest number of centimetres is the shortest.',
      ),
  ];
}

List<String> _xTimeOptions(int h) {
  return [
    '${h == 12 ? 1 : h + 1} o\'clock',
    '${h == 1 ? 12 : h - 1} o\'clock',
    '${(h + 5) % 12 == 0 ? 12 : (h + 5) % 12} o\'clock',
  ];
}

List<MathExercise> _xTimeHour() {
  const storyItems = [
    ('Lunch', 11),
    ('Art class', 2),
    ('Story time', 10),
    ('Gym', 1),
  ];
  const laterHours = [3, 6, 9, 11];
  const earlierHours = [5, 8, 12, 2];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1tis${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            '${storyItems[i].$1} starts when the short hand points to ${storyItems[i].$2} and the long hand points to 12. What time does ${storyItems[i].$1.toLowerCase()} start?',
        answerValue: storyItems[i].$2.toDouble(),
        answerText: '${storyItems[i].$2} o\'clock',
        options: strOptions(
          '${storyItems[i].$2} o\'clock',
          _xTimeOptions(storyItems[i].$2),
          'x1tis${i + 1}',
        ),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to ${storyItems[i].$2}.',
          '${storyItems[i].$1} starts at ${storyItems[i].$2} o\'clock.',
        ],
        hint: 'The short hand tells the hour.',
      ),
    for (var i = 0; i < laterHours.length; i++)
      drill(
        id: 'x1til${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'It is ${laterHours[i]} o\'clock. What time will it be in 1 hour?',
        answerValue: (laterHours[i] == 12 ? 1 : laterHours[i] + 1).toDouble(),
        answerText: '${laterHours[i] == 12 ? 1 : laterHours[i] + 1} o\'clock',
        options: strOptions(
          '${laterHours[i] == 12 ? 1 : laterHours[i] + 1} o\'clock',
          _xTimeOptions(laterHours[i] == 12 ? 1 : laterHours[i] + 1),
          'x1til${i + 1}',
        ),
        steps: [
          'One hour later, the hour goes up by 1.',
          '${laterHours[i]} + 1 = ${laterHours[i] + 1}.',
          'The time will be ${laterHours[i] == 12 ? 1 : laterHours[i] + 1} o\'clock.',
        ],
        hint: 'Count the hour up by 1.',
      ),
    for (var i = 0; i < earlierHours.length; i++)
      drill(
        id: 'x1tie${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'It is ${earlierHours[i]} o\'clock. What time was it 1 hour ago?',
        answerValue: (earlierHours[i] == 1 ? 12 : earlierHours[i] - 1).toDouble(),
        answerText: '${earlierHours[i] == 1 ? 12 : earlierHours[i] - 1} o\'clock',
        options: strOptions(
          '${earlierHours[i] == 1 ? 12 : earlierHours[i] - 1} o\'clock',
          _xTimeOptions(earlierHours[i] == 1 ? 12 : earlierHours[i] - 1),
          'x1tie${i + 1}',
        ),
        steps: [
          'One hour ago, the hour goes down by 1.',
          '${earlierHours[i]} $minus 1 = ${earlierHours[i] - 1}.',
          'The time was ${earlierHours[i] == 1 ? 12 : earlierHours[i] - 1} o\'clock.',
        ],
        hint: 'Count the hour back by 1.',
      ),
  ];
}

String _xCoinPhrase(String coin, int count) {
  final text = List<String>.filled(count, 'a $coin').join(' and ');
  return '${text[0].toUpperCase()}${text.substring(1)}';
}

List<MathExercise> _xCoinValues() {
  const storyItems = [
    ('Sam', 'quarter', 25),
    ('Mia', 'dime', 10),
    ('Ava', 'toonie', 200),
    ('Ben', 'nickel', 5),
    ('Zoe', 'loonie', 100),
  ];
  const moreItems = [
    ('quarter', 25, 'dime', 10),
    ('loonie', 100, 'quarter', 25),
    ('dime', 10, 'nickel', 5),
    ('toonie', 200, 'loonie', 100),
    ('quarter', 25, 'nickel', 5),
  ];
  const repeatItems = [
    ('dime', 10, 3),
    ('nickel', 5, 4),
    ('quarter', 25, 2),
    ('dime', 10, 5),
  ];
  return [
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1cvs${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question:
            '${storyItems[i].$1} finds one ${storyItems[i].$2} on the ground. How many cents did ${storyItems[i].$1} find?',
        answerValue: storyItems[i].$3.toDouble(),
        options: numOptions(
          storyItems[i].$3.toDouble(),
          [5, -5, 10, -10],
          'x1cvs${i + 1}',
        ),
        steps: [
          'One ${storyItems[i].$2} is worth ${storyItems[i].$3} cents.',
          '${storyItems[i].$1} found ${storyItems[i].$3} cents.',
        ],
        hint: 'Each coin has its own value in cents.',
      ),
    for (var i = 0; i < moreItems.length; i++)
      drill(
        id: 'x1cvm${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question:
            'How many cents more is one ${moreItems[i].$1} worth than one ${moreItems[i].$3}?',
        answerValue: (moreItems[i].$2 - moreItems[i].$4).toDouble(),
        options: numOptions(
          (moreItems[i].$2 - moreItems[i].$4).toDouble(),
          [5, -5, 10, -10],
          'x1cvm${i + 1}',
        ),
        steps: [
          'A ${moreItems[i].$1} is worth ${moreItems[i].$2} cents and a ${moreItems[i].$3} is worth ${moreItems[i].$4} cents.',
          '${moreItems[i].$2} $minus ${moreItems[i].$4} = ${moreItems[i].$2 - moreItems[i].$4}.',
          'A ${moreItems[i].$1} is worth ${moreItems[i].$2 - moreItems[i].$4} cents more.',
        ],
        hint: 'Find each value, then subtract.',
      ),
    for (var i = 0; i < repeatItems.length; i++)
      drill(
        id: 'x1cvr${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question:
            '${_xCoinPhrase(repeatItems[i].$1, repeatItems[i].$3)} are worth how many cents in all?',
        answerValue: (repeatItems[i].$2 * repeatItems[i].$3).toDouble(),
        options: numOptions(
          (repeatItems[i].$2 * repeatItems[i].$3).toDouble(),
          [5, -5, 10, -10],
          'x1cvr${i + 1}',
        ),
        steps: [
          'One ${repeatItems[i].$1} is worth ${repeatItems[i].$2} cents.',
          '${repeatItems[i].$3} × ${repeatItems[i].$2} = ${repeatItems[i].$2 * repeatItems[i].$3}.',
          'In all, the coins are worth ${repeatItems[i].$2 * repeatItems[i].$3} cents.',
        ],
        hint: 'Add the same coin value over and over, or multiply.',
      ),
  ];
}

List<MathExercise> _xAddCoins() {
  const threeItems = [
    ('nickel', 5, 'dime', 10, 'quarter', 25),
    ('loonie', 100, 'quarter', 25, 'dime', 10),
    ('toonie', 200, 'loonie', 100, 'quarter', 25),
    ('dime', 10, 'nickel', 5, 'loonie', 100),
  ];
  const storyItems = [
    ('Sam', 'quarter', 25, 'dime', 10),
    ('Mia', 'nickel', 5, 'quarter', 25),
    ('Ava', 'loonie', 100, 'dime', 10),
    ('Ben', 'dime', 10, 'nickel', 5),
  ];
  const spendItems = [
    ('loonie', 100, 'quarter', 25),
    ('toonie', 200, 'loonie', 100),
    ('quarter', 25, 'dime', 10),
    ('loonie', 100, 'dime', 10),
  ];
  return [
    for (var i = 0; i < threeItems.length; i++)
      drill(
        id: 'x1act${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'You have one ${threeItems[i].$1}, one ${threeItems[i].$3}, and one ${threeItems[i].$5}. How many cents do you have in all?',
        answerValue:
            (threeItems[i].$2 + threeItems[i].$4 + threeItems[i].$6)
                .toDouble(),
        options: numOptions(
          (threeItems[i].$2 + threeItems[i].$4 + threeItems[i].$6)
              .toDouble(),
          [5, -5, 10, -10],
          'x1act${i + 1}',
        ),
        steps: [
          'A ${threeItems[i].$1} is worth ${threeItems[i].$2} cents, a ${threeItems[i].$3} is worth ${threeItems[i].$4} cents, and a ${threeItems[i].$5} is worth ${threeItems[i].$6} cents.',
          'Add them: ${threeItems[i].$2} + ${threeItems[i].$4} = ${threeItems[i].$2 + threeItems[i].$4}, and ${threeItems[i].$2 + threeItems[i].$4} + ${threeItems[i].$6} = ${threeItems[i].$2 + threeItems[i].$4 + threeItems[i].$6}.',
          'In all, you have ${threeItems[i].$2 + threeItems[i].$4 + threeItems[i].$6} cents.',
        ],
        hint: 'Find the value of each coin, then add.',
      ),
    for (var i = 0; i < storyItems.length; i++)
      drill(
        id: 'x1acs${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            '${storyItems[i].$1} has one ${storyItems[i].$2}. ${storyItems[i].$1} finds one ${storyItems[i].$4}. How many cents does ${storyItems[i].$1} have now?',
        answerValue: (storyItems[i].$3 + storyItems[i].$5).toDouble(),
        options: numOptions(
          (storyItems[i].$3 + storyItems[i].$5).toDouble(),
          [5, -5, 10, -10],
          'x1acs${i + 1}',
        ),
        steps: [
          'A ${storyItems[i].$2} is worth ${storyItems[i].$3} cents and a ${storyItems[i].$4} is worth ${storyItems[i].$5} cents.',
          '${storyItems[i].$3} + ${storyItems[i].$5} = ${storyItems[i].$3 + storyItems[i].$5}.',
          '${storyItems[i].$1} has ${storyItems[i].$3 + storyItems[i].$5} cents now.',
        ],
        hint: 'Find the value of each coin, then add.',
      ),
    for (var i = 0; i < spendItems.length; i++)
      drill(
        id: 'x1acp${i + 1}',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'You have one ${spendItems[i].$1}. You spend one ${spendItems[i].$3}. How many cents do you have left?',
        answerValue: (spendItems[i].$2 - spendItems[i].$4).toDouble(),
        options: numOptions(
          (spendItems[i].$2 - spendItems[i].$4).toDouble(),
          [5, -5, 10, -10],
          'x1acp${i + 1}',
        ),
        steps: [
          'A ${spendItems[i].$1} is worth ${spendItems[i].$2} cents and a ${spendItems[i].$3} is worth ${spendItems[i].$4} cents.',
          '${spendItems[i].$2} $minus ${spendItems[i].$4} = ${spendItems[i].$2 - spendItems[i].$4}.',
          'You have ${spendItems[i].$2 - spendItems[i].$4} cents left.',
        ],
        hint: 'Spending means taking the spent value away.',
      ),
  ];
}
