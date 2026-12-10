// Lessons for Grade 2 topics. Short, plain words with a low
// reading load. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade2Lessons => [
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Place value to 200',
        explanation:
            'Each digit in a number has a place. In 132, the 1 means 1 hundred, the 3 means 3 tens, and the 2 means 2 ones. Reading the places helps you say, build, and compare numbers up to 200. For example, 157 is 1 hundred, 5 tens, and 7 ones, so it is 100 + 50 + 7. Watch out: the place of a digit matters, so the 5 in 157 is worth 50, not just 5. Building the number with blocks can help you see each part.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Adding within 100',
        explanation:
            'To add two digit numbers, split the second number into tens and ones. Add the tens first, then add the ones. For 46 plus 37, add 30 to get 76, then add 7 to get 83. Check your work by adding in the other order: 37 + 46 also makes 83. For example, 25 + 18: add 10 to get 35, then add 8 to get 43. Watch out: add all the tens and all the ones of the second number, not just some of them.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Subtracting within 100',
        explanation:
            'To subtract two digit numbers, split the number you take away into tens and ones. Take away the tens first, then take away the ones. For 72 take away 35, first take away 30 to get 42, then take away 5 to get 37. Check by adding back: 37 + 35 = 72, so the answer fits. For example, 54 take away 26: take away 20 to get 34, then take away 6 to get 28. Watch out: split the whole number you take away, so no part of it gets left behind.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Skip counting',
        explanation:
            'Skip counting jumps by the same amount each time. You can count by 3s, 4s, 5s, 10s, or even 25s. Skip counting helps you count groups quickly and gets you ready for multiplication. For example, counting by 5s from 0 goes 5, 10, 15, 20, 25, 30. Counting by 25s goes 25, 50, 75, 100. Watch out: say each landing number out loud as you jump, so you can hear it at once if one jump is the wrong size.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Equal groups',
        explanation:
            'Equal groups have the same number in each group. Four groups of 5 can be counted by adding 5 plus 5 plus 5 plus 5, which makes 20. Adding equal groups again and again is the start of multiplication. For example, 3 groups of 6 make 6 + 6 + 6 = 18. Draw each group as dots inside a circle before you count. Drawing helps you check that every group really does hold the same number of things, which is what makes the groups equal groups.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        explanation:
            'A fraction tells how many equal parts of a whole you have. The bottom number counts all the equal parts. The top number counts the parts you take. One half is 1 of 2 equal parts, and one quarter is 1 of 4 equal parts. For example, cut a sandwich into 4 equal parts and take 3 parts. You have three quarters of the sandwich, written with 3 on top and 4 on the bottom. Watch out: the parts must be equal, or the fraction does not describe the whole fairly at all.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.number,
        topic: 'Comparing numbers',
        explanation:
            'To compare numbers, look at the biggest place first. The number with more hundreds is bigger. If the hundreds match, compare the tens, and if the tens match, compare the ones. For example, compare 148 and 142. The hundreds match and the tens match, so look at the ones: 8 is bigger than 2, so 148 is the bigger number. Watch out: do not start by looking at the ones place, because the biggest place always decides first.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        explanation:
            'A growing pattern changes by the same amount each time. In 5, 9, 13, 17, each number grows by 4. Find the growth amount, then add it to the last number to find what comes next. So the next number after 17 is 17 + 4 = 21. For example, in 2, 6, 10, 14, each number grows by 4 too, so the next number is 18. Watch out: check the jump between every pair of numbers before you trust the rule for the pattern.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Missing numbers',
        explanation:
            'A missing number is a part of a number sentence you have to find. If a part is missing, subtract the known part from the whole. If the starting number is missing in a subtraction, add the two numbers you know. For example, if a missing number plus 6 equals 14, take 6 away from 14 to get 8, so the missing number is 8. Check by putting 8 back in: 8 + 6 = 14. Always check your answer this way before you move on to the next question.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.algebra,
        topic: 'Coding sequences',
        explanation:
            'A code is a list of steps that happen in order, like step, turn, step, turn. Codes often have a pattern. Find the pattern in the steps and you can tell what the next step will be. For example, in step, step, turn, step, step, turn, the part step, step, turn repeats, so the next steps are step, step, turn again. Watch out: the order of the steps matters, so read the code slowly from the very start and follow it in order.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        explanation:
            'A bar graph uses bars to show amounts. The longer the bar, the bigger the amount. Read the number at the end of each bar, then you can add amounts or find how much bigger one bar is than another. For example, if a bar ends at 8 and another bar ends at 5, the first amount is bigger by 8 take away 5, which is 3. Watch out: read the number where the top of the bar ends, not where the bar begins at the bottom of the graph.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        explanation:
            'A pictograph uses pictures to show amounts, and a key tells what each picture stands for. Count the pictures and use the key to find each amount, then add or compare the amounts. For example, if each picture stands for 2 books and a row has 4 pictures, that row means 4 × 2 = 8 books. Watch out: always read the key first, because one picture might stand for many things, not just one thing as in grade 1 graphs.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.data,
        topic: 'Probability language',
        explanation:
            'Probability words tell how likely something is. Certain means it must happen, and impossible means it cannot happen. Likely means it happens most of the time, and unlikely means it does not happen often. For example, the sun rising tomorrow is certain, and snow falling inside a closed room is impossible. Picking a red card from a bag full of only red cards is certain too. Think about how often something can happen before you choose the right probability word.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Measuring in centimetres',
        explanation:
            'Centimetres are small units for measuring length, written as cm. Line the start of the object up with the 0 on a ruler and read the number at the other end. To find how much longer one object is, subtract the two lengths. For example, a book that starts at 0 and ends at the 21 mark is 21 cm long. Watch out: line the start of the object up with 0, not with the end of the ruler, or your number will be too big and the measurement will be wrong.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Centimetres and metres',
        explanation:
            'Metres are big units for measuring length. One metre is the same as 100 centimetres. To change metres into centimetres, multiply by 100. To change centimetres into metres, count the groups of 100. For example, 300 centimetres is 3 metres, because 300 holds three groups of 100. A long hallway might be 12 metres, while a pencil is better measured in centimetres. Pick the unit that gives a friendlier number and is easier to picture in your mind.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.spatial,
        topic: 'Telling time',
        explanation:
            'When the long hand points to 6, half an hour has passed since the hour started. If the short hand is halfway between 3 and 4, the time is half past 3. Half past means 30 minutes after the hour. For example, when the long hand points to 6 and the short hand is halfway between 8 and 9, the time is half past 8. First find the hour the short hand has just passed, then add the half hour to say the time in full words.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Adding money in cents',
        explanation:
            'To add money, first say the value of each coin in cents. A quarter is 25 cents, a dime is 10 cents, and a nickel is 5 cents. Then add the values one at a time to find the total in cents. For example, a quarter, a dime, and a nickel make 25 + 10 + 5 = 40 cents. Start with the quarter and count on: 25, then 35, then 40. Adding the same coins in a new order should give the same total, which is a good check.',
      ),
      const Lesson(
        grade: GradeLevel.two,
        strand: Strand.financial,
        topic: 'Change from a dollar',
        explanation:
            'Change is the money you get back when you pay more than the cost. One dollar is 100 cents. To find the change, take the cost in cents away from 100. For example, if a sticker costs 72 cents, the change from a dollar is 100 take away 72, which is 28 cents. Check by adding: 72 + 28 = 100. Watch out: one dollar is 100 cents, not 10 cents, so always take the cost away from 100.',
      ),
    ];
