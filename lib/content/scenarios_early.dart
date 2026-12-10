// Scenario sets for grades 1 to 3. Each set tells one short
// everyday story and asks 5 questions that use the topic skill
// inside that story. Answers are computed in code with the
// builders, never typed twice. All user facing text avoids
// dashes. The maths minus sign is U+2212, written as $minus.

import '../models.dart';
import 'builders.dart';

final List<ScenarioSet> earlyScenarios = [
  // Grade 1, Number, Counting to 50
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Counting to 50',
    title: 'Shells at the Beach',
    story:
        'Mia is at the beach with her mom on a warm day. They collect shells in a bucket and count every shell they find. Counting carefully helps them know how big their collection grows.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_001',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            'Mia has counted 23 shells in her bucket. She finds 1 more shell. How many shells are in the bucket now?',
        answerValue: 23 + 1,
        steps: [
          'Start at 23.',
          'Count 1 more: ${23 + 1}.',
          'There are ${23 + 1} shells in the bucket now.',
        ],
        hint: 'Count on 1 from 23.',
      ),
      wordProblem(
        id: 'scn_early_g1_002',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            'Mia counts her shells out loud: 34, 35, 36. What number does she say next?',
        answerValue: 36 + 1,
        steps: [
          'The numbers go up by 1 each time.',
          'After 36 comes ${36 + 1}.',
          'Mia says ${36 + 1} next.',
        ],
        hint: 'The next number is 1 more than 36.',
      ),
      wordProblem(
        id: 'scn_early_g1_003',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            'Tom has 41 shells. He finds 3 more shells in the sand. How many shells does Tom have now?',
        answerValue: 41 + 3,
        steps: [
          'Start at 41.',
          'Count on 3: 42, 43, ${41 + 3}.',
          'Tom has ${41 + 3} shells now.',
        ],
        hint: 'Count on from 41 three times.',
      ),
      wordProblem(
        id: 'scn_early_g1_004',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            'A bucket holds 48 shells. Mia puts 1 more shell into the bucket. How many shells are in the bucket now?',
        answerValue: 48 + 1,
        steps: [
          'Start at 48.',
          'One more than 48 is ${48 + 1}.',
          'There are ${48 + 1} shells in the bucket now.',
        ],
        hint: 'One more than 48 comes right after it.',
      ),
      wordProblem(
        id: 'scn_early_g1_005',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        question:
            'There are 37 birds on the sand. Then 2 more birds land beside them. How many birds are on the sand now?',
        answerValue: 37 + 2,
        steps: [
          'Start at 37.',
          'Count on 2: 38, ${37 + 2}.',
          'There are ${37 + 2} birds on the sand now.',
        ],
        hint: 'Count on 2 from 37.',
      ),
    ],
  ),
  // Grade 1, Number, Counting backwards
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Counting backwards',
    title: 'The Rocket Countdown',
    story:
        'Ben and Nora play rocket ships in the backyard. They count backwards to blast off, and they count backwards again when they climb down the porch steps one at a time.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_006',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            'Nora stands on step 18 of the porch stairs. What number is on the step right below her?',
        answerValue: 18 - 1,
        steps: [
          'Counting backwards means each number is 1 less.',
          'One less than 18 is ${18 - 1}.',
          'The step below is number ${18 - 1}.',
        ],
        hint: 'Count back 1 from 18.',
      ),
      wordProblem(
        id: 'scn_early_g1_007',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            'The rocket count starts at 12. Ben counts back 3 numbers. What number does he land on?',
        answerValue: 12 - 3,
        steps: [
          'Start at 12.',
          'Count back 3: 11, 10, ${12 - 3}.',
          'Ben lands on ${12 - 3}.',
        ],
        hint: 'Count back from 12 three times.',
      ),
      wordProblem(
        id: 'scn_early_g1_008',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            'The captain calls out 30 and asks for the number that comes right before it. What number comes right before 30?',
        answerValue: 30 - 1,
        steps: [
          'The number before a number is 1 less.',
          'One less than 30 is ${30 - 1}.',
          'The number before 30 is ${30 - 1}.',
        ],
        hint: 'Take 1 away from 30.',
      ),
      wordProblem(
        id: 'scn_early_g1_009',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            'Eli counts back from 20 as he hands out paper stars: 19, 18, 17, 16. How many stars has he handed out?',
        answerValue: 20 - 16,
        steps: [
          'Count the numbers Eli said: 19, 18, 17, 16.',
          'That is 4 numbers.',
          'Eli has handed out ${20 - 16} stars.',
        ],
        hint: 'Count how many numbers he said.',
      ),
      wordProblem(
        id: 'scn_early_g1_010',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        question:
            'A frog hops down from lily pad 15 to lily pad 11, one pad at a time. How many hops does the frog make?',
        answerValue: 15 - 11,
        steps: [
          'Count the hops: 15 to 14, 14 to 13, 13 to 12, 12 to 11.',
          'That is 4 hops.',
          'The frog makes ${15 - 11} hops.',
        ],
        hint: 'Count each hop down from 15 to 11.',
      ),
    ],
  ),
  // Grade 1, Number, Skip counting
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Skip counting',
    title: 'Stepping Stones',
    story:
        'A frog hops across the stepping stones in a garden pond. Sometimes it hops by 2s, sometimes by 5s, and sometimes by 10s. Skip counting helps the frog move fast.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_011',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'The frog hops by 2s: 2, 4, 6. What number does it land on next?',
        answerValue: 6 + 2,
        steps: [
          'Each hop adds 2.',
          'After 6 comes 6 + 2 = ${6 + 2}.',
          'The frog lands on ${6 + 2} next.',
        ],
        hint: 'Add 2 to the last number.',
      ),
      wordProblem(
        id: 'scn_early_g1_012',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Mom counts balloons by 5s as she ties them: 5, 10, 15. What number does she say next?',
        answerValue: 15 + 5,
        steps: [
          'Each count adds 5.',
          'After 15 comes 15 + 5 = ${15 + 5}.',
          'Mom says ${15 + 5} next.',
        ],
        hint: 'Add 5 to 15.',
      ),
      wordProblem(
        id: 'scn_early_g1_013',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'The big stones are counted by 10s: 10, 20, 30. What number comes next?',
        answerValue: 30 + 10,
        steps: [
          'Each count adds 10.',
          'After 30 comes 30 + 10 = ${30 + 10}.',
          'The next number is ${30 + 10}.',
        ],
        hint: 'Add 10 to 30.',
      ),
      wordProblem(
        id: 'scn_early_g1_014',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'There are 4 pairs of mittens drying by the door. Count by 2s to find how many mittens there are in all.',
        answerValue: 4 * 2,
        steps: [
          'Each pair has 2 mittens.',
          'Count by 2s four times: 2, 4, 6, ${4 * 2}.',
          'There are ${4 * 2} mittens in all.',
        ],
        hint: 'Count 2, 4, 6, and one more jump of 2.',
      ),
      wordProblem(
        id: 'scn_early_g1_015',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Sam counts his jumps by 2s. He makes 6 jumps and says a new number for each jump. What is the last number he says?',
        answerValue: 6 * 2,
        steps: [
          'Count by 2s six times: 2, 4, 6, 8, 10, ${6 * 2}.',
          'The last number is ${6 * 2}.',
          'Sam says ${6 * 2} last.',
        ],
        hint: 'Keep adding 2 until you have counted 6 jumps.',
      ),
    ],
  ),
  // Grade 1, Number, Adding within 20
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Adding within 20',
    title: 'Snack Time Fruit',
    story:
        'It is snack time at home. Dad puts fruit on plates for Mia and her little brother, and Mia helps count how much fruit they have together.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_016',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'Mia has 8 apple slices. Dad gives her 4 more slices. How many apple slices does Mia have now?',
        answerValue: 8 + 4,
        steps: [
          'Start at 8.',
          'Count on 4: 9, 10, 11, ${8 + 4}.',
          'Mia has ${8 + 4} apple slices now.',
        ],
        hint: 'Start at 8 and count on 4.',
      ),
      wordProblem(
        id: 'scn_early_g1_017',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'A bowl has 7 grapes. Mia adds 6 more grapes. How many grapes are in the bowl now?',
        answerValue: 7 + 6,
        steps: [
          'Start at 7.',
          'Count on 6: 8, 9, 10, 11, 12, ${7 + 6}.',
          'There are ${7 + 6} grapes in the bowl now.',
        ],
        hint: 'Start at 7 and count on 6.',
      ),
      wordProblem(
        id: 'scn_early_g1_018',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'Mia picks 9 strawberries. Her brother picks 5 strawberries. How many strawberries do they have together?',
        answerValue: 9 + 5,
        steps: [
          'Put the two groups together.',
          'Start at 9 and count on 5: 10, 11, 12, 13, ${9 + 5}.',
          'They have ${9 + 5} strawberries together.',
        ],
        hint: 'Count on from the bigger number, 9.',
      ),
      wordProblem(
        id: 'scn_early_g1_019',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'There are 6 crackers on a plate. Dad puts 6 more crackers on the plate. How many crackers are on the plate now?',
        answerValue: 6 + 6,
        steps: [
          'Start at 6.',
          'Count on 6: 7, 8, 9, 10, 11, ${6 + 6}.',
          'There are ${6 + 6} crackers on the plate now.',
        ],
        hint: '6 and 6 make a double.',
      ),
      wordProblem(
        id: 'scn_early_g1_020',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        question:
            'A snack box holds 11 raisins. Mom adds 7 more raisins. How many raisins are in the box now?',
        answerValue: 11 + 7,
        steps: [
          'Start at 11.',
          'Count on 7: 12, 13, 14, 15, 16, 17, ${11 + 7}.',
          'There are ${11 + 7} raisins in the box now.',
        ],
        hint: 'Start at 11 and count on 7.',
      ),
    ],
  ),
  // Grade 1, Number, Subtracting within 20
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Subtracting within 20',
    title: 'Cookies for Friends',
    story:
        'Grandma bakes cookies and puts them on a tray. Friends come to visit, and each friend takes a cookie. Counting back shows how many cookies are left.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_021',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'There are 14 cookies on the tray. Friends eat 6 cookies. How many cookies are left?',
        answerValue: 14 - 6,
        steps: [
          'Start at 14.',
          'Count back 6: 13, 12, 11, 10, 9, ${14 - 6}.',
          'There are ${14 - 6} cookies left.',
        ],
        hint: 'Count back 6 from 14.',
      ),
      wordProblem(
        id: 'scn_early_g1_022',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'A tray holds 12 cookies. Ana takes 5 cookies for her family. How many cookies stay on the tray?',
        answerValue: 12 - 5,
        steps: [
          'Start at 12.',
          'Count back 5: 11, 10, 9, 8, ${12 - 5}.',
          '${12 - 5} cookies stay on the tray.',
        ],
        hint: 'Take 5 away from 12.',
      ),
      wordProblem(
        id: 'scn_early_g1_023',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'Grandma bakes 17 cookies. The kids eat 8 cookies at snack time. How many cookies are left?',
        answerValue: 17 - 8,
        steps: [
          'Start at 17.',
          'Count back 8: 16, 15, 14, 13, 12, 11, 10, ${17 - 8}.',
          'There are ${17 - 8} cookies left.',
        ],
        hint: 'Count back 8 from 17.',
      ),
      wordProblem(
        id: 'scn_early_g1_024',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'There are 19 cookies in a tin. Ben puts 9 cookies on a plate. How many cookies are still in the tin?',
        answerValue: 19 - 9,
        steps: [
          'Start at 19.',
          'Take away 9: 19 $minus 9 = ${19 - 9}.',
          'There are ${19 - 9} cookies still in the tin.',
        ],
        hint: 'Think of 19 take away 9.',
      ),
      wordProblem(
        id: 'scn_early_g1_025',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        question:
            'A plate has 15 cookies. Three friends each take 1 cookie. How many cookies are on the plate now?',
        answerValue: 15 - 3,
        steps: [
          'Three friends take 3 cookies in all.',
          'Count back 3 from 15: 14, 13, ${15 - 3}.',
          'There are ${15 - 3} cookies on the plate now.',
        ],
        hint: 'Take 3 away from 15.',
      ),
    ],
  ),
  // Grade 1, Number, Composing numbers
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Composing numbers',
    title: 'Building with Blocks',
    story:
        'Leo and Sofia build towers with blocks on the living room floor. Every tower is made from two parts, and they figure out the missing part each time.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_026',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'Leo builds a tower of 10 blocks. He uses 6 red blocks. How many blue blocks does he need?',
        answerValue: 10 - 6,
        steps: [
          'The whole tower is 10 blocks.',
          'Take away the red part: 10 $minus 6 = ${10 - 6}.',
          'Leo needs ${10 - 6} blue blocks.',
        ],
        hint: 'Take the part you know away from 10.',
      ),
      wordProblem(
        id: 'scn_early_g1_027',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'A tower has 13 blocks. Ten of the blocks are big. How many blocks are small?',
        answerValue: 13 - 10,
        steps: [
          'The whole tower is 13 blocks.',
          'Take away the big part: 13 $minus 10 = ${13 - 10}.',
          '${13 - 10} blocks are small.',
        ],
        hint: 'Take 10 away from 13.',
      ),
      wordProblem(
        id: 'scn_early_g1_028',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'Sofia makes the number 8 with snap cubes. One part is 3. What is the other part?',
        answerValue: 8 - 3,
        steps: [
          'The whole number is 8.',
          'Take away the part you know: 8 $minus 3 = ${8 - 3}.',
          'The other part is ${8 - 3}.',
        ],
        hint: 'What goes with 3 to make 8?',
      ),
      wordProblem(
        id: 'scn_early_g1_029',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'A bridge is made of 16 blocks. One part of the bridge has 10 blocks. How many blocks are in the other part?',
        answerValue: 16 - 10,
        steps: [
          'The whole bridge is 16 blocks.',
          'Take away 10: 16 $minus 10 = ${16 - 10}.',
          'The other part has ${16 - 10} blocks.',
        ],
        hint: '16 is 10 and how many more?',
      ),
      wordProblem(
        id: 'scn_early_g1_030',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        question:
            'Leo makes the number 12 with two colours of blocks. One part is 7. What is the other part?',
        answerValue: 12 - 7,
        steps: [
          'The whole number is 12.',
          'Take away the part you know: 12 $minus 7 = ${12 - 7}.',
          'The other part is ${12 - 7}.',
        ],
        hint: 'Count up from 7 to 12.',
      ),
    ],
  ),
  // Grade 1, Number, Equal sharing
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.number,
    topic: 'Equal sharing',
    title: 'Sharing the Snack Bowl',
    story:
        'Four cousins visit on a rainy day. They share every snack fairly, giving 1 to each person again and again until the bowl is empty.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_031',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            'There are 12 grapes to share equally among 3 cousins. How many grapes does each cousin get?',
        answerValue: (12 ~/ 3).toDouble(),
        steps: [
          'Give 1 grape to each cousin, again and again.',
          'Each cousin ends up with 4 grapes, and 3 groups of 4 make 12.',
          'Each cousin gets ${12 ~/ 3} grapes.',
        ],
        hint: 'Deal the grapes out 1 at a time to each cousin.',
      ),
      wordProblem(
        id: 'scn_early_g1_032',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            'Two cousins share 10 crackers equally. How many crackers does each cousin get?',
        answerValue: (10 ~/ 2).toDouble(),
        steps: [
          'Give 1 cracker to each cousin, again and again.',
          'Each cousin ends up with 5 crackers, and 2 groups of 5 make 10.',
          'Each cousin gets ${10 ~/ 2} crackers.',
        ],
        hint: 'Split 10 into 2 equal groups.',
      ),
      wordProblem(
        id: 'scn_early_g1_033',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            'Eight berries are shared equally among 4 cousins. How many berries does each cousin get?',
        answerValue: (8 ~/ 4).toDouble(),
        steps: [
          'Give 1 berry to each cousin, again and again.',
          'Each cousin ends up with 2 berries, and 4 groups of 2 make 8.',
          'Each cousin gets ${8 ~/ 4} berries.',
        ],
        hint: 'Make 4 equal groups from 8.',
      ),
      wordProblem(
        id: 'scn_early_g1_034',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            'Two cousins share 14 orange slices equally. How many slices does each cousin get?',
        answerValue: (14 ~/ 2).toDouble(),
        steps: [
          'Give 1 slice to each cousin, again and again.',
          'Each cousin ends up with 7 slices, and 2 groups of 7 make 14.',
          'Each cousin gets ${14 ~/ 2} slices.',
        ],
        hint: 'Split 14 into 2 equal groups.',
      ),
      wordProblem(
        id: 'scn_early_g1_035',
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        question:
            'Fifteen strawberries are shared equally among 5 cousins. How many strawberries does each cousin get?',
        answerValue: (15 ~/ 5).toDouble(),
        steps: [
          'Give 1 strawberry to each cousin, again and again.',
          'Each cousin ends up with 3 strawberries, and 5 groups of 3 make 15.',
          'Each cousin gets ${15 ~/ 5} strawberries.',
        ],
        hint: 'Make 5 equal groups from 15.',
      ),
    ],
  ),
  // Grade 1, Algebra, Repeating patterns
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.algebra,
    topic: 'Repeating patterns',
    title: 'The Bead Necklace',
    story:
        'Ana makes a bead necklace for her friend. She strings the beads in a pattern that repeats again and again, and she has to pick the right bead every time.',
    questions: [
      drill(
        id: 'scn_early_g1_036',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'The beads go red, blue, red, blue. What colour bead comes next?',
        answerValue: 0,
        answerText: 'red',
        options: strOptions('red', ['blue', 'green', 'yellow'], 'scn_early_g1_036'),
        steps: [
          'The part that repeats is red, blue.',
          'After blue, the pattern starts again with red.',
          'The next bead is red.',
        ],
        hint: 'Find the part that repeats.',
      ),
      drill(
        id: 'scn_early_g1_037',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'The beads go star, star, moon, star, star. What bead comes next?',
        answerValue: 0,
        answerText: 'moon',
        options: strOptions('moon', ['star', 'sun', 'heart'], 'scn_early_g1_037'),
        steps: [
          'The part that repeats is star, star, moon.',
          'After star, star comes the moon.',
          'The next bead is moon.',
        ],
        hint: 'The repeating part has 3 beads.',
      ),
      drill(
        id: 'scn_early_g1_038',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'Ana does a clapping game: clap, stomp, clap, stomp. What does she do next?',
        answerValue: 0,
        answerText: 'clap',
        options: strOptions('clap', ['stomp', 'jump', 'spin'], 'scn_early_g1_038'),
        steps: [
          'The part that repeats is clap, stomp.',
          'After stomp, the pattern starts again.',
          'Ana does clap next.',
        ],
        hint: 'The pattern starts over after stomp.',
      ),
      drill(
        id: 'scn_early_g1_039',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'The beads go circle, square, triangle, circle, square. What bead comes next?',
        answerValue: 0,
        answerText: 'triangle',
        options:
            strOptions('triangle', ['circle', 'square', 'star'], 'scn_early_g1_039'),
        steps: [
          'The part that repeats is circle, square, triangle.',
          'After circle, square comes the triangle.',
          'The next bead is triangle.',
        ],
        hint: 'The repeating part has 3 beads.',
      ),
      drill(
        id: 'scn_early_g1_040',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        question:
            'The beads go big, small, big, small. What size bead comes next?',
        answerValue: 0,
        answerText: 'big',
        options: strOptions('big', ['small', 'tiny', 'long'], 'scn_early_g1_040'),
        steps: [
          'The part that repeats is big, small.',
          'After small, the pattern starts again with big.',
          'The next bead is big.',
        ],
        hint: 'Find the part that repeats.',
      ),
    ],
  ),
  // Grade 1, Algebra, Number patterns
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.algebra,
    topic: 'Number patterns',
    title: 'Garden Stepping Numbers',
    story:
        'Numbers are painted on the stones in Grandpa\'s garden path. Each row of stones follows a pattern, and the last stone in each row is blank.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_041',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'One row of stones reads 3, 5, 7, and then a blank stone. What number goes on the blank stone?',
        answerValue: 7 + 2,
        steps: [
          'Each number is 2 more than the one before it.',
          'Add 2 to the last number: 7 + 2 = ${7 + 2}.',
          'The blank stone gets ${7 + 2}.',
        ],
        hint: 'How much does each number grow?',
      ),
      wordProblem(
        id: 'scn_early_g1_042',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'Another row reads 20, 18, 16, and then a blank stone. What number goes on the blank stone?',
        answerValue: 16 - 2,
        steps: [
          'Each number is 2 less than the one before it.',
          'Take 2 from the last number: 16 $minus 2 = ${16 - 2}.',
          'The blank stone gets ${16 - 2}.',
        ],
        hint: 'The numbers are going down by the same amount.',
      ),
      wordProblem(
        id: 'scn_early_g1_043',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A row by the flowers reads 5, 10, 15, and then a blank stone. What number goes on the blank stone?',
        answerValue: 15 + 5,
        steps: [
          'Each number is 5 more than the one before it.',
          'Add 5 to the last number: 15 + 5 = ${15 + 5}.',
          'The blank stone gets ${15 + 5}.',
        ],
        hint: 'Count the jumps between the numbers.',
      ),
      wordProblem(
        id: 'scn_early_g1_044',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A row reads 12, 14, 16, and then a blank stone. What number goes on the blank stone?',
        answerValue: 16 + 2,
        steps: [
          'Each number is 2 more than the one before it.',
          'Add 2 to the last number: 16 + 2 = ${16 + 2}.',
          'The blank stone gets ${16 + 2}.',
        ],
        hint: 'Each stone adds the same amount.',
      ),
      wordProblem(
        id: 'scn_early_g1_045',
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'The last row reads 30, 25, 20, and then a blank stone. What number goes on the blank stone?',
        answerValue: 20 - 5,
        steps: [
          'Each number is 5 less than the one before it.',
          'Take 5 from the last number: 20 $minus 5 = ${20 - 5}.',
          'The blank stone gets ${20 - 5}.',
        ],
        hint: 'The numbers shrink by 5 each time.',
      ),
    ],
  ),
  // Grade 1, Data, Sorting and counting
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.data,
    topic: 'Sorting and counting',
    title: 'Sorting the Button Box',
    story:
        'Ana helps her mom sort a box of buttons into piles by colour. After sorting, they count each pile to see which colour they have most.',
    questions: [
      drill(
        id: 'scn_early_g1_046',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'Ana sorts the buttons into piles: 6 red, 4 blue, and 9 green. Which colour has the most buttons?',
        answerValue: 0,
        answerText: 'green',
        options: strOptions('green', ['red', 'blue', 'yellow'], 'scn_early_g1_046'),
        steps: [
          'Compare the counts: 6, 4, and 9.',
          'The biggest count is 9.',
          'The green pile has the most buttons.',
        ],
        hint: 'Look for the biggest count.',
      ),
      drill(
        id: 'scn_early_g1_047',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'The red pile has 6 buttons and the blue pile has 4 buttons. How many buttons are in the two piles together?',
        answerValue: 6 + 4,
        options: numOptions((6 + 4).toDouble(), [1, -1, 2], 'scn_early_g1_047'),
        steps: [
          'Add the two piles: 6 + 4 = ${6 + 4}.',
          'The two piles have ${6 + 4} buttons together.',
          'The answer is ${6 + 4}.',
        ],
        hint: 'Add the red count and the blue count.',
      ),
      drill(
        id: 'scn_early_g1_048',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'The green pile has 9 buttons and the blue pile has 4 buttons. How many more buttons are in the green pile?',
        answerValue: 9 - 4,
        options: numOptions((9 - 4).toDouble(), [1, -1, 2], 'scn_early_g1_048'),
        steps: [
          'Take the smaller count from the bigger count: 9 $minus 4 = ${9 - 4}.',
          'The green pile has ${9 - 4} more buttons.',
          'The answer is ${9 - 4}.',
        ],
        hint: 'Subtract the blue count from the green count.',
      ),
      drill(
        id: 'scn_early_g1_049',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'Ana finds 3 more green buttons under the table and adds them to the green pile of 9. How many green buttons are there now?',
        answerValue: 9 + 3,
        options: numOptions((9 + 3).toDouble(), [1, -1, 2], 'scn_early_g1_049'),
        steps: [
          'Add the new buttons: 9 + 3 = ${9 + 3}.',
          'There are ${9 + 3} green buttons now.',
          'The answer is ${9 + 3}.',
        ],
        hint: 'Add 3 to the green count.',
      ),
      drill(
        id: 'scn_early_g1_050',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        question:
            'The piles are 6 red, 4 blue, and 9 green. Which colour has the fewest buttons?',
        answerValue: 0,
        answerText: 'blue',
        options: strOptions('blue', ['red', 'green', 'yellow'], 'scn_early_g1_050'),
        steps: [
          'Compare the counts: 6, 4, and 9.',
          'The smallest count is 4.',
          'The blue pile has the fewest buttons.',
        ],
        hint: 'Look for the smallest count.',
      ),
    ],
  ),
  // Grade 1, Data, Reading a pictograph
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.data,
    topic: 'Reading a pictograph',
    title: 'Pets on Our Street',
    story:
        'The kids on Ana\'s street made a pictograph of their pets. Each picture stands for 1 pet. The dog row has 5 pictures, the cat row has 3 pictures, and the fish row has 4 pictures.',
    questions: [
      drill(
        id: 'scn_early_g1_051',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many dogs are shown on the pictograph?',
        answerValue: 5,
        options: numOptions(5, [1, -1, 2], 'scn_early_g1_051'),
        steps: [
          'Each picture stands for 1 pet.',
          'Count the pictures in the dog row: 5.',
          'There are 5 dogs.',
        ],
        hint: 'Count the pictures in the dog row.',
      ),
      drill(
        id: 'scn_early_g1_052',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many cats are shown on the pictograph?',
        answerValue: 3,
        options: numOptions(3, [1, -1, 2], 'scn_early_g1_052'),
        steps: [
          'Each picture stands for 1 pet.',
          'Count the pictures in the cat row: 3.',
          'There are 3 cats.',
        ],
        hint: 'Count the pictures in the cat row.',
      ),
      drill(
        id: 'scn_early_g1_053',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many more dogs than cats are shown?',
        answerValue: 5 - 3,
        options: numOptions((5 - 3).toDouble(), [1, -1, 2], 'scn_early_g1_053'),
        steps: [
          'Dogs: 5. Cats: 3.',
          'Take the cat count from the dog count: 5 $minus 3 = ${5 - 3}.',
          'There are ${5 - 3} more dogs than cats.',
        ],
        hint: 'Subtract the cat row from the dog row.',
      ),
      drill(
        id: 'scn_early_g1_054',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many pets are shown in all?',
        answerValue: 5 + 3 + 4,
        options: numOptions((5 + 3 + 4).toDouble(), [1, -1, 2], 'scn_early_g1_054'),
        steps: [
          'Add the rows: 5 + 3 + 4.',
          '5 + 3 = 8, and 8 + 4 = ${5 + 3 + 4}.',
          'There are ${5 + 3 + 4} pets in all.',
        ],
        hint: 'Add all three rows together.',
      ),
      drill(
        id: 'scn_early_g1_055',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'Which pet is shown the most on the pictograph?',
        answerValue: 0,
        answerText: 'dogs',
        options: strOptions('dogs', ['cats', 'fish', 'birds'], 'scn_early_g1_055'),
        steps: [
          'Compare the rows: dogs 5, cats 3, fish 4.',
          'The biggest row is the dog row.',
          'The pet shown the most is dogs.',
        ],
        hint: 'Find the row with the most pictures.',
      ),
    ],
  ),
  // Grade 1, Data, Reading a tally chart
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.data,
    topic: 'Reading a tally chart',
    title: 'Bird Watching Tally',
    story:
        'Ben and Zoe watch birds at the park and make a tally chart. Ben has 5 tally marks for robins, Zoe has 8 tally marks for blue jays, and Ben has 3 tally marks for ducks.',
    questions: [
      drill(
        id: 'scn_early_g1_056',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a tally chart',
        question: 'How many robins did Ben count on the tally chart?',
        answerValue: 5,
        options: numOptions(5, [1, -1, 2], 'scn_early_g1_056'),
        steps: [
          'Each tally mark stands for 1 bird.',
          'Count the marks beside robins: 5.',
          'Ben counted 5 robins.',
        ],
        hint: 'Each mark stands for 1 bird.',
      ),
      drill(
        id: 'scn_early_g1_057',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a tally chart',
        question: 'How many blue jays did Zoe count?',
        answerValue: 8,
        options: numOptions(8, [1, -1, 2], 'scn_early_g1_057'),
        steps: [
          'Each tally mark stands for 1 bird.',
          'Count the marks beside blue jays: 8.',
          'Zoe counted 8 blue jays.',
        ],
        hint: 'Count the marks in the blue jay row.',
      ),
      drill(
        id: 'scn_early_g1_058',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a tally chart',
        question: 'Which bird was counted the most?',
        answerValue: 0,
        answerText: 'blue jays',
        options:
            strOptions('blue jays', ['robins', 'ducks', 'crows'], 'scn_early_g1_058'),
        steps: [
          'Compare the counts: robins 5, blue jays 8, ducks 3.',
          'The biggest count is 8.',
          'The bird counted the most is blue jays.',
        ],
        hint: 'Look for the biggest tally count.',
      ),
      drill(
        id: 'scn_early_g1_059',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a tally chart',
        question: 'How many birds were counted in all?',
        answerValue: 5 + 8 + 3,
        options: numOptions((5 + 8 + 3).toDouble(), [1, -1, 2], 'scn_early_g1_059'),
        steps: [
          'Add the rows: 5 + 8 + 3.',
          '5 + 8 = 13, and 13 + 3 = ${5 + 8 + 3}.',
          '${5 + 8 + 3} birds were counted in all.',
        ],
        hint: 'Add all three counts.',
      ),
      drill(
        id: 'scn_early_g1_060',
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a tally chart',
        question: 'How many more blue jays than ducks were counted?',
        answerValue: 8 - 3,
        options: numOptions((8 - 3).toDouble(), [1, -1, 2], 'scn_early_g1_060'),
        steps: [
          'Blue jays: 8. Ducks: 3.',
          'Take the duck count from the blue jay count: 8 $minus 3 = ${8 - 3}.',
          'There were ${8 - 3} more blue jays than ducks.',
        ],
        hint: 'Subtract the smaller count from the bigger count.',
      ),
    ],
  ),
  // Grade 1, Spatial, Naming 2D shapes
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.spatial,
    topic: 'Naming 2D shapes',
    title: 'Shape Hunt at the Park',
    story:
        'Sam and his dad play a shape hunt game at the park. They look for flat shapes on signs, kites, and windows, and they name each shape they spot.',
    questions: [
      drill(
        id: 'scn_early_g1_061',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question: 'A kite has 3 sides and 3 corners. What shape is the kite?',
        answerValue: 0,
        answerText: 'triangle',
        options:
            strOptions('triangle', ['square', 'circle', 'rectangle'], 'scn_early_g1_061'),
        steps: [
          'Count the sides: 3 sides.',
          'A flat shape with 3 sides is a triangle.',
          'The kite is a triangle.',
        ],
        hint: 'A shape with 3 sides starts with tri.',
      ),
      drill(
        id: 'scn_early_g1_062',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question:
            'A sign has 4 sides and all 4 sides are the same length. What shape is the sign?',
        answerValue: 0,
        answerText: 'square',
        options:
            strOptions('square', ['triangle', 'circle', 'oval'], 'scn_early_g1_062'),
        steps: [
          'The sign has 4 equal sides.',
          'A flat shape with 4 equal sides is a square.',
          'The sign is a square.',
        ],
        hint: 'All its sides are the same length.',
      ),
      drill(
        id: 'scn_early_g1_063',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question:
            'A clock on the park tower is round and has no corners. What shape is the clock face?',
        answerValue: 0,
        answerText: 'circle',
        options:
            strOptions('circle', ['square', 'triangle', 'rectangle'], 'scn_early_g1_063'),
        steps: [
          'The clock face is round.',
          'A round flat shape with no corners is a circle.',
          'The clock face is a circle.',
        ],
        hint: 'It is round like a ball shape flattened out.',
      ),
      drill(
        id: 'scn_early_g1_064',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question:
            'A window has 4 sides. The top and bottom sides are long, and the other two sides are short. What shape is the window?',
        answerValue: 0,
        answerText: 'rectangle',
        options:
            strOptions('rectangle', ['square', 'triangle', 'circle'], 'scn_early_g1_064'),
        steps: [
          'The window has 4 sides with two long and two short.',
          'That shape is a rectangle.',
          'The window is a rectangle.',
        ],
        hint: 'It has 4 sides but they are not all equal.',
      ),
      drill(
        id: 'scn_early_g1_065',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        question:
            'Sam spots a yield sign on the path. It has 3 sides. What shape is the sign?',
        answerValue: 0,
        answerText: 'triangle',
        options:
            strOptions('triangle', ['rectangle', 'circle', 'square'], 'scn_early_g1_065'),
        steps: [
          'Count the sides: 3.',
          'A shape with 3 sides is a triangle.',
          'The sign is a triangle.',
        ],
        hint: 'Count the sides of the sign.',
      ),
    ],
  ),
  // Grade 1, Spatial, Naming 3D shapes
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.spatial,
    topic: 'Naming 3D shapes',
    title: 'Toy Box Solids',
    story:
        'Nora tidies her toy box after playing. She looks at each toy and thinks about its solid shape: some toys roll, some stack, and some have a point.',
    questions: [
      drill(
        id: 'scn_early_g1_066',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question:
            'A toy is round all over and rolls every way, like a ball. What solid shape is it?',
        answerValue: 0,
        answerText: 'sphere',
        options: strOptions('sphere', ['cube', 'cone', 'cylinder'], 'scn_early_g1_066'),
        steps: [
          'The toy is round all over and rolls.',
          'A solid that is round all over is a sphere.',
          'The toy is a sphere.',
        ],
        hint: 'Think of the shape of a ball.',
      ),
      drill(
        id: 'scn_early_g1_067',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question:
            'A block has 6 flat faces that are all squares, like a dice. What solid shape is the block?',
        answerValue: 0,
        answerText: 'cube',
        options: strOptions('cube', ['sphere', 'cone', 'cylinder'], 'scn_early_g1_067'),
        steps: [
          'The block has flat square faces and stacks well.',
          'A solid with 6 square faces is a cube.',
          'The block is a cube.',
        ],
        hint: 'It looks like a dice.',
      ),
      drill(
        id: 'scn_early_g1_068',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question:
            'A party hat has a round bottom and comes to a point at the top. What solid shape is the hat?',
        answerValue: 0,
        answerText: 'cone',
        options: strOptions('cone', ['cube', 'sphere', 'cylinder'], 'scn_early_g1_068'),
        steps: [
          'The hat has a point at the top.',
          'A solid with a round bottom and a point is a cone.',
          'The hat is a cone.',
        ],
        hint: 'It has a point, like an ice cream holder.',
      ),
      drill(
        id: 'scn_early_g1_069',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question:
            'A soup can has two round ends and a curved side, and it can roll on its side. What solid shape is the can?',
        answerValue: 0,
        answerText: 'cylinder',
        options:
            strOptions('cylinder', ['cube', 'cone', 'sphere'], 'scn_early_g1_069'),
        steps: [
          'The can has round ends and can roll on its side.',
          'That solid is a cylinder.',
          'The can is a cylinder.',
        ],
        hint: 'It is shaped like a can.',
      ),
      drill(
        id: 'scn_early_g1_070',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        question:
            'Nora stacks her blocks in a tall tower. Which solid shape stacks best without rolling away?',
        answerValue: 0,
        answerText: 'cube',
        options: strOptions('cube', ['sphere', 'cone', 'ball'], 'scn_early_g1_070'),
        steps: [
          'Flat faces stack without rolling.',
          'A cube has flat faces on every side.',
          'A cube stacks best.',
        ],
        hint: 'Pick the solid with flat faces.',
      ),
    ],
  ),
  // Grade 1, Spatial, Counting sides
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.spatial,
    topic: 'Counting sides',
    title: 'Tracing Shapes',
    story:
        'In the backyard, Eli traces big shapes in the sand with a stick. He runs his finger along each edge and counts the straight sides of every shape.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_071',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question: 'Eli draws a triangle in the sand. How many sides does it have?',
        answerValue: 3,
        steps: [
          'Trace around the triangle and count each straight edge.',
          'You pass 3 edges.',
          'A triangle has 3 sides.',
        ],
        hint: 'Trace the shape and count the edges.',
      ),
      wordProblem(
        id: 'scn_early_g1_072',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question: 'Eli draws a square next. How many sides does a square have?',
        answerValue: 4,
        steps: [
          'Trace around the square and count each straight edge.',
          'You pass 4 edges.',
          'A square has 4 sides.',
        ],
        hint: 'Count the edges one at a time.',
      ),
      wordProblem(
        id: 'scn_early_g1_073',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question:
            'Eli draws a shape with 5 sides, like a home plate in baseball. How many sides does he count on a second shape that is just the same?',
        answerValue: 5,
        steps: [
          'The second shape is just the same as the first.',
          'It also has 5 straight sides.',
          'He counts 5 sides.',
        ],
        hint: 'Same shape, same number of sides.',
      ),
      wordProblem(
        id: 'scn_early_g1_074',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question:
            'Eli draws a circle in the sand. How many straight sides does a circle have?',
        answerValue: 0,
        steps: [
          'A circle is curved all the way around.',
          'It has no straight edges at all.',
          'A circle has 0 straight sides.',
        ],
        hint: 'A circle has no straight edges.',
      ),
      wordProblem(
        id: 'scn_early_g1_075',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        question:
            'Eli draws a rectangle and a triangle. How many sides do the two shapes have together?',
        answerValue: 4 + 3,
        steps: [
          'A rectangle has 4 sides and a triangle has 3 sides.',
          'Add them: 4 + 3 = ${4 + 3}.',
          'The two shapes have ${4 + 3} sides together.',
        ],
        hint: 'Add the sides of each shape.',
      ),
    ],
  ),
  // Grade 1, Spatial, Comparing lengths
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.spatial,
    topic: 'Comparing lengths',
    title: 'Ribbons for a Kite',
    story:
        'Maya and her grandpa make a kite and tie ribbons to its tail. They measure each ribbon in centimetres to find the longest and shortest pieces.',
    questions: [
      drill(
        id: 'scn_early_g1_076',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'The red ribbon is 12 cm long and the blue ribbon is 9 cm long. Which ribbon is longer?',
        answerValue: 0,
        answerText: 'red',
        options: strOptions('red', ['blue', 'green', 'yellow'], 'scn_early_g1_076'),
        steps: [
          'Compare the lengths: 12 cm and 9 cm.',
          'The bigger number is 12.',
          'The red ribbon is longer.',
        ],
        hint: 'The bigger number of centimetres is longer.',
      ),
      drill(
        id: 'scn_early_g1_077',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'The red ribbon is 12 cm and the blue ribbon is 9 cm. How much longer is the red ribbon?',
        answerValue: 12 - 9,
        options: numOptions((12 - 9).toDouble(), [1, -1, 2], 'scn_early_g1_077'),
        steps: [
          'Take the shorter length from the longer length: 12 $minus 9 = ${12 - 9}.',
          'The red ribbon is ${12 - 9} cm longer.',
          'The answer is ${12 - 9} cm.',
        ],
        hint: 'Subtract the two lengths.',
      ),
      drill(
        id: 'scn_early_g1_078',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'A green ribbon is 7 cm long and a yellow ribbon is 15 cm long. Which ribbon is shorter?',
        answerValue: 0,
        answerText: 'green',
        options: strOptions('green', ['yellow', 'red', 'blue'], 'scn_early_g1_078'),
        steps: [
          'Compare the lengths: 7 cm and 15 cm.',
          'The smaller number is 7.',
          'The green ribbon is shorter.',
        ],
        hint: 'The smaller number of centimetres is shorter.',
      ),
      drill(
        id: 'scn_early_g1_079',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'The yellow ribbon is 15 cm and the green ribbon is 7 cm. How much longer is the yellow ribbon?',
        answerValue: 15 - 7,
        options: numOptions((15 - 7).toDouble(), [1, -1, 2], 'scn_early_g1_079'),
        steps: [
          'Take the shorter length from the longer length: 15 $minus 7 = ${15 - 7}.',
          'The yellow ribbon is ${15 - 7} cm longer.',
          'The answer is ${15 - 7} cm.',
        ],
        hint: 'Subtract the two lengths.',
      ),
      drill(
        id: 'scn_early_g1_080',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        question:
            'Two ribbons are both 11 cm long. Maya ties them end to end. How long are they together?',
        answerValue: 11 + 11,
        options: numOptions((11 + 11).toDouble(), [1, -2, 10], 'scn_early_g1_080'),
        steps: [
          'Add the two lengths: 11 + 11 = ${11 + 11}.',
          'Together they are ${11 + 11} cm long.',
          'The answer is ${11 + 11} cm.',
        ],
        hint: 'Add the two lengths together.',
      ),
    ],
  ),
  // Grade 1, Spatial, Time to the hour
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.spatial,
    topic: 'Time to the hour',
    title: 'A Day at the Farm',
    story:
        'Tom visits his aunt\'s farm for the day. A big clock hangs in the kitchen, and Tom reads the clock each time something new happens.',
    questions: [
      drill(
        id: 'scn_early_g1_081',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'Breakfast is ready. The long hand points to 12 and the short hand points to 7. What time is it?',
        answerValue: 7,
        answerText: '7 o\'clock',
        options: strOptions(
            '7 o\'clock', ['6 o\'clock', '8 o\'clock', '12 o\'clock'], 'scn_early_g1_081'),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to 7.',
          'The time is 7 o\'clock.',
        ],
        hint: 'The short hand tells the hour.',
      ),
      drill(
        id: 'scn_early_g1_082',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'Tom feeds the chickens. The long hand points to 12 and the short hand points to 9. What time is it?',
        answerValue: 9,
        answerText: '9 o\'clock',
        options: strOptions(
            '9 o\'clock', ['8 o\'clock', '10 o\'clock', '12 o\'clock'], 'scn_early_g1_082'),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to 9.',
          'The time is 9 o\'clock.',
        ],
        hint: 'Look at the short hand.',
      ),
      drill(
        id: 'scn_early_g1_083',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'Lunch is at 12 o\'clock. The clock shows the long hand on 12 and the short hand on 11. How many hours until lunch?',
        answerValue: 12 - 11,
        options: numOptions((12 - 11).toDouble(), [1, 2, 3], 'scn_early_g1_083'),
        steps: [
          'The clock shows 11 o\'clock.',
          'Count up from 11 to 12: 1 hour.',
          'Lunch is in ${12 - 11} hour.',
        ],
        hint: 'Count the hours from 11 to 12.',
      ),
      drill(
        id: 'scn_early_g1_084',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'Tom rides a pony. The long hand points to 12 and the short hand points to 2. What time is it?',
        answerValue: 2,
        answerText: '2 o\'clock',
        options: strOptions(
            '2 o\'clock', ['1 o\'clock', '3 o\'clock', '12 o\'clock'], 'scn_early_g1_084'),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to 2.',
          'The time is 2 o\'clock.',
        ],
        hint: 'The short hand tells the hour.',
      ),
      drill(
        id: 'scn_early_g1_085',
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        question:
            'It is time to go home. The long hand points to 12 and the short hand points to 4. What time is it?',
        answerValue: 4,
        answerText: '4 o\'clock',
        options: strOptions(
            '4 o\'clock', ['3 o\'clock', '5 o\'clock', '12 o\'clock'], 'scn_early_g1_085'),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to 4.',
          'The time is 4 o\'clock.',
        ],
        hint: 'Look at the short hand.',
      ),
    ],
  ),
  // Grade 1, Financial, Coin values
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.financial,
    topic: 'Coin values',
    title: 'The Piggy Bank',
    story:
        'Zoe shakes her piggy bank and tips the coins onto her bed. She sorts the Canadian coins and says the value of each one in cents.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_086',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question: 'Zoe picks up a nickel. How many cents is a nickel worth?',
        answerValue: 5,
        steps: [
          'A nickel is the coin with the beaver on it.',
          'It is worth 5 cents.',
          'A nickel is worth 5 cents.',
        ],
        hint: 'A nickel is worth 5.',
      ),
      wordProblem(
        id: 'scn_early_g1_087',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question: 'Zoe picks up a dime. How many cents is a dime worth?',
        answerValue: 10,
        steps: [
          'A dime is the small coin with the sailboat on it.',
          'It is worth 10 cents.',
          'A dime is worth 10 cents.',
        ],
        hint: 'A dime is worth more than a nickel.',
      ),
      wordProblem(
        id: 'scn_early_g1_088',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question: 'Zoe picks up a quarter. How many cents is a quarter worth?',
        answerValue: 25,
        steps: [
          'A quarter is the coin with the caribou on it.',
          'It is worth 25 cents.',
          'A quarter is worth 25 cents.',
        ],
        hint: 'A quarter is worth 25.',
      ),
      wordProblem(
        id: 'scn_early_g1_089',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question:
            'Zoe picks up a loonie. How many cents is a loonie worth?',
        answerValue: 100,
        steps: [
          'A loonie is the gold coloured coin with the loon on it.',
          'A loonie is worth 1 dollar, and 1 dollar is 100 cents.',
          'A loonie is worth 100 cents.',
        ],
        hint: 'A loonie is worth 1 dollar.',
      ),
      wordProblem(
        id: 'scn_early_g1_090',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        question:
            'Zoe picks up a toonie. How many cents is a toonie worth?',
        answerValue: 200,
        steps: [
          'A toonie is worth 2 dollars.',
          'Each dollar is 100 cents, so 2 dollars is 200 cents.',
          'A toonie is worth 200 cents.',
        ],
        hint: 'A toonie is worth 2 dollars.',
      ),
    ],
  ),
  // Grade 1, Financial, Adding coins
  ScenarioSet(
    grade: GradeLevel.one,
    strand: Strand.financial,
    topic: 'Adding coins',
    title: 'Coins for a Sticker',
    story:
        'Sam wants to buy a sticker at the school fair. He empties his pocket and adds up his coins in cents to see what he has.',
    questions: [
      wordProblem(
        id: 'scn_early_g1_091',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'Sam has a dime and a nickel. How many cents does he have in all?',
        answerValue: 10 + 5,
        steps: [
          'A dime is 10 cents and a nickel is 5 cents.',
          'Add them: 10 + 5 = ${10 + 5}.',
          'Sam has ${10 + 5} cents in all.',
        ],
        hint: 'Say each coin value, then add.',
      ),
      wordProblem(
        id: 'scn_early_g1_092',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'Sam finds a quarter and a dime in his pocket. How many cents is that?',
        answerValue: 25 + 10,
        steps: [
          'A quarter is 25 cents and a dime is 10 cents.',
          'Add them: 25 + 10 = ${25 + 10}.',
          'Sam has ${25 + 10} cents.',
        ],
        hint: 'Start with the bigger coin.',
      ),
      wordProblem(
        id: 'scn_early_g1_093',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'Sam has two nickels. How many cents does he have in all?',
        answerValue: 5 + 5,
        steps: [
          'Each nickel is 5 cents.',
          'Add them: 5 + 5 = ${5 + 5}.',
          'Sam has ${5 + 5} cents in all.',
        ],
        hint: 'Add 5 and 5.',
      ),
      wordProblem(
        id: 'scn_early_g1_094',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'Sam has a quarter and a nickel. How many cents does he have in all?',
        answerValue: 25 + 5,
        steps: [
          'A quarter is 25 cents and a nickel is 5 cents.',
          'Add them: 25 + 5 = ${25 + 5}.',
          'Sam has ${25 + 5} cents in all.',
        ],
        hint: 'Count on from 25 by 5.',
      ),
      wordProblem(
        id: 'scn_early_g1_095',
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        question:
            'Sam has a dime, a dime, and a nickel. How many cents does he have in all?',
        answerValue: 10 + 10 + 5,
        steps: [
          'The coins are worth 10, 10, and 5 cents.',
          'Add them: 10 + 10 = 20, and 20 + 5 = ${10 + 10 + 5}.',
          'Sam has ${10 + 10 + 5} cents in all.',
        ],
        hint: 'Add the dimes first.',
      ),
    ],
  ),
  // Grade 2, Number, Place value to 200
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Place value to 200',
    title: 'The Sticker Album',
    story:
        'Priya collects stickers in a big album. She counts them often, and she uses hundreds, tens, and ones to say how many she has.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_001',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question:
            'Priya has 132 stickers. How many hundreds are in the number 132?',
        answerValue: 1,
        steps: [
          'Look at the first digit of 132.',
          'The 1 stands for 1 hundred.',
          'There is 1 hundred in 132.',
        ],
        hint: 'The hundreds digit is the first digit.',
      ),
      wordProblem(
        id: 'scn_early_g2_002',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question: 'Priya has 132 stickers. How many tens are in the number 132?',
        answerValue: 3,
        steps: [
          'Look at the middle digit of 132.',
          'The 3 stands for 3 tens.',
          'There are 3 tens in 132.',
        ],
        hint: 'The tens digit is the middle digit.',
      ),
      wordProblem(
        id: 'scn_early_g2_003',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question:
            'Priya builds a number with 1 hundred, 4 tens, and 5 ones. What number does she build?',
        answerValue: 100 + 40 + 5,
        steps: [
          'Add the parts: 100 + 40 + 5.',
          '100 + 40 = 140, and 140 + 5 = ${100 + 40 + 5}.',
          'Priya builds the number ${100 + 40 + 5}.',
        ],
        hint: 'Put the hundreds, tens, and ones together.',
      ),
      wordProblem(
        id: 'scn_early_g2_004',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question:
            'Priya has 176 stickers. What is the value of the digit 7 in 176?',
        answerValue: 70,
        steps: [
          'The 7 sits in the tens place.',
          'Seven tens are worth 70.',
          'The value of the digit 7 is 70.',
        ],
        hint: 'Which place is the 7 in?',
      ),
      wordProblem(
        id: 'scn_early_g2_005',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        question:
            'Priya counts 2 hundreds, 0 tens, and 8 ones on a page. How many stickers is that?',
        answerValue: 200 + 8,
        steps: [
          'Add the parts: 200 + 0 + 8.',
          '200 + 8 = ${200 + 8}.',
          'That is ${200 + 8} stickers.',
        ],
        hint: 'Zero tens means nothing in the tens place.',
      ),
    ],
  ),
  // Grade 2, Number, Adding within 100
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Adding within 100',
    title: 'Muffins for the Bake Sale',
    story:
        'Omar and his mom bake muffins for the school bake sale. They bake tray after tray and keep a running total of how many muffins they have.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_006',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'Omar bakes 46 blueberry muffins. Then he bakes 37 apple muffins. How many muffins does he bake in all?',
        answerValue: 46 + 37,
        steps: [
          'Split 37 into 30 and 7.',
          'Add the tens: 46 + 30 = ${46 + 30}.',
          'Add the ones: ${46 + 30} + 7 = ${46 + 37}, so Omar bakes ${46 + 37} muffins in all.',
        ],
        hint: 'Add the tens first, then the ones.',
      ),
      wordProblem(
        id: 'scn_early_g2_007',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'Mom bakes 58 muffins on Saturday and 29 muffins on Sunday. How many muffins does she bake in all?',
        answerValue: 58 + 29,
        steps: [
          'Split 29 into 20 and 9.',
          'Add the tens: 58 + 20 = ${58 + 20}.',
          'Add the ones: ${58 + 20} + 9 = ${58 + 29}, so she bakes ${58 + 29} muffins in all.',
        ],
        hint: 'Split the second number into tens and ones.',
      ),
      wordProblem(
        id: 'scn_early_g2_008',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'A box holds 35 muffins. Omar adds 48 more muffins from a second box. How many muffins are there now?',
        answerValue: 35 + 48,
        steps: [
          'Split 48 into 40 and 8.',
          'Add the tens: 35 + 40 = ${35 + 40}.',
          'Add the ones: ${35 + 40} + 8 = ${35 + 48}, so there are ${35 + 48} muffins now.',
        ],
        hint: 'Add the tens first, then the ones.',
      ),
      wordProblem(
        id: 'scn_early_g2_009',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'Omar counts 64 muffins in the morning. Grandma brings 18 more. How many muffins are there now?',
        answerValue: 64 + 18,
        steps: [
          'Split 18 into 10 and 8.',
          'Add the tens: 64 + 10 = ${64 + 10}.',
          'Add the ones: ${64 + 10} + 8 = ${64 + 18}, so there are ${64 + 18} muffins now.',
        ],
        hint: 'Split 18 into 10 and 8.',
      ),
      wordProblem(
        id: 'scn_early_g2_010',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        question:
            'The class sells muffins in two rounds. They sell 47 muffins, then 36 more muffins. How many muffins do they sell in all?',
        answerValue: 47 + 36,
        steps: [
          'Split 36 into 30 and 6.',
          'Add the tens: 47 + 30 = ${47 + 30}.',
          'Add the ones: ${47 + 30} + 6 = ${47 + 36}, so they sell ${47 + 36} muffins in all.',
        ],
        hint: 'Add the tens first, then the ones.',
      ),
    ],
  ),
  // Grade 2, Number, Subtracting within 100
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Subtracting within 100',
    title: 'Picking Apples',
    story:
        'Lily visits an apple orchard with her family. They fill baskets with apples, then give some away and bake with some, counting what is left each time.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_011',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'Lily picks 72 apples. She gives 35 apples to her neighbours. How many apples does she have left?',
        answerValue: 72 - 35,
        steps: [
          'Split 35 into 30 and 5.',
          'Take away the tens: 72 $minus 30 = ${72 - 30}.',
          'Take away the ones: ${72 - 30} $minus 5 = ${72 - 35}, so Lily has ${72 - 35} apples left.',
        ],
        hint: 'Take away the tens first, then the ones.',
      ),
      wordProblem(
        id: 'scn_early_g2_012',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'A basket holds 84 apples. The family uses 47 apples to bake pies. How many apples are left in the basket?',
        answerValue: 84 - 47,
        steps: [
          'Split 47 into 40 and 7.',
          'Take away the tens: 84 $minus 40 = ${84 - 40}.',
          'Take away the ones: ${84 - 40} $minus 7 = ${84 - 47}, so ${84 - 47} apples are left.',
        ],
        hint: 'Split the number you take away.',
      ),
      wordProblem(
        id: 'scn_early_g2_013',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'Dad picks 63 apples. He puts 28 apples in a box for Grandpa. How many apples does Dad still have?',
        answerValue: 63 - 28,
        steps: [
          'Split 28 into 20 and 8.',
          'Take away the tens: 63 $minus 20 = ${63 - 20}.',
          'Take away the ones: ${63 - 20} $minus 8 = ${63 - 28}, so Dad still has ${63 - 28} apples.',
        ],
        hint: 'Take away the tens first, then the ones.',
      ),
      wordProblem(
        id: 'scn_early_g2_014',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'There are 95 apples in a crate. Lily takes 52 apples to the stand. How many apples stay in the crate?',
        answerValue: 95 - 52,
        steps: [
          'Split 52 into 50 and 2.',
          'Take away the tens: 95 $minus 50 = ${95 - 50}.',
          'Take away the ones: ${95 - 50} $minus 2 = ${95 - 52}, so ${95 - 52} apples stay in the crate.',
        ],
        hint: 'Split 52 into 50 and 2.',
      ),
      wordProblem(
        id: 'scn_early_g2_015',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        question:
            'Lily picks 56 apples in the morning. She drops 19 apples on the way home. How many apples does she bring home?',
        answerValue: 56 - 19,
        steps: [
          'Split 19 into 10 and 9.',
          'Take away the tens: 56 $minus 10 = ${56 - 10}.',
          'Take away the ones: ${56 - 10} $minus 9 = ${56 - 19}, so Lily brings home ${56 - 19} apples.',
        ],
        hint: 'Take away the tens first, then the ones.',
      ),
    ],
  ),
  // Grade 2, Number, Skip counting
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Skip counting',
    title: 'Counting Coins and Steps',
    story:
        'Jack counts things that come in groups around the house: quarters worth 25 cents, steps on the stairs, and socks in the laundry basket.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_016',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Jack counts his quarters by 25s: 25, 50, 75. What number does he say next?',
        answerValue: 75 + 25,
        steps: [
          'Each count adds 25.',
          'Add 25 to the last number: 75 + 25 = ${75 + 25}.',
          'Jack says ${75 + 25} next.',
        ],
        hint: 'Add 25 to 75.',
      ),
      wordProblem(
        id: 'scn_early_g2_017',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Jack counts the stairs by 3s: 3, 6, 9, 12. What number comes next?',
        answerValue: 12 + 3,
        steps: [
          'Each count adds 3.',
          'Add 3 to the last number: 12 + 3 = ${12 + 3}.',
          'The next number is ${12 + 3}.',
        ],
        hint: 'Add 3 to 12.',
      ),
      wordProblem(
        id: 'scn_early_g2_018',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Jack counts chair legs by 4s. There are 5 chairs. Counting by 4s five times, what is the last number he says?',
        answerValue: 5 * 4,
        steps: [
          'Count by 4s five times: 4, 8, 12, 16, ${5 * 4}.',
          'The last number is ${5 * 4}.',
          'Jack says ${5 * 4} last.',
        ],
        hint: 'Keep adding 4 until you have counted 5 chairs.',
      ),
      wordProblem(
        id: 'scn_early_g2_019',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Jack counts socks by 2s as he pairs them. He makes 9 pairs. What is the last number he says when he counts by 2s nine times?',
        answerValue: 9 * 2,
        steps: [
          'Count by 2s nine times: 2, 4, 6, 8, 10, 12, 14, 16, ${9 * 2}.',
          'The last number is ${9 * 2}.',
          'Jack says ${9 * 2} last.',
        ],
        hint: 'Each pair adds 2.',
      ),
      wordProblem(
        id: 'scn_early_g2_020',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        question:
            'Jack counts his steps to the mailbox by 10s: 10, 20, 30, 40. What number comes next?',
        answerValue: 40 + 10,
        steps: [
          'Each count adds 10.',
          'Add 10 to the last number: 40 + 10 = ${40 + 10}.',
          'The next number is ${40 + 10}.',
        ],
        hint: 'Add 10 to 40.',
      ),
    ],
  ),
  // Grade 2, Number, Equal groups
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Equal groups',
    title: 'Planting the Garden',
    story:
        'Sofia and her mom plant seeds in the garden. They plant the seeds in neat rows, with the same number of seeds in every row.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_021',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'Sofia plants 4 rows of carrots with 5 seeds in each row. How many carrot seeds does she plant in all?',
        answerValue: 4 * 5,
        steps: [
          'Add the equal groups: 5 + 5 + 5 + 5.',
          '5 + 5 + 5 + 5 = ${4 * 5}.',
          'Sofia plants ${4 * 5} carrot seeds in all.',
        ],
        hint: 'Add 5 four times.',
      ),
      wordProblem(
        id: 'scn_early_g2_022',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'Mom plants 3 rows of beans with 7 seeds in each row. How many bean seeds does she plant in all?',
        answerValue: 3 * 7,
        steps: [
          'Add the equal groups: 7 + 7 + 7.',
          '7 + 7 + 7 = ${3 * 7}.',
          'Mom plants ${3 * 7} bean seeds in all.',
        ],
        hint: 'Add 7 three times.',
      ),
      wordProblem(
        id: 'scn_early_g2_023',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'There are 5 pots with 6 flower seeds in each pot. How many flower seeds are there in all?',
        answerValue: 5 * 6,
        steps: [
          'Add the equal groups: 6 + 6 + 6 + 6 + 6.',
          '6 + 6 + 6 + 6 + 6 = ${5 * 6}.',
          'There are ${5 * 6} flower seeds in all.',
        ],
        hint: 'Count by 6s five times.',
      ),
      wordProblem(
        id: 'scn_early_g2_024',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'Sofia waters 2 rows of tomato plants with 8 plants in each row. How many tomato plants does she water?',
        answerValue: 2 * 8,
        steps: [
          'Add the equal groups: 8 + 8.',
          '8 + 8 = ${2 * 8}.',
          'Sofia waters ${2 * 8} tomato plants.',
        ],
        hint: 'Add 8 two times.',
      ),
      wordProblem(
        id: 'scn_early_g2_025',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        question:
            'There are 6 garden beds with 4 pumpkin seeds in each bed. How many pumpkin seeds are there in all?',
        answerValue: 6 * 4,
        steps: [
          'Add the equal groups: 4 + 4 + 4 + 4 + 4 + 4.',
          '4 + 4 + 4 + 4 + 4 + 4 = ${6 * 4}.',
          'There are ${6 * 4} pumpkin seeds in all.',
        ],
        hint: 'Count by 4s six times.',
      ),
    ],
  ),
  // Grade 2, Number, Fractions of a whole
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Fractions of a whole',
    title: 'Sharing a Pizza Night',
    story:
        'On Friday night the family shares pizzas and a cake. Everything is cut into equal parts, and everyone talks about the fraction they eat.',
    questions: [
      drill(
        id: 'scn_early_g2_026',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A pizza is cut into 2 equal parts. Ben eats 1 part. What fraction of the pizza does Ben eat?',
        answerValue: 1 / 2,
        answerText: fracStr(1, 2),
        options: strOptions(fracStr(1, 2), ['1/4', '2/2', '1/3'], 'scn_early_g2_026'),
        steps: [
          'The pizza has 2 equal parts in all.',
          'Ben eats 1 of the 2 parts.',
          'Ben eats ${fracStr(1, 2)} of the pizza.',
        ],
        hint: 'The bottom number is all the equal parts.',
      ),
      drill(
        id: 'scn_early_g2_027',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A cake is cut into 4 equal parts. Ana eats 1 part. What fraction of the cake does Ana eat?',
        answerValue: 1 / 4,
        answerText: fracStr(1, 4),
        options: strOptions(fracStr(1, 4), ['1/2', '4/4', '1/3'], 'scn_early_g2_027'),
        steps: [
          'The cake has 4 equal parts in all.',
          'Ana eats 1 of the 4 parts.',
          'Ana eats ${fracStr(1, 4)} of the cake.',
        ],
        hint: 'Count all the equal parts first.',
      ),
      drill(
        id: 'scn_early_g2_028',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A pizza is cut into 4 equal parts. Dad eats 3 parts. What fraction of the pizza does Dad eat?',
        answerValue: 3 / 4,
        answerText: fracStr(3, 4),
        options: strOptions(fracStr(3, 4), ['1/4', '3/3', '1/2'], 'scn_early_g2_028'),
        steps: [
          'The pizza has 4 equal parts in all.',
          'Dad eats 3 of the 4 parts.',
          'Dad eats ${fracStr(3, 4)} of the pizza.',
        ],
        hint: 'The top number counts the parts eaten.',
      ),
      drill(
        id: 'scn_early_g2_029',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'An orange is cut into 2 equal parts. Mom eats both parts. What fraction of the orange does Mom eat?',
        answerValue: 2 / 2,
        answerText: fracStr(2, 2),
        options: strOptions(fracStr(2, 2), ['1/2', '3/4', '1/4'], 'scn_early_g2_029'),
        steps: [
          'The orange has 2 equal parts in all.',
          'Mom eats 2 of the 2 parts, which is the whole orange.',
          'Mom eats ${fracStr(2, 2)} of the orange.',
        ],
        hint: 'Eating all the parts means the whole thing.',
      ),
      drill(
        id: 'scn_early_g2_030',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A sandwich is cut into 3 equal parts. Ben eats 2 parts. What fraction of the sandwich does Ben eat?',
        answerValue: 2 / 3,
        answerText: fracStr(2, 3),
        options: strOptions(fracStr(2, 3), ['1/3', '2/2', '3/2'], 'scn_early_g2_030'),
        steps: [
          'The sandwich has 3 equal parts in all.',
          'Ben eats 2 of the 3 parts.',
          'Ben eats ${fracStr(2, 3)} of the sandwich.',
        ],
        hint: 'The bottom number is 3 this time.',
      ),
    ],
  ),
  // Grade 2, Number, Comparing numbers
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.number,
    topic: 'Comparing numbers',
    title: 'Marble Jars',
    story:
        'Two brothers keep marbles in jars on a shelf. They compare their jars to see who has more, who has fewer, and by how much.',
    questions: [
      drill(
        id: 'scn_early_g2_031',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'One jar has 156 marbles and the other jar has 165 marbles. Which number of marbles is bigger?',
        answerValue: 165,
        options: strOptions('165', ['156', '155', '150'], 'scn_early_g2_031'),
        steps: [
          'Both numbers have 1 hundred, so compare the tens.',
          'Six tens is more than 5 tens.',
          'The bigger number is 165.',
        ],
        hint: 'Compare the tens when the hundreds match.',
      ),
      drill(
        id: 'scn_early_g2_032',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'A jar has 89 marbles and another jar has 98 marbles. Which number of marbles is smaller?',
        answerValue: 89,
        options: strOptions('89', ['98', '88', '99'], 'scn_early_g2_032'),
        steps: [
          'Compare the tens: 8 tens and 9 tens.',
          'Eight tens is less than 9 tens.',
          'The smaller number is 89.',
        ],
        hint: 'Look at the tens place first.',
      ),
      drill(
        id: 'scn_early_g2_033',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'Sam has 174 marbles and his brother has 147 marbles. Who has more marbles?',
        answerValue: 0,
        answerText: 'Sam',
        options: strOptions('Sam', ['his brother', 'they tie', 'nobody'], 'scn_early_g2_033'),
        steps: [
          'Compare the tens: 7 tens in 174 and 4 tens in 147.',
          'Seven tens is more than 4 tens, so 174 is bigger.',
          'Sam has more marbles.',
        ],
        hint: 'Compare the tens place.',
      ),
      drill(
        id: 'scn_early_g2_034',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'A jar holds 120 marbles. Another jar holds 112 marbles. How many more marbles are in the first jar?',
        answerValue: 120 - 112,
        options: numOptions((120 - 112).toDouble(), [2, -2, 10], 'scn_early_g2_034'),
        steps: [
          'Take the smaller number from the bigger number: 120 $minus 112 = ${120 - 112}.',
          'The first jar has ${120 - 112} more marbles.',
          'The answer is ${120 - 112}.',
        ],
        hint: 'Subtract to find the difference.',
      ),
      drill(
        id: 'scn_early_g2_035',
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        question:
            'Three jars hold 98, 109, and 91 marbles. Which jar holds the most marbles?',
        answerValue: 109,
        options: strOptions('109', ['98', '91', '99'], 'scn_early_g2_035'),
        steps: [
          'Only one number has a hundred: 109.',
          'A number with a hundred is bigger than numbers without one.',
          'The jar with 109 marbles holds the most.',
        ],
        hint: 'Look for the number with a hundreds digit.',
      ),
    ],
  ),
  // Grade 2, Algebra, Growing patterns
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.algebra,
    topic: 'Growing patterns',
    title: 'The Growing Sunflower',
    story:
        'Nora measures a sunflower in the garden every week. The sunflower grows by the same amount each week, and Nora writes the heights in her notebook.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_036',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'The sunflower heights are 5 cm, 9 cm, 13 cm, 17 cm. If it keeps growing by the same amount, what is the next height?',
        answerValue: 17 + 4,
        steps: [
          'Find the growth: 9 $minus 5 = 4, so it grows 4 cm each week.',
          'Add 4 to the last height: 17 + 4 = ${17 + 4}.',
          'The next height is ${17 + 4} cm.',
        ],
        hint: 'Find how much it grows each week first.',
      ),
      wordProblem(
        id: 'scn_early_g2_037',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'A puppy gains weight each week: 3 kg, 6 kg, 9 kg, 12 kg. What will the puppy weigh next week if it keeps growing by the same amount?',
        answerValue: 12 + 3,
        steps: [
          'Find the growth: 6 $minus 3 = 3, so it gains 3 kg each week.',
          'Add 3 to the last weight: 12 + 3 = ${12 + 3}.',
          'The puppy will weigh ${12 + 3} kg.',
        ],
        hint: 'The pattern grows by 3 each time.',
      ),
      wordProblem(
        id: 'scn_early_g2_038',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'Nora stacks books in piles that grow: 4 books, 9 books, 14 books, 19 books. How many books are in the next pile?',
        answerValue: 19 + 5,
        steps: [
          'Find the growth: 9 $minus 4 = 5, so each pile grows by 5.',
          'Add 5 to the last pile: 19 + 5 = ${19 + 5}.',
          'The next pile has ${19 + 5} books.',
        ],
        hint: 'Each pile grows by the same number of books.',
      ),
      wordProblem(
        id: 'scn_early_g2_039',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'A bean plant grows 6 cm, 12 cm, 18 cm, 24 cm over four weeks. How tall will it be after one more week of growing by the same amount?',
        answerValue: 24 + 6,
        steps: [
          'Find the growth: 12 $minus 6 = 6, so it grows 6 cm each week.',
          'Add 6 to the last height: 24 + 6 = ${24 + 6}.',
          'The plant will be ${24 + 6} cm tall.',
        ],
        hint: 'Count the jump from one height to the next.',
      ),
      wordProblem(
        id: 'scn_early_g2_040',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        question:
            'Nora saves coins in a jar. The totals are 10 cents, 17 cents, 24 cents, 31 cents. What is the next total if she keeps saving the same amount?',
        answerValue: 31 + 7,
        steps: [
          'Find the growth: 17 $minus 10 = 7, so the total grows by 7 cents.',
          'Add 7 to the last total: 31 + 7 = ${31 + 7}.',
          'The next total is ${31 + 7} cents.',
        ],
        hint: 'Find the jump between two totals side by side.',
      ),
    ],
  ),
  // Grade 2, Algebra, Missing numbers
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.algebra,
    topic: 'Missing numbers',
    title: 'The Lost Puzzle Pieces',
    story:
        'A puzzle club at the library writes number sentences on cards, but some numbers are hidden by a star. Ben has to find each hidden number.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_041',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'A card shows: star + 14 = 30. What number is hiding under the star?',
        answerValue: 30 - 14,
        steps: [
          'Take the known part away from the whole: 30 $minus 14 = ${30 - 14}.',
          'Check: ${30 - 14} + 14 = 30.',
          'The hidden number is ${30 - 14}.',
        ],
        hint: 'Subtract the part you know from the whole.',
      ),
      wordProblem(
        id: 'scn_early_g2_042',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'A card shows: 25 + star = 41. What number is hiding under the star?',
        answerValue: 41 - 25,
        steps: [
          'Take the known part away from the whole: 41 $minus 25 = ${41 - 25}.',
          'Check: 25 + ${41 - 25} = 41.',
          'The hidden number is ${41 - 25}.',
        ],
        hint: 'Subtract 25 from 41.',
      ),
      wordProblem(
        id: 'scn_early_g2_043',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'A card shows: star $minus 9 = 13. What number is hiding under the star?',
        answerValue: 13 + 9,
        steps: [
          'The star is the starting number, so add the two numbers you know.',
          'Add: 13 + 9 = ${13 + 9}.',
          'The hidden number is ${13 + 9}.',
        ],
        hint: 'For a missing start, add the two known numbers.',
      ),
      wordProblem(
        id: 'scn_early_g2_044',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'A card shows: 48 $minus star = 20. What number is hiding under the star?',
        answerValue: 48 - 20,
        steps: [
          'Take the answer away from the starting number: 48 $minus 20 = ${48 - 20}.',
          'Check: 48 $minus ${48 - 20} = 20.',
          'The hidden number is ${48 - 20}.',
        ],
        hint: 'Subtract the result from the start.',
      ),
      wordProblem(
        id: 'scn_early_g2_045',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        question:
            'A card shows: star + 27 = 60. What number is hiding under the star?',
        answerValue: 60 - 27,
        steps: [
          'Take the known part away from the whole: 60 $minus 27 = ${60 - 27}.',
          'Check: ${60 - 27} + 27 = 60.',
          'The hidden number is ${60 - 27}.',
        ],
        hint: 'Subtract the part you know from the whole.',
      ),
    ],
  ),
  // Grade 2, Algebra, Coding sequences
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.algebra,
    topic: 'Coding sequences',
    title: 'The Dancing Robot Game',
    story:
        'Mia plays a game where a friendly robot follows her code cards. Each card is one move, and the moves repeat in a pattern the robot must follow.',
    questions: [
      drill(
        id: 'scn_early_g2_046',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'The code goes step, turn, step, turn. What move comes next?',
        answerValue: 0,
        answerText: 'step',
        options: strOptions('step', ['turn', 'jump', 'stop'], 'scn_early_g2_046'),
        steps: [
          'The pattern is step, turn, repeating.',
          'After turn, the pattern starts again.',
          'The next move is step.',
        ],
        hint: 'Find the repeating part of the code.',
      ),
      drill(
        id: 'scn_early_g2_047',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'The code goes hop, hop, spin, hop, hop. What move comes next?',
        answerValue: 0,
        answerText: 'spin',
        options: strOptions('spin', ['hop', 'step', 'stop'], 'scn_early_g2_047'),
        steps: [
          'The pattern is hop, hop, spin, repeating.',
          'After hop, hop comes the spin.',
          'The next move is spin.',
        ],
        hint: 'The repeating part has 3 moves.',
      ),
      drill(
        id: 'scn_early_g2_048',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'The code goes forward, left, forward, left, forward. What move comes next?',
        answerValue: 0,
        answerText: 'left',
        options: strOptions('left', ['forward', 'right', 'back'], 'scn_early_g2_048'),
        steps: [
          'The pattern is forward, left, repeating.',
          'After forward comes left.',
          'The next move is left.',
        ],
        hint: 'The moves take turns in a pattern of 2.',
      ),
      drill(
        id: 'scn_early_g2_049',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'The code goes clap, jump, spin, clap, jump. What move comes next?',
        answerValue: 0,
        answerText: 'spin',
        options: strOptions('spin', ['clap', 'jump', 'step'], 'scn_early_g2_049'),
        steps: [
          'The pattern is clap, jump, spin, repeating.',
          'After clap, jump comes the spin.',
          'The next move is spin.',
        ],
        hint: 'The repeating part has 3 moves.',
      ),
      drill(
        id: 'scn_early_g2_050',
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        question:
            'Mia writes a code of 4 cards that repeats the pattern step, step, turn. She writes the pattern 2 full times. How many cards does she write in all?',
        answerValue: 3 * 2,
        options: numOptions((3 * 2).toDouble(), [1, -1, 2], 'scn_early_g2_050'),
        steps: [
          'One full pattern has 3 cards: step, step, turn.',
          'Two full patterns have 3 + 3 = ${3 * 2} cards.',
          'Mia writes ${3 * 2} cards in all.',
        ],
        hint: 'Count the cards in one pattern, then double it.',
      ),
    ],
  ),
  // Grade 2, Data, Reading a bar graph
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.data,
    topic: 'Reading a bar graph',
    title: 'Votes for Pet Day',
    story:
        'The class votes on which pet should visit on pet day. The bar graph shows 8 votes for dogs, 5 votes for cats, and 6 votes for rabbits.',
    questions: [
      drill(
        id: 'scn_early_g2_051',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many votes did dogs get on the bar graph?',
        answerValue: 8,
        options: numOptions(8, [1, -1, 2], 'scn_early_g2_051'),
        steps: [
          'Read the number where the dog bar ends.',
          'The dog bar ends at 8.',
          'Dogs got 8 votes.',
        ],
        hint: 'Read the end of the dog bar.',
      ),
      drill(
        id: 'scn_early_g2_052',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many more votes did dogs get than cats?',
        answerValue: 8 - 5,
        options: numOptions((8 - 5).toDouble(), [1, -1, 2], 'scn_early_g2_052'),
        steps: [
          'Dogs: 8 votes. Cats: 5 votes.',
          'Take the cat votes from the dog votes: 8 $minus 5 = ${8 - 5}.',
          'Dogs got ${8 - 5} more votes than cats.',
        ],
        hint: 'Subtract the two bar values.',
      ),
      drill(
        id: 'scn_early_g2_053',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many votes were there in all?',
        answerValue: 8 + 5 + 6,
        options: numOptions((8 + 5 + 6).toDouble(), [1, -1, 2], 'scn_early_g2_053'),
        steps: [
          'Add the bars: 8 + 5 + 6.',
          '8 + 5 = 13, and 13 + 6 = ${8 + 5 + 6}.',
          'There were ${8 + 5 + 6} votes in all.',
        ],
        hint: 'Add all three bars.',
      ),
      drill(
        id: 'scn_early_g2_054',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'Which pet got the fewest votes?',
        answerValue: 0,
        answerText: 'cats',
        options: strOptions('cats', ['dogs', 'rabbits', 'fish'], 'scn_early_g2_054'),
        steps: [
          'Compare the bars: dogs 8, cats 5, rabbits 6.',
          'The shortest bar is the cat bar.',
          'The pet with the fewest votes is cats.',
        ],
        hint: 'Find the shortest bar.',
      ),
      drill(
        id: 'scn_early_g2_055',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question:
            'Two more kids vote for rabbits. How many votes do rabbits have now?',
        answerValue: 6 + 2,
        options: numOptions((6 + 2).toDouble(), [1, -1, 2], 'scn_early_g2_055'),
        steps: [
          'Rabbits had 6 votes.',
          'Add the new votes: 6 + 2 = ${6 + 2}.',
          'Rabbits have ${6 + 2} votes now.',
        ],
        hint: 'Add 2 to the rabbit bar.',
      ),
    ],
  ),
  // Grade 2, Data, Reading a pictograph
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.data,
    topic: 'Reading a pictograph',
    title: 'Books Read This Month',
    story:
        'A reading chart hangs in the library. Each book picture stands for 2 real books. Ava has 4 pictures, Noah has 6 pictures, and Emma has 3 pictures.',
    questions: [
      drill(
        id: 'scn_early_g2_056',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question:
            'Each picture stands for 2 books. Ava has 4 pictures. How many books did Ava read?',
        answerValue: 4 * 2,
        options: numOptions((4 * 2).toDouble(), [1, -1, 2], 'scn_early_g2_056'),
        steps: [
          'Use the key: each picture is 2 books.',
          'Count by 2s four times: 2, 4, 6, ${4 * 2}.',
          'Ava read ${4 * 2} books.',
        ],
        hint: 'Use the key and count by 2s.',
      ),
      drill(
        id: 'scn_early_g2_057',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'Noah has 6 pictures. How many books did Noah read?',
        answerValue: 6 * 2,
        options: numOptions((6 * 2).toDouble(), [1, -1, 2], 'scn_early_g2_057'),
        steps: [
          'Each picture stands for 2 books.',
          'Count by 2s six times: 2, 4, 6, 8, 10, ${6 * 2}.',
          'Noah read ${6 * 2} books.',
        ],
        hint: 'Multiply the pictures by the key value.',
      ),
      drill(
        id: 'scn_early_g2_058',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many more books did Noah read than Emma?',
        answerValue: 6 * 2 - 3 * 2,
        options: numOptions((6 * 2 - 3 * 2).toDouble(), [1, -1, 2], 'scn_early_g2_058'),
        steps: [
          'Noah read 6 × 2 = ${6 * 2} books. Emma read 3 × 2 = ${3 * 2} books.',
          'Take the smaller from the bigger: ${6 * 2} $minus ${3 * 2} = ${6 * 2 - 3 * 2}.',
          'Noah read ${6 * 2 - 3 * 2} more books than Emma.',
        ],
        hint: 'Find both totals first, then subtract.',
      ),
      drill(
        id: 'scn_early_g2_059',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many books did the three readers read in all?',
        answerValue: (4 + 6 + 3) * 2,
        options: numOptions(((4 + 6 + 3) * 2).toDouble(), [2, -2, 4], 'scn_early_g2_059'),
        steps: [
          'Add the pictures: 4 + 6 + 3 = ${4 + 6 + 3}.',
          'Each picture is 2 books: ${4 + 6 + 3} × 2 = ${(4 + 6 + 3) * 2}.',
          'They read ${(4 + 6 + 3) * 2} books in all.',
        ],
        hint: 'Add the pictures, then use the key.',
      ),
      drill(
        id: 'scn_early_g2_060',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'Who read the most books?',
        answerValue: 0,
        answerText: 'Noah',
        options: strOptions('Noah', ['Ava', 'Emma', 'Liam'], 'scn_early_g2_060'),
        steps: [
          'Compare the rows: Ava 4 pictures, Noah 6 pictures, Emma 3 pictures.',
          'The longest row belongs to Noah.',
          'Noah read the most books.',
        ],
        hint: 'Find the row with the most pictures.',
      ),
    ],
  ),
  // Grade 2, Data, Probability language
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.data,
    topic: 'Probability language',
    title: 'The Marble Bag Game',
    story:
        'At a birthday party, kids take turns pulling a marble from a bag without looking. They use probability words to talk about what might come out.',
    questions: [
      drill(
        id: 'scn_early_g2_061',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question:
            'The bag holds only red marbles. Mia pulls one marble out. How likely is it that the marble is red?',
        answerValue: 0,
        answerText: 'certain',
        options:
            strOptions('certain', ['likely', 'unlikely', 'impossible'], 'scn_early_g2_061'),
        steps: [
          'Every marble in the bag is red.',
          'The marble must be red.',
          'It is certain.',
        ],
        hint: 'It must happen every time.',
      ),
      drill(
        id: 'scn_early_g2_062',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question:
            'The bag holds only red marbles. How likely is it that a pulled marble is green?',
        answerValue: 0,
        answerText: 'impossible',
        options:
            strOptions('impossible', ['certain', 'likely', 'unlikely'], 'scn_early_g2_062'),
        steps: [
          'There are no green marbles in the bag at all.',
          'A green marble can never come out.',
          'It is impossible.',
        ],
        hint: 'It can never happen.',
      ),
      drill(
        id: 'scn_early_g2_063',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question:
            'The bag holds 9 blue marbles and 1 yellow marble. How likely is it that a pulled marble is blue?',
        answerValue: 0,
        answerText: 'likely',
        options:
            strOptions('likely', ['unlikely', 'impossible', 'certain'], 'scn_early_g2_063'),
        steps: [
          'Most of the marbles in the bag are blue.',
          'Blue will come out most of the time.',
          'It is likely.',
        ],
        hint: 'Blue fills most of the bag.',
      ),
      drill(
        id: 'scn_early_g2_064',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question:
            'The bag holds 9 blue marbles and 1 yellow marble. How likely is it that a pulled marble is yellow?',
        answerValue: 0,
        answerText: 'unlikely',
        options:
            strOptions('unlikely', ['likely', 'certain', 'impossible'], 'scn_early_g2_064'),
        steps: [
          'Only 1 marble in the bag is yellow.',
          'Yellow does not come out often.',
          'It is unlikely.',
        ],
        hint: 'Yellow is just a tiny part of the bag.',
      ),
      drill(
        id: 'scn_early_g2_065',
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        question:
            'The bag holds 5 red marbles and 5 blue marbles. A pulled marble could be red or blue. Which word best fits pulling a red marble?',
        answerValue: 0,
        answerText: 'equally likely',
        options: strOptions('equally likely', ['certain', 'impossible', 'unlikely'],
            'scn_early_g2_065'),
        steps: [
          'The bag has the same number of red and blue marbles.',
          'Red and blue have the same chance.',
          'Pulling a red marble is equally likely.',
        ],
        hint: 'The two colours have equal counts.',
      ),
    ],
  ),
  // Grade 2, Spatial, Measuring in centimetres
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.spatial,
    topic: 'Measuring in centimetres',
    title: 'Measuring Craft Sticks',
    story:
        'Emma makes a picture frame from craft sticks at the kitchen table. She measures every stick with a ruler in centimetres before she glues it.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_066',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'A red stick is 14 cm long and a blue stick is 9 cm long. How much longer is the red stick?',
        answerValue: 14 - 9,
        steps: [
          'Take the shorter length from the longer length.',
          '14 $minus 9 = ${14 - 9}.',
          'The red stick is ${14 - 9} cm longer.',
        ],
        hint: 'Subtract the two lengths.',
      ),
      wordProblem(
        id: 'scn_early_g2_067',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'Emma glues two sticks end to end. One is 8 cm and the other is 7 cm. How long are they together?',
        answerValue: 8 + 7,
        steps: [
          'Add the two lengths.',
          '8 + 7 = ${8 + 7}.',
          'Together they are ${8 + 7} cm long.',
        ],
        hint: 'Add the lengths end to end.',
      ),
      wordProblem(
        id: 'scn_early_g2_068',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'A pencil measures 16 cm. A crayon measures 10 cm. How much shorter is the crayon?',
        answerValue: 16 - 10,
        steps: [
          'Take the crayon length from the pencil length.',
          '16 $minus 10 = ${16 - 10}.',
          'The crayon is ${16 - 10} cm shorter.',
        ],
        hint: 'Subtract the smaller length from the bigger one.',
      ),
      wordProblem(
        id: 'scn_early_g2_069',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'Emma needs a stick that is 20 cm long. She has a stick that is 13 cm long. How many more centimetres does she need?',
        answerValue: 20 - 13,
        steps: [
          'Take the length she has from the length she needs.',
          '20 $minus 13 = ${20 - 13}.',
          'She needs ${20 - 13} more centimetres.',
        ],
        hint: 'Subtract what she has from what she needs.',
      ),
      wordProblem(
        id: 'scn_early_g2_070',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        question:
            'Three sticks measure 5 cm, 6 cm, and 9 cm. How long are all three sticks together?',
        answerValue: 5 + 6 + 9,
        steps: [
          'Add the lengths one at a time.',
          '5 + 6 = 11, and 11 + 9 = ${5 + 6 + 9}.',
          'All three sticks are ${5 + 6 + 9} cm together.',
        ],
        hint: 'Add the three lengths.',
      ),
    ],
  ),
  // Grade 2, Spatial, Centimetres and metres
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.spatial,
    topic: 'Centimetres and metres',
    title: 'The Big Kite String',
    story:
        'On a windy day at the park, Dad measures kite string and ribbon in metres, while Jack measures his own smaller pieces in centimetres.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_071',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'The kite string is 2 metres long. How many centimetres is that?',
        answerValue: 2 * 100,
        steps: [
          'One metre is 100 centimetres.',
          'Count by 100s two times: 100, ${2 * 100}.',
          'Two metres is ${2 * 100} centimetres.',
        ],
        hint: 'Each metre is 100 centimetres.',
      ),
      wordProblem(
        id: 'scn_early_g2_072',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'A ribbon is 300 centimetres long. How many metres is that?',
        answerValue: (300 ~/ 100).toDouble(),
        steps: [
          'Count the groups of 100 in 300.',
          '300 has 3 groups of 100.',
          'The ribbon is ${300 ~/ 100} metres long.',
        ],
        hint: 'How many hundreds are in 300?',
      ),
      wordProblem(
        id: 'scn_early_g2_073',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'Jack jumps 1 metre. His sister jumps 100 centimetres. How many centimetres did they each jump, starting with Jack?',
        answerValue: 100,
        steps: [
          'One metre is the same as 100 centimetres.',
          'Jack jumped 1 metre, which is 100 centimetres.',
          'They each jumped 100 centimetres.',
        ],
        hint: 'One metre equals 100 centimetres.',
      ),
      wordProblem(
        id: 'scn_early_g2_074',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'A skipping rope is 4 metres long. How many centimetres is that?',
        answerValue: 4 * 100,
        steps: [
          'One metre is 100 centimetres.',
          'Count by 100s four times: 100, 200, 300, ${4 * 100}.',
          'The rope is ${4 * 100} centimetres long.',
        ],
        hint: 'Multiply the metres by 100.',
      ),
      wordProblem(
        id: 'scn_early_g2_075',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        question:
            'A ribbon of 500 centimetres is cut into metre long pieces. How many pieces does Dad get?',
        answerValue: (500 ~/ 100).toDouble(),
        steps: [
          'Each piece is 1 metre, which is 100 centimetres.',
          'Count the groups of 100 in 500: 5 groups.',
          'Dad gets ${500 ~/ 100} pieces.',
        ],
        hint: 'Count the hundreds in 500.',
      ),
    ],
  ),
  // Grade 2, Spatial, Telling time
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.spatial,
    topic: 'Telling time',
    title: 'Saturday Morning',
    story:
        'It is Saturday morning and Ruby has a busy day. The kitchen clock shows the time for breakfast, soccer, and a visit to the library.',
    questions: [
      drill(
        id: 'scn_early_g2_076',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'The long hand points to 6 and the short hand is halfway between 8 and 9. What time is it?',
        answerValue: 8.5,
        answerText: 'half past 8',
        options: strOptions('half past 8',
            ['half past 9', '8 o\'clock', '6 o\'clock'], 'scn_early_g2_076'),
        steps: [
          'The long hand on 6 means half an hour has passed.',
          'The short hand is just past 8.',
          'The time is half past 8.',
        ],
        hint: 'Half past means 30 minutes after the hour.',
      ),
      drill(
        id: 'scn_early_g2_077',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'Soccer starts when the long hand points to 6 and the short hand is halfway between 10 and 11. What time does soccer start?',
        answerValue: 10.5,
        answerText: 'half past 10',
        options: strOptions('half past 10',
            ['half past 11', '10 o\'clock', 'half past 9'], 'scn_early_g2_077'),
        steps: [
          'The long hand on 6 means half past the hour.',
          'The short hand is just past 10.',
          'Soccer starts at half past 10.',
        ],
        hint: 'The short hand tells which hour it is just past.',
      ),
      drill(
        id: 'scn_early_g2_078',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'Breakfast is at half past 7. Ruby wakes up at 7 o\'clock. How many minutes does she wait for breakfast?',
        answerValue: 30,
        options: numOptions(30, [10, -10, 20], 'scn_early_g2_078'),
        steps: [
          'Half past 7 is 30 minutes after 7 o\'clock.',
          'Ruby waits 30 minutes.',
          'The answer is 30 minutes.',
        ],
        hint: 'Half an hour is 30 minutes.',
      ),
      drill(
        id: 'scn_early_g2_079',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'The long hand points to 12 and the short hand points to 3. What time is it?',
        answerValue: 3,
        answerText: '3 o\'clock',
        options: strOptions('3 o\'clock',
            ['half past 3', '12 o\'clock', 'half past 12'], 'scn_early_g2_079'),
        steps: [
          'The long hand on 12 means a new hour is starting.',
          'The short hand points to 3.',
          'The time is 3 o\'clock.',
        ],
        hint: 'The long hand on 12 means o\'clock.',
      ),
      drill(
        id: 'scn_early_g2_080',
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        question:
            'The library visit ends at half past 4. It starts at half past 3. How many minutes does the visit last?',
        answerValue: 60,
        options: numOptions(60, [10, -10, 30], 'scn_early_g2_080'),
        steps: [
          'From half past 3 to half past 4 is one full hour.',
          'One full hour is 60 minutes.',
          'The visit lasts 60 minutes.',
        ],
        hint: 'One hour is 60 minutes.',
      ),
    ],
  ),
  // Grade 2, Financial, Adding money in cents
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.financial,
    topic: 'Adding money in cents',
    title: 'The Lemonade Stand',
    story:
        'Two sisters run a lemonade stand on their street on a sunny day. Customers pay with coins, and the sisters add up the cents in their money jar.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_081',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'A customer pays with a quarter, a dime, and a nickel. How many cents is that in all?',
        answerValue: 25 + 10 + 5,
        steps: [
          'The coins are worth 25, 10, and 5 cents.',
          'Add them: 25 + 10 = 35, and 35 + 5 = ${25 + 10 + 5}.',
          'The customer pays ${25 + 10 + 5} cents in all.',
        ],
        hint: 'Say each coin value, then add.',
      ),
      wordProblem(
        id: 'scn_early_g2_082',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'The jar holds 2 quarters. How many cents are in the jar?',
        answerValue: 25 + 25,
        steps: [
          'Each quarter is 25 cents.',
          'Add them: 25 + 25 = ${25 + 25}.',
          'The jar holds ${25 + 25} cents.',
        ],
        hint: 'Add 25 and 25.',
      ),
      wordProblem(
        id: 'scn_early_g2_083',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'A customer pays with 3 dimes and 1 nickel. How many cents is that in all?',
        answerValue: 10 + 10 + 10 + 5,
        steps: [
          'The coins are worth 10, 10, 10, and 5 cents.',
          'Add them: 10 + 10 + 10 = 30, and 30 + 5 = ${10 + 10 + 10 + 5}.',
          'The customer pays ${10 + 10 + 10 + 5} cents in all.',
        ],
        hint: 'Add the dimes first.',
      ),
      wordProblem(
        id: 'scn_early_g2_084',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'The sisters count a quarter, a quarter, and a dime. How many cents do they count?',
        answerValue: 25 + 25 + 10,
        steps: [
          'The coins are worth 25, 25, and 10 cents.',
          'Add them: 25 + 25 = 50, and 50 + 10 = ${25 + 25 + 10}.',
          'They count ${25 + 25 + 10} cents.',
        ],
        hint: 'Start with the two quarters.',
      ),
      wordProblem(
        id: 'scn_early_g2_085',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        question:
            'A kind neighbour pays with 4 nickels. How many cents is that in all?',
        answerValue: 5 * 4,
        steps: [
          'Each nickel is 5 cents.',
          'Count by 5s four times: 5, 10, 15, ${5 * 4}.',
          'The neighbour pays ${5 * 4} cents in all.',
        ],
        hint: 'Count by 5s.',
      ),
    ],
  ),
  // Grade 2, Financial, Change from a dollar
  ScenarioSet(
    grade: GradeLevel.two,
    strand: Strand.financial,
    topic: 'Change from a dollar',
    title: 'Buying a Treat',
    story:
        'Leo takes a dollar coin to the bakery counter to buy small treats. Each time, the baker gives him change from his dollar.',
    questions: [
      wordProblem(
        id: 'scn_early_g2_086',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A muffin costs 65 cents. Leo pays with a dollar. How many cents change does he get?',
        answerValue: 100 - 65,
        steps: [
          'One dollar is 100 cents.',
          'Take the cost away: 100 $minus 65 = ${100 - 65}.',
          'Leo gets ${100 - 65} cents change.',
        ],
        hint: 'Take the cost away from 100 cents.',
      ),
      wordProblem(
        id: 'scn_early_g2_087',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A cookie costs 40 cents. Leo pays with a dollar. How many cents change does he get?',
        answerValue: 100 - 40,
        steps: [
          'One dollar is 100 cents.',
          'Take the cost away: 100 $minus 40 = ${100 - 40}.',
          'Leo gets ${100 - 40} cents change.',
        ],
        hint: 'Count up from 40 to 100.',
      ),
      wordProblem(
        id: 'scn_early_g2_088',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A tart costs 78 cents. Leo pays with a dollar. How many cents change does he get?',
        answerValue: 100 - 78,
        steps: [
          'One dollar is 100 cents.',
          'Take the cost away: 100 $minus 78 = ${100 - 78}.',
          'Leo gets ${100 - 78} cents change.',
        ],
        hint: 'Take the cost away from 100 cents.',
      ),
      wordProblem(
        id: 'scn_early_g2_089',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A bun costs 25 cents. Leo pays with a dollar. How many cents change does he get?',
        answerValue: 100 - 25,
        steps: [
          'One dollar is 100 cents.',
          'Take the cost away: 100 $minus 25 = ${100 - 25}.',
          'Leo gets ${100 - 25} cents change.',
        ],
        hint: '100 take away 25.',
      ),
      wordProblem(
        id: 'scn_early_g2_090',
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        question:
            'A small loaf costs 51 cents. Leo pays with a dollar. How many cents change does he get?',
        answerValue: 100 - 51,
        steps: [
          'One dollar is 100 cents.',
          'Take the cost away: 100 $minus 51 = ${100 - 51}.',
          'Leo gets ${100 - 51} cents change.',
        ],
        hint: 'Take the cost away from 100 cents.',
      ),
    ],
  ),
  // Grade 3, Number, Place value to 1000
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Place value to 1000',
    title: 'The School Library Count',
    story:
        'Hannah helps the librarian count the books in the school library. The counts reach into the hundreds, so she reads each number by its hundreds, tens, and ones.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_001',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'There are 638 picture books. What is the value of the digit 6 in 638?',
        answerValue: 600,
        steps: [
          'The 6 sits in the hundreds place.',
          'Six hundreds are worth 600.',
          'The value of the digit 6 is 600.',
        ],
        hint: 'Which place is the 6 in?',
      ),
      wordProblem(
        id: 'scn_early_g3_002',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'There are 638 picture books. What is the value of the digit 3 in 638?',
        answerValue: 30,
        steps: [
          'The 3 sits in the tens place.',
          'Three tens are worth 30.',
          'The value of the digit 3 is 30.',
        ],
        hint: 'The 3 is in the tens place.',
      ),
      wordProblem(
        id: 'scn_early_g3_003',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'Hannah builds a count with 4 hundreds, 7 tens, and 2 ones. What number does she build?',
        answerValue: 400 + 70 + 2,
        steps: [
          'Add the parts: 400 + 70 + 2.',
          '400 + 70 = 470, and 470 + 2 = ${400 + 70 + 2}.',
          'Hannah builds the number ${400 + 70 + 2}.',
        ],
        hint: 'Put the hundreds, tens, and ones together.',
      ),
      wordProblem(
        id: 'scn_early_g3_004',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'A shelf count is 957 books. What is the value of the digit 5 in 957?',
        answerValue: 50,
        steps: [
          'The 5 sits in the tens place.',
          'Five tens are worth 50.',
          'The value of the digit 5 is 50.',
        ],
        hint: 'Look at the place of the 5.',
      ),
      wordProblem(
        id: 'scn_early_g3_005',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        question:
            'Hannah writes the count 825 in parts. How many hundreds are in 825?',
        answerValue: 8,
        steps: [
          'Look at the first digit of 825.',
          'The 8 stands for 8 hundreds.',
          'There are 8 hundreds in 825.',
        ],
        hint: 'The first digit tells the hundreds.',
      ),
    ],
  ),
  // Grade 3, Number, Adding within 1000
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Adding within 1000',
    title: 'The Recycling Drive',
    story:
        'The school runs a recycling drive. Each class collects cans and bottles, and the counts are added together at the end of every week.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_006',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'One class collects 456 cans. Another class collects 278 cans. How many cans do they collect in all?',
        answerValue: 456 + 278,
        steps: [
          'Split 278 into 200, 70, and 8.',
          'Add the parts: 456 + 200 = ${456 + 200}, then ${456 + 200} + 70 = ${456 + 270}, then ${456 + 270} + 8 = ${456 + 278}.',
          'They collect ${456 + 278} cans in all.',
        ],
        hint: 'Add the hundreds, tens, and ones one at a time.',
      ),
      wordProblem(
        id: 'scn_early_g3_007',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'The gym bin holds 389 bottles. A class adds 245 more bottles. How many bottles are in the bin now?',
        answerValue: 389 + 245,
        steps: [
          'Split 245 into 200, 40, and 5.',
          'Add the parts: 389 + 200 = ${389 + 200}, then ${389 + 200} + 40 = ${389 + 240}, then ${389 + 240} + 5 = ${389 + 245}.',
          'There are ${389 + 245} bottles in the bin now.',
        ],
        hint: 'Split the second number into its parts.',
      ),
      wordProblem(
        id: 'scn_early_g3_008',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'On Monday the school collects 527 cans. On Tuesday it collects 368 cans. How many cans is that in all?',
        answerValue: 527 + 368,
        steps: [
          'Split 368 into 300, 60, and 8.',
          'Add the parts: 527 + 300 = ${527 + 300}, then ${527 + 300} + 60 = ${527 + 360}, then ${527 + 360} + 8 = ${527 + 368}.',
          'The school collects ${527 + 368} cans in all.',
        ],
        hint: 'Add one place value part at a time.',
      ),
      wordProblem(
        id: 'scn_early_g3_009',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'A truck picks up 246 bottles from one school and 157 bottles from another school. How many bottles does the truck carry?',
        answerValue: 246 + 157,
        steps: [
          'Split 157 into 100, 50, and 7.',
          'Add the parts: 246 + 100 = ${246 + 100}, then ${246 + 100} + 50 = ${246 + 150}, then ${246 + 150} + 7 = ${246 + 157}.',
          'The truck carries ${246 + 157} bottles.',
        ],
        hint: 'Add the hundreds first.',
      ),
      wordProblem(
        id: 'scn_early_g3_010',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        question:
            'The drive total is 678 cans. One more class brings 189 cans. What is the new total?',
        answerValue: 678 + 189,
        steps: [
          'Split 189 into 100, 80, and 9.',
          'Add the parts: 678 + 100 = ${678 + 100}, then ${678 + 100} + 80 = ${678 + 180}, then ${678 + 180} + 9 = ${678 + 189}.',
          'The new total is ${678 + 189} cans.',
        ],
        hint: 'Add the parts of 189 one at a time.',
      ),
    ],
  ),
  // Grade 3, Number, Subtracting within 1000
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Subtracting within 1000',
    title: 'The Bake Sale Leftovers',
    story:
        'A community bake sale starts each morning with trays full of treats. As treats sell during the day, the helpers subtract to find what is left.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_011',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'The sale starts with 825 muffins. By lunch, 367 muffins have sold. How many muffins are left?',
        answerValue: 825 - 367,
        steps: [
          'Split 367 into 300, 60, and 7.',
          'Take away the parts: 825 $minus 300 = ${825 - 300}, then ${825 - 300} $minus 60 = ${825 - 360}, then ${825 - 360} $minus 7 = ${825 - 367}.',
          'There are ${825 - 367} muffins left.',
        ],
        hint: 'Take away the hundreds, tens, and ones one at a time.',
      ),
      wordProblem(
        id: 'scn_early_g3_012',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'There are 642 cookies on the table. A school group buys 285 cookies. How many cookies are left?',
        answerValue: 642 - 285,
        steps: [
          'Split 285 into 200, 80, and 5.',
          'Take away the parts: 642 $minus 200 = ${642 - 200}, then ${642 - 200} $minus 80 = ${642 - 280}, then ${642 - 280} $minus 5 = ${642 - 285}.',
          'There are ${642 - 285} cookies left.',
        ],
        hint: 'Split the number you take away.',
      ),
      wordProblem(
        id: 'scn_early_g3_013',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'The bakers make 913 tarts. They sell 476 tarts by the end of the day. How many tarts are left?',
        answerValue: 913 - 476,
        steps: [
          'Split 476 into 400, 70, and 6.',
          'Take away the parts: 913 $minus 400 = ${913 - 400}, then ${913 - 400} $minus 70 = ${913 - 470}, then ${913 - 470} $minus 6 = ${913 - 476}.',
          'There are ${913 - 476} tarts left.',
        ],
        hint: 'Take away one place value part at a time.',
      ),
      wordProblem(
        id: 'scn_early_g3_014',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'A tray holds 504 buns. The lunch crowd buys 268 buns. How many buns stay on the tray?',
        answerValue: 504 - 268,
        steps: [
          'Split 268 into 200, 60, and 8.',
          'Take away the parts: 504 $minus 200 = ${504 - 200}, then ${504 - 200} $minus 60 = ${504 - 260}, then ${504 - 260} $minus 8 = ${504 - 268}.',
          '${504 - 268} buns stay on the tray.',
        ],
        hint: 'Take away the hundreds first.',
      ),
      wordProblem(
        id: 'scn_early_g3_015',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        question:
            'The sale has 731 loaves at the start of the week. By Friday, 359 loaves have sold. How many loaves are left?',
        answerValue: 731 - 359,
        steps: [
          'Split 359 into 300, 50, and 9.',
          'Take away the parts: 731 $minus 300 = ${731 - 300}, then ${731 - 300} $minus 50 = ${731 - 350}, then ${731 - 350} $minus 9 = ${731 - 359}.',
          'There are ${731 - 359} loaves left.',
        ],
        hint: 'Split 359 into its parts.',
      ),
    ],
  ),
  // Grade 3, Number, Multiplication to 7 by 7
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Multiplication to 7 by 7',
    title: 'Snack Packs for the Trip',
    story:
        'For a class trip to the science centre, teachers pack snacks into bags. Every bag holds the same number of snacks, so multiplication gives each total fast.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_016',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'There are 6 bags with 4 juice boxes in each bag. How many juice boxes are there in all?',
        answerValue: 6 * 4,
        steps: [
          'Six bags of 4 means 6 groups of 4.',
          'Count by 4s six times: 4, 8, 12, 16, 20, ${6 * 4}.',
          'There are ${6 * 4} juice boxes in all.',
        ],
        hint: 'Count by 4s for each bag.',
      ),
      wordProblem(
        id: 'scn_early_g3_017',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'Seven kids each get 5 crackers. How many crackers are given out in all?',
        answerValue: 7 * 5,
        steps: [
          'Seven kids with 5 each means 7 groups of 5.',
          'Count by 5s seven times: 5, 10, 15, 20, 25, 30, ${7 * 5}.',
          '${7 * 5} crackers are given out in all.',
        ],
        hint: 'Skip count by 5s.',
      ),
      wordProblem(
        id: 'scn_early_g3_018',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'Four tables each hold 7 granola bars. How many granola bars are there in all?',
        answerValue: 4 * 7,
        steps: [
          'Four tables of 7 means 4 groups of 7.',
          'Count by 7s four times: 7, 14, 21, ${4 * 7}.',
          'There are ${4 * 7} granola bars in all.',
        ],
        hint: 'Count by 7s for each table.',
      ),
      wordProblem(
        id: 'scn_early_g3_019',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'Six boxes each hold 6 muffins. How many muffins are there in all?',
        answerValue: 6 * 6,
        steps: [
          'Six boxes of 6 means 6 groups of 6.',
          'Count by 6s six times: 6, 12, 18, 24, 30, ${6 * 6}.',
          'There are ${6 * 6} muffins in all.',
        ],
        hint: 'Count by 6s six times.',
      ),
      wordProblem(
        id: 'scn_early_g3_020',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        question:
            'Seven bags each hold 3 oranges. How many oranges are there in all?',
        answerValue: 7 * 3,
        steps: [
          'Seven bags of 3 means 7 groups of 3.',
          'Count by 3s seven times: 3, 6, 9, 12, 15, 18, ${7 * 3}.',
          'There are ${7 * 3} oranges in all.',
        ],
        hint: 'Skip count by 3s.',
      ),
    ],
  ),
  // Grade 3, Number, Division facts
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Division facts',
    title: 'Sharing with the Whole Team',
    story:
        'After soccer practice, the coach shares snacks and balls equally among the players. Division tells how many each player gets.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_021',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'The coach shares 24 orange slices equally among 4 players. How many slices does each player get?',
        answerValue: (24 ~/ 4).toDouble(),
        steps: [
          'Ask what times 4 makes 24.',
          'Six times 4 is 24, so 24 ÷ 4 = ${24 ~/ 4}.',
          'Each player gets ${24 ~/ 4} slices.',
        ],
        hint: 'Use the matching multiplication fact.',
      ),
      wordProblem(
        id: 'scn_early_g3_022',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'There are 35 water bottles packed into 5 equal rows. How many bottles are in each row?',
        answerValue: (35 ~/ 5).toDouble(),
        steps: [
          'Ask what times 5 makes 35.',
          'Seven times 5 is 35, so 35 ÷ 5 = ${35 ~/ 5}.',
          'Each row has ${35 ~/ 5} bottles.',
        ],
        hint: 'Think of the 5 times table.',
      ),
      wordProblem(
        id: 'scn_early_g3_023',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'The coach splits 28 players into 7 equal teams. How many players are on each team?',
        answerValue: (28 ~/ 7).toDouble(),
        steps: [
          'Ask what times 7 makes 28.',
          'Four times 7 is 28, so 28 ÷ 7 = ${28 ~/ 7}.',
          'Each team has ${28 ~/ 7} players.',
        ],
        hint: 'Use the matching multiplication fact.',
      ),
      wordProblem(
        id: 'scn_early_g3_024',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'Forty soccer balls go equally into 5 bins. How many balls go into each bin?',
        answerValue: (40 ~/ 5).toDouble(),
        steps: [
          'Ask what times 5 makes 40.',
          'Eight times 5 is 40, so 40 ÷ 5 = ${40 ~/ 5}.',
          'Each bin gets ${40 ~/ 5} balls.',
        ],
        hint: 'Think of the 5 times table.',
      ),
      wordProblem(
        id: 'scn_early_g3_025',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        question:
            'Twenty one cones are set out in 7 equal lines. How many cones are in each line?',
        answerValue: (21 ~/ 7).toDouble(),
        steps: [
          'Ask what times 7 makes 21.',
          'Three times 7 is 21, so 21 ÷ 7 = ${21 ~/ 7}.',
          'Each line has ${21 ~/ 7} cones.',
        ],
        hint: 'Use the matching multiplication fact.',
      ),
    ],
  ),
  // Grade 3, Number, Fractions of a set
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Fractions of a set',
    title: 'The Marble Collection',
    story:
        'Dev keeps his marbles in a pouch and sorts them by colour. Fractions describe what part of the whole set each colour makes.',
    questions: [
      drill(
        id: 'scn_early_g3_026',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are 12 marbles in the pouch. Three of them are red. What fraction of the marbles are red?',
        answerValue: 3 / 12,
        answerText: fracStr(3, 12),
        options:
            strOptions(fracStr(3, 12), ['1/2', '3/10', '1/12'], 'scn_early_g3_026'),
        steps: [
          'The whole set is 12 marbles, so the bottom number is 12.',
          'The red part is 3, and 3/12 simplifies to ${fracStr(3, 12)}.',
          '${fracStr(3, 12)} of the marbles are red.',
        ],
        hint: 'The bottom number is the whole set.',
      ),
      drill(
        id: 'scn_early_g3_027',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are 8 marbles in the pouch. Two of them are blue. What fraction of the marbles are blue?',
        answerValue: 2 / 8,
        answerText: fracStr(2, 8),
        options:
            strOptions(fracStr(2, 8), ['1/2', '2/10', '1/8'], 'scn_early_g3_027'),
        steps: [
          'The whole set is 8 marbles, so the bottom number is 8.',
          'The blue part is 2, and 2/8 simplifies to ${fracStr(2, 8)}.',
          '${fracStr(2, 8)} of the marbles are blue.',
        ],
        hint: 'Simplify the fraction when you can.',
      ),
      drill(
        id: 'scn_early_g3_028',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are 10 marbles in the pouch. Five of them are green. What fraction of the marbles are green?',
        answerValue: 5 / 10,
        answerText: fracStr(5, 10),
        options:
            strOptions(fracStr(5, 10), ['1/5', '5/12', '1/10'], 'scn_early_g3_028'),
        steps: [
          'The whole set is 10 marbles, so the bottom number is 10.',
          'The green part is 5, and 5/10 simplifies to ${fracStr(5, 10)}.',
          '${fracStr(5, 10)} of the marbles are green.',
        ],
        hint: 'Half of the set is green.',
      ),
      drill(
        id: 'scn_early_g3_029',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are 6 marbles in the pouch. Four of them are yellow. What fraction of the marbles are yellow?',
        answerValue: 4 / 6,
        answerText: fracStr(4, 6),
        options:
            strOptions(fracStr(4, 6), ['1/3', '4/10', '1/6'], 'scn_early_g3_029'),
        steps: [
          'The whole set is 6 marbles, so the bottom number is 6.',
          'The yellow part is 4, and 4/6 simplifies to ${fracStr(4, 6)}.',
          '${fracStr(4, 6)} of the marbles are yellow.',
        ],
        hint: 'The bottom number is the whole set.',
      ),
      drill(
        id: 'scn_early_g3_030',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        question:
            'There are 9 marbles in the pouch. Three of them are black. What fraction of the marbles are black?',
        answerValue: 3 / 9,
        answerText: fracStr(3, 9),
        options:
            strOptions(fracStr(3, 9), ['1/2', '3/10', '1/9'], 'scn_early_g3_030'),
        steps: [
          'The whole set is 9 marbles, so the bottom number is 9.',
          'The black part is 3, and 3/9 simplifies to ${fracStr(3, 9)}.',
          '${fracStr(3, 9)} of the marbles are black.',
        ],
        hint: 'Simplify the fraction when you can.',
      ),
    ],
  ),
  // Grade 3, Number, Fractions of a whole
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.number,
    topic: 'Fractions of a whole',
    title: 'Baking Day Pies',
    story:
        'Uncle Ray bakes pies for a family dinner. Each pie is cut into equal slices, and fractions tell how much of a pie each person eats.',
    questions: [
      drill(
        id: 'scn_early_g3_031',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A pie is cut into 8 equal slices. Sara eats 3 slices. What fraction of the pie does Sara eat?',
        answerValue: 3 / 8,
        answerText: fracStr(3, 8),
        options:
            strOptions(fracStr(3, 8), ['1/3', '1/2', '5/8'], 'scn_early_g3_031'),
        steps: [
          'The pie has 8 equal slices in all.',
          'Sara eats 3 of the 8 slices.',
          'Sara eats ${fracStr(3, 8)} of the pie.',
        ],
        hint: 'The bottom number is all the equal slices.',
      ),
      drill(
        id: 'scn_early_g3_032',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A cake is cut into 4 equal pieces. Omar eats 1 piece. What fraction of the cake does Omar eat?',
        answerValue: 1 / 4,
        answerText: fracStr(1, 4),
        options:
            strOptions(fracStr(1, 4), ['1/2', '3/4', '4/4'], 'scn_early_g3_032'),
        steps: [
          'The cake has 4 equal pieces in all.',
          'Omar eats 1 of the 4 pieces.',
          'Omar eats ${fracStr(1, 4)} of the cake.',
        ],
        hint: 'Count all the equal pieces first.',
      ),
      drill(
        id: 'scn_early_g3_033',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A melon is cut into 8 equal pieces. Dad eats 5 pieces. What fraction of the melon does Dad eat?',
        answerValue: 5 / 8,
        answerText: fracStr(5, 8),
        options:
            strOptions(fracStr(5, 8), ['1/2', '3/4', '3/8'], 'scn_early_g3_033'),
        steps: [
          'The melon has 8 equal pieces in all.',
          'Dad eats 5 of the 8 pieces.',
          'Dad eats ${fracStr(5, 8)} of the melon.',
        ],
        hint: 'The top number counts the pieces eaten.',
      ),
      drill(
        id: 'scn_early_g3_034',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A tart is cut into 3 equal pieces. Sara eats 2 pieces. What fraction of the tart does Sara eat?',
        answerValue: 2 / 3,
        answerText: fracStr(2, 3),
        options:
            strOptions(fracStr(2, 3), ['1/3', '1', '2/5'], 'scn_early_g3_034'),
        steps: [
          'The tart has 3 equal pieces in all.',
          'Sara eats 2 of the 3 pieces.',
          'Sara eats ${fracStr(2, 3)} of the tart.',
        ],
        hint: 'The bottom number is 3 this time.',
      ),
      drill(
        id: 'scn_early_g3_035',
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        question:
            'A pie is cut into 8 equal slices. Six slices are eaten at dinner. What fraction of the pie is eaten?',
        answerValue: 6 / 8,
        answerText: fracStr(6, 8),
        options:
            strOptions(fracStr(6, 8), ['1/2', '6/10', '1/4'], 'scn_early_g3_035'),
        steps: [
          'The pie has 8 equal slices in all.',
          'Six slices are eaten, and 6/8 simplifies to ${fracStr(6, 8)}.',
          '${fracStr(6, 8)} of the pie is eaten.',
        ],
        hint: 'Simplify the fraction when you can.',
      ),
    ],
  ),
  // Grade 3, Algebra, Number patterns
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.algebra,
    topic: 'Number patterns',
    title: 'The Train of Numbers',
    story:
        'At the fall fair, a little train carries number cards on each car. Every train follows a rule, and the last car is always missing its number.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_036',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'One train reads 3, 6, 12, and then a blank car. Each number doubles. What number goes on the blank car?',
        answerValue: 12 * 2,
        steps: [
          'The rule is to double each number.',
          'Double the last number: 12 × 2 = ${12 * 2}.',
          'The blank car gets ${12 * 2}.',
        ],
        hint: 'Doubling means times 2.',
      ),
      wordProblem(
        id: 'scn_early_g3_037',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A train reads 2, 7, 12, 17, and then a blank car. What number goes on the blank car?',
        answerValue: 17 + 5,
        steps: [
          'Find the rule: each number is 5 more than the one before it.',
          'Add 5 to the last number: 17 + 5 = ${17 + 5}.',
          'The blank car gets ${17 + 5}.',
        ],
        hint: 'Compare two numbers that sit side by side.',
      ),
      wordProblem(
        id: 'scn_early_g3_038',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A train reads 40, 36, 32, 28, and then a blank car. What number goes on the blank car?',
        answerValue: 28 - 4,
        steps: [
          'Find the rule: each number is 4 less than the one before it.',
          'Take 4 from the last number: 28 $minus 4 = ${28 - 4}.',
          'The blank car gets ${28 - 4}.',
        ],
        hint: 'The numbers shrink by the same amount.',
      ),
      wordProblem(
        id: 'scn_early_g3_039',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'A train reads 5, 15, 25, 35, and then a blank car. What number goes on the blank car?',
        answerValue: 35 + 10,
        steps: [
          'Find the rule: each number is 10 more than the one before it.',
          'Add 10 to the last number: 35 + 10 = ${35 + 10}.',
          'The blank car gets ${35 + 10}.',
        ],
        hint: 'Count the jump between numbers.',
      ),
      wordProblem(
        id: 'scn_early_g3_040',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        question:
            'The last train reads 7, 14, 21, and then a blank car. What number goes on the blank car?',
        answerValue: 21 + 7,
        steps: [
          'Find the rule: each number is 7 more than the one before it.',
          'Add 7 to the last number: 21 + 7 = ${21 + 7}.',
          'The blank car gets ${21 + 7}.',
        ],
        hint: 'The pattern counts by a familiar number.',
      ),
    ],
  ),
  // Grade 3, Algebra, Simple equations
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.algebra,
    topic: 'Simple equations',
    title: 'The Mystery Box',
    story:
        'A mystery box game hides counters under a cup. Each round gives an equation, and solving it tells how many counters are hiding.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_041',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question:
            'The first round says x + 7 = 15. How many counters are hiding, so what is x?',
        answerValue: 15 - 7,
        steps: [
          'Do the opposite of adding 7: subtract 7 from both sides.',
          'x = 15 $minus 7 = ${15 - 7}.',
          'There are ${15 - 7} counters hiding, so x is ${15 - 7}.',
        ],
        hint: 'Undo the adding by subtracting.',
      ),
      wordProblem(
        id: 'scn_early_g3_042',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question: 'The next round says x $minus 5 = 11. What is x?',
        answerValue: 11 + 5,
        steps: [
          'Do the opposite of subtracting 5: add 5 to both sides.',
          'x = 11 + 5 = ${11 + 5}.',
          'x is ${11 + 5}.',
        ],
        hint: 'Undo the subtracting by adding.',
      ),
      wordProblem(
        id: 'scn_early_g3_043',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question: 'Another round says x + 19 = 42. What is x?',
        answerValue: 42 - 19,
        steps: [
          'Subtract 19 from both sides.',
          'x = 42 $minus 19 = ${42 - 19}.',
          'x is ${42 - 19}.',
        ],
        hint: 'Take 19 away from 42.',
      ),
      wordProblem(
        id: 'scn_early_g3_044',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question: 'A tricky round says 24 $minus x = 9. What is x?',
        answerValue: 24 - 9,
        steps: [
          'The hidden number is what was taken away from 24 to leave 9.',
          'x = 24 $minus 9 = ${24 - 9}.',
          'x is ${24 - 9}.',
        ],
        hint: 'Take the result away from the starting number.',
      ),
      wordProblem(
        id: 'scn_early_g3_045',
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        question: 'The last round says x $minus 13 = 27. What is x?',
        answerValue: 27 + 13,
        steps: [
          'Do the opposite of subtracting 13: add 13 to both sides.',
          'x = 27 + 13 = ${27 + 13}.',
          'x is ${27 + 13}.',
        ],
        hint: 'Undo the subtracting by adding.',
      ),
    ],
  ),
  // Grade 3, Data, Reading a bar graph
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.data,
    topic: 'Reading a bar graph',
    title: 'Weather Watch',
    story:
        'A class keeps a bar graph of the weather for one month. It shows 12 sunny days, 7 rainy days, and 9 cloudy days.',
    questions: [
      drill(
        id: 'scn_early_g3_046',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many sunny days does the bar graph show?',
        answerValue: 12,
        options: numOptions(12, [1, -1, 2], 'scn_early_g3_046'),
        steps: [
          'Read the value where the sunny bar ends.',
          'The sunny bar ends at 12.',
          'There were 12 sunny days.',
        ],
        hint: 'Read the end of the sunny bar.',
      ),
      drill(
        id: 'scn_early_g3_047',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many more sunny days than rainy days were there?',
        answerValue: 12 - 7,
        options: numOptions((12 - 7).toDouble(), [1, -1, 2], 'scn_early_g3_047'),
        steps: [
          'Sunny days: 12. Rainy days: 7.',
          'Take the rainy count from the sunny count: 12 $minus 7 = ${12 - 7}.',
          'There were ${12 - 7} more sunny days than rainy days.',
        ],
        hint: 'Subtract the two bar values.',
      ),
      drill(
        id: 'scn_early_g3_048',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many days are shown on the graph in all?',
        answerValue: 12 + 7 + 9,
        options: numOptions((12 + 7 + 9).toDouble(), [1, -1, 2], 'scn_early_g3_048'),
        steps: [
          'Add the bars: 12 + 7 + 9.',
          '12 + 7 = 19, and 19 + 9 = ${12 + 7 + 9}.',
          'The graph shows ${12 + 7 + 9} days in all.',
        ],
        hint: 'Add all three bars.',
      ),
      drill(
        id: 'scn_early_g3_049',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question:
            'Next month has 3 more rainy days than this month. How many rainy days is that?',
        answerValue: 7 + 3,
        options: numOptions((7 + 3).toDouble(), [1, -1, 2], 'scn_early_g3_049'),
        steps: [
          'This month had 7 rainy days.',
          'Add 3 more: 7 + 3 = ${7 + 3}.',
          'Next month has ${7 + 3} rainy days.',
        ],
        hint: 'Add 3 to the rainy bar value.',
      ),
      drill(
        id: 'scn_early_g3_050',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        question: 'How many days were not sunny?',
        answerValue: 7 + 9,
        options: numOptions((7 + 9).toDouble(), [1, -1, 2], 'scn_early_g3_050'),
        steps: [
          'The days that were not sunny are the rainy and cloudy days.',
          'Add them: 7 + 9 = ${7 + 9}.',
          '${7 + 9} days were not sunny.',
        ],
        hint: 'Add the other two bars.',
      ),
    ],
  ),
  // Grade 3, Data, Reading a pictograph
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.data,
    topic: 'Reading a pictograph',
    title: 'Seeds Planted Chart',
    story:
        'A gardening club makes a pictograph of the seeds they plant. Each seed picture stands for 5 real seeds. Tom has 4 pictures, Ana has 7 pictures, and Raj has 5 pictures.',
    questions: [
      drill(
        id: 'scn_early_g3_051',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question:
            'Each picture stands for 5 seeds. Tom has 4 pictures. How many seeds did Tom plant?',
        answerValue: 4 * 5,
        options: numOptions((4 * 5).toDouble(), [1, -1, 5], 'scn_early_g3_051'),
        steps: [
          'Use the key: each picture is 5 seeds.',
          'Count by 5s four times: 5, 10, 15, ${4 * 5}.',
          'Tom planted ${4 * 5} seeds.',
        ],
        hint: 'Use the key and count by 5s.',
      ),
      drill(
        id: 'scn_early_g3_052',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'Ana has 7 pictures. How many seeds did Ana plant?',
        answerValue: 7 * 5,
        options: numOptions((7 * 5).toDouble(), [1, -1, 5], 'scn_early_g3_052'),
        steps: [
          'Each picture stands for 5 seeds.',
          'Multiply: 7 × 5 = ${7 * 5}.',
          'Ana planted ${7 * 5} seeds.',
        ],
        hint: 'Multiply the pictures by the key value.',
      ),
      drill(
        id: 'scn_early_g3_053',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many more seeds did Ana plant than Raj?',
        answerValue: 7 * 5 - 5 * 5,
        options: numOptions((7 * 5 - 5 * 5).toDouble(), [5, -5, 2], 'scn_early_g3_053'),
        steps: [
          'Ana planted 7 × 5 = ${7 * 5} seeds. Raj planted 5 × 5 = ${5 * 5} seeds.',
          'Take the smaller from the bigger: ${7 * 5} $minus ${5 * 5} = ${7 * 5 - 5 * 5}.',
          'Ana planted ${7 * 5 - 5 * 5} more seeds than Raj.',
        ],
        hint: 'Find both totals first, then subtract.',
      ),
      drill(
        id: 'scn_early_g3_054',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'How many seeds did the three gardeners plant in all?',
        answerValue: (4 + 7 + 5) * 5,
        options: numOptions(((4 + 7 + 5) * 5).toDouble(), [5, -5, 10], 'scn_early_g3_054'),
        steps: [
          'Add the pictures: 4 + 7 + 5 = ${4 + 7 + 5}.',
          'Each picture is 5 seeds: ${4 + 7 + 5} × 5 = ${(4 + 7 + 5) * 5}.',
          'They planted ${(4 + 7 + 5) * 5} seeds in all.',
        ],
        hint: 'Add the pictures, then use the key.',
      ),
      drill(
        id: 'scn_early_g3_055',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        question: 'Raj plants 2 more pictures worth of seeds. How many seeds has Raj planted in all now?',
        answerValue: (5 + 2) * 5,
        options: numOptions(((5 + 2) * 5).toDouble(), [5, -5, 2], 'scn_early_g3_055'),
        steps: [
          'Raj now has 5 + 2 = ${5 + 2} pictures.',
          'Each picture is 5 seeds: ${5 + 2} × 5 = ${(5 + 2) * 5}.',
          'Raj has planted ${(5 + 2) * 5} seeds in all now.',
        ],
        hint: 'Add the new pictures first, then use the key.',
      ),
    ],
  ),
  // Grade 3, Data, Probability experiments
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.data,
    topic: 'Probability experiments',
    title: 'The Prize Draw Bag',
    story:
        'At the school fair, a prize bag holds coloured counters. Kids reach in without looking, and the fraction of each colour tells the chance of pulling it.',
    questions: [
      drill(
        id: 'scn_early_g3_056',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        question:
            'The bag holds 2 red counters and 4 blue counters. What is the probability of pulling a red counter?',
        answerValue: 2 / 6,
        answerText: fracStr(2, 6),
        options:
            strOptions(fracStr(2, 6), ['1/2', '1/4', '1/6'], 'scn_early_g3_056'),
        steps: [
          'Count all the counters: 2 + 4 = 6.',
          'Two of the 6 counters are red, and 2/6 simplifies to ${fracStr(2, 6)}.',
          'The probability of pulling a red counter is ${fracStr(2, 6)}.',
        ],
        hint: 'The bottom number counts all outcomes.',
      ),
      drill(
        id: 'scn_early_g3_057',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        question:
            'The bag holds 3 green counters and 3 yellow counters. What is the probability of pulling a green counter?',
        answerValue: 3 / 6,
        answerText: fracStr(3, 6),
        options:
            strOptions(fracStr(3, 6), ['1/3', '3/8', '1/6'], 'scn_early_g3_057'),
        steps: [
          'Count all the counters: 3 + 3 = 6.',
          'Three of the 6 counters are green, and 3/6 simplifies to ${fracStr(3, 6)}.',
          'The probability of pulling a green counter is ${fracStr(3, 6)}.',
        ],
        hint: 'Count the ways it can happen, then count all outcomes.',
      ),
      drill(
        id: 'scn_early_g3_058',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        question:
            'A spinner is split into 8 equal parts. Two parts are gold. What is the probability of landing on gold?',
        answerValue: 2 / 8,
        answerText: fracStr(2, 8),
        options:
            strOptions(fracStr(2, 8), ['1/2', '2/6', '1/8'], 'scn_early_g3_058'),
        steps: [
          'Count all the equal parts: 8.',
          'Two of the 8 parts are gold, and 2/8 simplifies to ${fracStr(2, 8)}.',
          'The probability of landing on gold is ${fracStr(2, 8)}.',
        ],
        hint: 'The bottom number is all the equal parts.',
      ),
      drill(
        id: 'scn_early_g3_059',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        question:
            'The bag holds 5 white counters and 1 black counter. What is the probability of pulling the black counter?',
        answerValue: 1 / 6,
        answerText: fracStr(1, 6),
        options:
            strOptions(fracStr(1, 6), ['1/5', '5/6', '1/2'], 'scn_early_g3_059'),
        steps: [
          'Count all the counters: 5 + 1 = 6.',
          'One of the 6 counters is black.',
          'The probability of pulling the black counter is ${fracStr(1, 6)}.',
        ],
        hint: 'The top number counts the black counters.',
      ),
      drill(
        id: 'scn_early_g3_060',
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        question:
            'A number cube numbered 1 to 6 is rolled. What is the probability of rolling a number greater than 4?',
        answerValue: 2 / 6,
        answerText: fracStr(2, 6),
        options:
            strOptions(fracStr(2, 6), ['1/2', '4/6', '1/6'], 'scn_early_g3_060'),
        steps: [
          'The numbers greater than 4 are 5 and 6, so there are 2 ways.',
          'There are 6 possible outcomes, and 2/6 simplifies to ${fracStr(2, 6)}.',
          'The probability of rolling a number greater than 4 is ${fracStr(2, 6)}.',
        ],
        hint: 'Count the outcomes that work, then all outcomes.',
      ),
    ],
  ),
  // Grade 3, Spatial, Area with tiles
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.spatial,
    topic: 'Area with tiles',
    title: 'Tiling the Dollhouse Floor',
    story:
        'Kate covers the floors of her dollhouse with square tiles. Counting the tiles tells her the area of each little room.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_061',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'The kitchen floor takes 4 rows of tiles with 6 tiles in each row. How many tiles cover the kitchen floor?',
        answerValue: 4 * 6,
        steps: [
          'Multiply the rows by the tiles in each row.',
          '4 × 6 = ${4 * 6}.',
          'The kitchen floor takes ${4 * 6} tiles.',
        ],
        hint: 'Rows times tiles in a row gives the total.',
      ),
      wordProblem(
        id: 'scn_early_g3_062',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'The bedroom floor takes 5 rows of tiles with 7 tiles in each row. How many tiles cover the bedroom floor?',
        answerValue: 5 * 7,
        steps: [
          'Multiply the rows by the tiles in each row.',
          '5 × 7 = ${5 * 7}.',
          'The bedroom floor takes ${5 * 7} tiles.',
        ],
        hint: 'Multiply the two side counts.',
      ),
      wordProblem(
        id: 'scn_early_g3_063',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'A square rug is covered by 6 rows of 6 tiles. How many tiles cover the rug?',
        answerValue: 6 * 6,
        steps: [
          'Multiply the rows by the tiles in each row.',
          '6 × 6 = ${6 * 6}.',
          'The rug takes ${6 * 6} tiles.',
        ],
        hint: 'Both side counts are 6.',
      ),
      wordProblem(
        id: 'scn_early_g3_064',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'The hallway takes 3 rows of tiles with 8 tiles in each row. Kate has used 14 tiles so far. How many tiles does she still need for the hallway?',
        answerValue: 3 * 8 - 14,
        steps: [
          'The hallway needs 3 × 8 = ${3 * 8} tiles in all.',
          'Take away the tiles already used: ${3 * 8} $minus 14 = ${3 * 8 - 14}.',
          'Kate still needs ${3 * 8 - 14} tiles for the hallway.',
        ],
        hint: 'Find the total first, then subtract.',
      ),
      wordProblem(
        id: 'scn_early_g3_065',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        question:
            'Two small rooms each take 4 rows of 5 tiles. How many tiles do the two rooms take in all?',
        answerValue: 2 * (4 * 5),
        steps: [
          'One room takes 4 × 5 = ${4 * 5} tiles.',
          'Two rooms take ${4 * 5} + ${4 * 5} = ${2 * (4 * 5)} tiles.',
          'The two rooms take ${2 * (4 * 5)} tiles in all.',
        ],
        hint: 'Find one room first, then double it.',
      ),
    ],
  ),
  // Grade 3, Spatial, Perimeter
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.spatial,
    topic: 'Perimeter',
    title: 'Fences and Frames',
    story:
        'Grandpa and Mia build a fence around a small garden and a frame for a photo. They measure every side to find the distance all the way around.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_066',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'The garden is a rectangle 8 metres long and 5 metres wide. What is the perimeter of the garden?',
        answerValue: 2 * (8 + 5),
        steps: [
          'Add the length and the width: 8 + 5 = ${8 + 5}.',
          'Double it, because a rectangle has two of each side: ${8 + 5} × 2 = ${2 * (8 + 5)}.',
          'The perimeter of the garden is ${2 * (8 + 5)} metres.',
        ],
        hint: 'Add all four sides.',
      ),
      wordProblem(
        id: 'scn_early_g3_067',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A photo frame is a square with sides of 6 cm. What is the perimeter of the frame?',
        answerValue: 4 * 6,
        steps: [
          'A square has 4 equal sides.',
          'Add them: 6 + 6 + 6 + 6 = ${4 * 6}.',
          'The perimeter of the frame is ${4 * 6} cm.',
        ],
        hint: 'Add the four equal sides.',
      ),
      wordProblem(
        id: 'scn_early_g3_068',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A sandbox is a rectangle 4 metres long and 3 metres wide. What is the perimeter of the sandbox?',
        answerValue: 2 * (4 + 3),
        steps: [
          'Add the length and the width: 4 + 3 = ${4 + 3}.',
          'Double it: ${4 + 3} × 2 = ${2 * (4 + 3)}.',
          'The perimeter of the sandbox is ${2 * (4 + 3)} metres.',
        ],
        hint: 'Two lengths and two widths.',
      ),
      wordProblem(
        id: 'scn_early_g3_069',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'A triangle shaped flag has sides of 5 cm, 7 cm, and 9 cm. What is the perimeter of the flag?',
        answerValue: 5 + 7 + 9,
        steps: [
          'Add all three sides.',
          '5 + 7 + 9 = ${5 + 7 + 9}.',
          'The perimeter of the flag is ${5 + 7 + 9} cm.',
        ],
        hint: 'Add every side of the triangle.',
      ),
      wordProblem(
        id: 'scn_early_g3_070',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        question:
            'Mia walks once around a garden that is 10 metres long and 6 metres wide. How many metres does she walk?',
        answerValue: 2 * (10 + 6),
        steps: [
          'Walking around the garden is its perimeter.',
          'Add the length and width, then double: (10 + 6) × 2 = ${2 * (10 + 6)}.',
          'Mia walks ${2 * (10 + 6)} metres.',
        ],
        hint: 'Find the perimeter of the rectangle.',
      ),
    ],
  ),
  // Grade 3, Spatial, Mass in grams and kilograms
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.spatial,
    topic: 'Mass in grams and kilograms',
    title: 'Weighing the Harvest',
    story:
        'At the farmers market stall run by her aunt, Lily weighs bags of apples and potatoes on a big scale that shows grams and kilograms.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_071',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'A bag of potatoes has a mass of 2 kilograms. How many grams is that?',
        answerValue: 2 * 1000,
        steps: [
          'One kilogram is 1000 grams.',
          'Multiply: 2 × 1000 = ${2 * 1000}.',
          'The bag has a mass of ${2 * 1000} grams.',
        ],
        hint: 'Each kilogram is 1000 grams.',
      ),
      wordProblem(
        id: 'scn_early_g3_072',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'One bag of apples weighs 450 grams and another weighs 350 grams. What is their mass in all?',
        answerValue: 450 + 350,
        steps: [
          'Add the two masses.',
          '450 + 350 = ${450 + 350}.',
          'Their mass in all is ${450 + 350} grams.',
        ],
        hint: 'Add the grams together.',
      ),
      wordProblem(
        id: 'scn_early_g3_073',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'A pumpkin has a mass of 1 kilogram. A squash has a mass of 800 grams. How many grams heavier is the pumpkin?',
        answerValue: 1000 - 800,
        steps: [
          'Change the pumpkin mass to grams: 1 kilogram is 1000 grams.',
          'Take the squash mass away: 1000 $minus 800 = ${1000 - 800}.',
          'The pumpkin is ${1000 - 800} grams heavier.',
        ],
        hint: 'Change kilograms to grams first.',
      ),
      wordProblem(
        id: 'scn_early_g3_074',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'A sack of flour has a mass of 3 kilograms. How many grams is that?',
        answerValue: 3 * 1000,
        steps: [
          'One kilogram is 1000 grams.',
          'Multiply: 3 × 1000 = ${3 * 1000}.',
          'The sack has a mass of ${3 * 1000} grams.',
        ],
        hint: 'Multiply the kilograms by 1000.',
      ),
      wordProblem(
        id: 'scn_early_g3_075',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        question:
            'Lily loads a 2 kilogram bag and a 1 kilogram bag onto the scale. What is the total mass in grams?',
        answerValue: (2 + 1) * 1000,
        steps: [
          'Add the kilograms: 2 + 1 = ${2 + 1} kilograms.',
          'Change to grams: ${2 + 1} × 1000 = ${(2 + 1) * 1000}.',
          'The total mass is ${(2 + 1) * 1000} grams.',
        ],
        hint: 'Add first, then change to grams.',
      ),
    ],
  ),
  // Grade 3, Spatial, Capacity in litres and millilitres
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.spatial,
    topic: 'Capacity in litres and millilitres',
    title: 'Water for the Garden',
    story:
        'On a hot day, Ben fills jugs and bottles with water for the garden and the family picnic. He measures in litres and millilitres.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_076',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'A watering can holds 2 litres of water. How many millilitres is that?',
        answerValue: 2 * 1000,
        steps: [
          'One litre is 1000 millilitres.',
          'Multiply: 2 × 1000 = ${2 * 1000}.',
          'The can holds ${2 * 1000} millilitres.',
        ],
        hint: 'Each litre is 1000 millilitres.',
      ),
      wordProblem(
        id: 'scn_early_g3_077',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'Ben pours 1 litre of water and then 500 millilitres more into a bucket. How many millilitres of water are in the bucket?',
        answerValue: 1000 + 500,
        steps: [
          'Change the litre to millilitres: 1 litre is 1000 millilitres.',
          'Add: 1000 + 500 = ${1000 + 500}.',
          'The bucket holds ${1000 + 500} millilitres.',
        ],
        hint: 'Change the litre first, then add.',
      ),
      wordProblem(
        id: 'scn_early_g3_078',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'A big jug holds 3 litres of lemonade. How many millilitres of lemonade is that?',
        answerValue: 3 * 1000,
        steps: [
          'One litre is 1000 millilitres.',
          'Multiply: 3 × 1000 = ${3 * 1000}.',
          'The jug holds ${3 * 1000} millilitres of lemonade.',
        ],
        hint: 'Multiply the litres by 1000.',
      ),
      wordProblem(
        id: 'scn_early_g3_079',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'A tank holds 2000 millilitres of water. Ben uses 750 millilitres on the flowers. How many millilitres are left?',
        answerValue: 2000 - 750,
        steps: [
          'Take the water used away from the water in the tank.',
          '2000 $minus 750 = ${2000 - 750}.',
          'There are ${2000 - 750} millilitres left.',
        ],
        hint: 'Subtract the millilitres used.',
      ),
      wordProblem(
        id: 'scn_early_g3_080',
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        question:
            'Four bottles each hold 250 millilitres of juice. How many millilitres of juice are there in all?',
        answerValue: 4 * 250,
        steps: [
          'Multiply the bottles by the amount in each one.',
          '4 × 250 = ${4 * 250}.',
          'There are ${4 * 250} millilitres of juice in all.',
        ],
        hint: 'Four groups of 250.',
      ),
    ],
  ),
  // Grade 3, Financial, Adding money
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.financial,
    topic: 'Adding money',
    title: 'The School Book Fair',
    story:
        'At the school book fair, Aisha picks out books with price tags in dollars and cents. She adds the prices in cents to check her total before she pays.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_081',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'Aisha picks a book for \$1.25 and a bookmark for \$0.75. How much does she pay in all?',
        answerValue: 125 + 75,
        answerText: '\$2.00',
        steps: [
          'Work in cents: \$1.25 is 125 cents and \$0.75 is 75 cents.',
          'Add: 125 + 75 = ${125 + 75} cents.',
          'Aisha pays \$2.00 in all.',
        ],
        hint: 'Add the prices in cents first.',
      ),
      wordProblem(
        id: 'scn_early_g3_082',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'A novel costs \$2.50 and a poster costs \$1.35. How much do they cost together?',
        answerValue: 250 + 135,
        answerText: '\$3.85',
        steps: [
          'Work in cents: \$2.50 is 250 cents and \$1.35 is 135 cents.',
          'Add: 250 + 135 = ${250 + 135} cents.',
          'Together they cost \$3.85.',
        ],
        hint: 'Change each price to cents, then add.',
      ),
      wordProblem(
        id: 'scn_early_g3_083',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'A pencil costs \$0.65 and an eraser costs \$0.45. How much do they cost together?',
        answerValue: 65 + 45,
        answerText: '\$1.10',
        steps: [
          'Work in cents: 65 cents and 45 cents.',
          'Add: 65 + 45 = ${65 + 45} cents.',
          'Together they cost \$1.10.',
        ],
        hint: 'Add the cents, then write dollars and cents.',
      ),
      wordProblem(
        id: 'scn_early_g3_084',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'Aisha buys a game for \$3.20 and a card pack for \$2.55. How much does she pay in all?',
        answerValue: 320 + 255,
        answerText: '\$5.75',
        steps: [
          'Work in cents: \$3.20 is 320 cents and \$2.55 is 255 cents.',
          'Add: 320 + 255 = ${320 + 255} cents.',
          'Aisha pays \$5.75 in all.',
        ],
        hint: 'Add the prices in cents first.',
      ),
      wordProblem(
        id: 'scn_early_g3_085',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        question:
            'A sticker book costs \$1.99 and a pen costs \$1.01. How much do they cost together?',
        answerValue: 199 + 101,
        answerText: '\$3.00',
        steps: [
          'Work in cents: \$1.99 is 199 cents and \$1.01 is 101 cents.',
          'Add: 199 + 101 = ${199 + 101} cents.',
          'Together they cost \$3.00.',
        ],
        hint: 'Change each price to cents, then add.',
      ),
    ],
  ),
  // Grade 3, Financial, Budgets
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.financial,
    topic: 'Budgets',
    title: 'Saving for a Skipping Rope',
    story:
        'Mia gets a small allowance and plans how to use it. She makes a simple budget so she can buy treats now and still save for a new skipping rope.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_086',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'Mia has \$20. She spends \$13 on a book. How much money does she have left?',
        answerValue: 20 - 13,
        answerText: '\$7',
        steps: [
          'Take what she spends away from what she has.',
          '\$20 $minus \$13 = \$${20 - 13}.',
          'Mia has \$7 left.',
        ],
        hint: 'Subtract the spending from the money she has.',
      ),
      wordProblem(
        id: 'scn_early_g3_087',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'Mia saves \$4 every week. How much will she save in 5 weeks?',
        answerValue: 4 * 5,
        answerText: '\$20',
        steps: [
          'Multiply the weekly saving by the number of weeks.',
          '\$4 × 5 = \$${4 * 5}.',
          'Mia will save \$20 in 5 weeks.',
        ],
        hint: 'The same saving repeats each week.',
      ),
      wordProblem(
        id: 'scn_early_g3_088',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'Mia has \$20. She spends \$6 on snacks and \$5 on a card. How much money does she have left?',
        answerValue: 20 - (6 + 5),
        answerText: '\$9',
        steps: [
          'Add the spending: \$6 + \$5 = \$${6 + 5}.',
          'Take it away from what she has: \$20 $minus \$${6 + 5} = \$${20 - (6 + 5)}.',
          'Mia has \$9 left.',
        ],
        hint: 'Add up the spending first.',
      ),
      wordProblem(
        id: 'scn_early_g3_089',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'The skipping rope costs \$30. Mia has saved \$18 so far. How much more money does she need?',
        answerValue: 30 - 18,
        answerText: '\$12',
        steps: [
          'Take what she has saved away from the cost.',
          '\$30 $minus \$18 = \$${30 - 18}.',
          'Mia needs \$12 more.',
        ],
        hint: 'Subtract the saved amount from the goal.',
      ),
      wordProblem(
        id: 'scn_early_g3_090',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        question:
            'Mia has \$10. She buys 3 juice boxes that cost \$2 each. How much money does she have left?',
        answerValue: 10 - 3 * 2,
        answerText: '\$4',
        steps: [
          'The juice boxes cost 3 × \$2 = \$${3 * 2}.',
          'Take that away from what she has: \$10 $minus \$${3 * 2} = \$${10 - 3 * 2}.',
          'Mia has \$4 left.',
        ],
        hint: 'Work out the total cost first.',
      ),
    ],
  ),
  // Grade 3, Financial, Making change
  ScenarioSet(
    grade: GradeLevel.three,
    strand: Strand.financial,
    topic: 'Making change',
    title: 'At the Market Stall',
    story:
        'Omar buys fruit at a market stall with his dad. He pays with bills that are bigger than the cost, and the seller gives him change each time.',
    questions: [
      wordProblem(
        id: 'scn_early_g3_091',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A basket of peaches costs \$3.75. Omar pays with a \$5 bill. How much change does he get?',
        answerValue: 500 - 375,
        answerText: '\$1.25',
        steps: [
          'Work in cents: \$5 is 500 cents and the cost is 375 cents.',
          'Take the cost away: 500 $minus 375 = ${500 - 375} cents.',
          'Omar gets \$1.25 change.',
        ],
        hint: 'Take the cost away from the amount paid, in cents.',
      ),
      wordProblem(
        id: 'scn_early_g3_092',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A bag of apples costs \$6.40. Omar pays with a \$10 bill. How much change does he get?',
        answerValue: 1000 - 640,
        answerText: '\$3.60',
        steps: [
          'Work in cents: \$10 is 1000 cents and the cost is 640 cents.',
          'Take the cost away: 1000 $minus 640 = ${1000 - 640} cents.',
          'Omar gets \$3.60 change.',
        ],
        hint: 'Work in cents.',
      ),
      wordProblem(
        id: 'scn_early_g3_093',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A bunch of bananas costs \$1.35. Omar pays with a \$2 coin. How much change does he get?',
        answerValue: 200 - 135,
        answerText: '\$0.65',
        steps: [
          'Work in cents: \$2 is 200 cents and the cost is 135 cents.',
          'Take the cost away: 200 $minus 135 = ${200 - 135} cents.',
          'Omar gets \$0.65 change.',
        ],
        hint: 'Take the cost away from 200 cents.',
      ),
      wordProblem(
        id: 'scn_early_g3_094',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A melon costs \$4.28. Omar pays with a \$5 bill. How much change does he get?',
        answerValue: 500 - 428,
        answerText: '\$0.72',
        steps: [
          'Work in cents: \$5 is 500 cents and the cost is 428 cents.',
          'Take the cost away: 500 $minus 428 = ${500 - 428} cents.',
          'Omar gets \$0.72 change.',
        ],
        hint: 'Work in cents.',
      ),
      wordProblem(
        id: 'scn_early_g3_095',
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        question:
            'A crate of berries costs \$13.50. Omar pays with a \$20 bill. How much change does he get?',
        answerValue: 2000 - 1350,
        answerText: '\$6.50',
        steps: [
          'Work in cents: \$20 is 2000 cents and the cost is 1350 cents.',
          'Take the cost away: 2000 $minus 1350 = ${2000 - 1350} cents.',
          'Omar gets \$6.50 change.',
        ],
        hint: 'Take the cost away from the amount paid, in cents.',
      ),
    ],
  ),
];
