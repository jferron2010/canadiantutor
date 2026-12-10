// Lessons for Grade 1 topics. Short, plain words with a low
// reading load for new readers. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade1Lessons => [
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting to 50',
        explanation:
            'Counting means saying the numbers in order: 1, 2, 3, and so on up to 50. The number that comes after a number is always 1 more. Touch or point to each thing as you count it so you do not miss any. For example, to count 23 buttons, touch each one and say 1, 2, 3, and keep going until you say 23. The last number you say tells how many buttons there are. Watch out: saying a number without touching a button can make your count wrong.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Counting backwards',
        explanation:
            'Counting backwards means saying the numbers in reverse order, like 10, 9, 8. The number that comes before a number is always 1 less. Counting backwards helps you take numbers away. For example, start at 12 and count back: 11, 10, 9, 8, so after four steps back you land on 8. You can also use your fingers or a number line to help you keep track as you go step by step.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Skip counting',
        explanation:
            'Skip counting means counting by jumping the same amount each time. You can count by 2s, by 5s, or by 10s. Skip counting is faster than counting by 1s, and it helps you count groups of things. For example, counting by 5s goes 5, 10, 15, 20, 25. Five jumps of 5 land on 25, so five groups of five things make 25 things in all. Watch out: every jump must be the same size, or the count will go wrong.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Adding within 20',
        explanation:
            'Adding means putting two groups together to make one bigger group. Start at the bigger number and count on. If you have 8 and add 3, say 8, then count 9, 10, 11. The answer is 11. For example, 7 + 5: count on from 7: 8, 9, 10, 11, 12, so 7 + 5 = 12. Watch out: start counting on from the bigger number, not from 1, so you do not lose your place or count the starting number twice.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Subtracting within 20',
        explanation:
            'Subtracting means taking some away. Start at the first number and count back. If you have 9 and take away 4, count back 8, 7, 6, 5. The answer is 5. For example, 14 take away 6: count back 13, 12, 11, 10, 9, 8, so the answer is 8. You can check by adding: 8 + 6 = 14, so your taking away was right. Adding back is a strong way to check any subtraction.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Composing numbers',
        explanation:
            'Every number is made of parts. The number 10 can be made from 6 and 4, or from 7 and 3. If you know the whole number and one part, you can find the other part by taking the known part away. For example, if the whole is 13 and one part is 9, then 13 take away 9 leaves 4, so the other part is 4. Watch out: the two parts must add back up to the whole number, so check by adding the parts together at the end.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.number,
        topic: 'Equal sharing',
        explanation:
            'Sharing equally means every person gets the same amount. Give 1 to each person, then 1 more to each person, again and again, until nothing is left. Count how many each person has at the end. For example, share 12 grapes among 3 children. Give one to each child again and again. Each child ends with 4 grapes, because 4 + 4 + 4 = 12. Watch out: stop at the end and check that every share has exactly the same count.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Repeating patterns',
        explanation:
            'A repeating pattern has a part that happens again and again in the same order. In red, blue, red, blue, the part that repeats is red, blue. Find the repeating part and you can tell what comes next. For example, in circle, square, circle, square, circle, the next shape is square. Say the core out loud a few times before you answer. Hearing the core helps your eyes spot what comes next, even in a long pattern with many repeats in a row.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.algebra,
        topic: 'Number patterns',
        explanation:
            'In a number pattern, each number changes in the same way. The numbers might go up by 2 each time, or go down by 5 each time. Find the change, then use it to get the next number. For example, in 3, 5, 7, 9, each number grows by 2, so the next number is 9 + 2 = 11. Watch out: check the change between two different pairs, not just the first pair, before you decide on the rule for the whole pattern.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Sorting and counting',
        explanation:
            'Sorting means putting things into groups that are alike, like all the red things together. After sorting, count each group. The group with the biggest count has the most things. For example, you might sort buttons into 6 red buttons and 4 blue buttons. Since 6 is bigger than 4, there are more red buttons. Watch out: every button must go into exactly one group, with none left sitting outside the groups at the end.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        explanation:
            'A pictograph uses pictures to show numbers. Each picture stands for a set amount, often 1 thing. Count the pictures in each row to find how many things each person or group has. For example, if one row shows 5 apple pictures and each picture stands for 1 apple, that row means 5 apples. Another row with 3 pictures means 3 apples. The row with more pictures shows the bigger amount, and adding the rows gives the total.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.data,
        topic: 'Reading a tally chart',
        explanation:
            'A tally chart records counts with small marks. Each mark stands for 1 thing counted. Count the marks beside each name to find its number, then you can add or compare the numbers. For example, a row with 7 marks means that name was counted 7 times. A row with 4 marks means 4 times. Compare the counts to tell which name was counted most often, and add the rows to find how many things were counted in the whole chart.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 2D shapes',
        explanation:
            'Flat shapes are called 2D shapes. A triangle has 3 sides, a square has 4 equal sides, and a circle is round with no corners. Counting the sides and corners helps you name a shape. For example, count the sides on a shape in front of you. If it has 3 straight sides and 3 corners, it is a triangle. Watch out: a shape keeps its name even when it is turned around, flipped over, or made bigger or smaller than before.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Naming 3D shapes',
        explanation:
            'Solid shapes are called 3D shapes. A cube is like a block, a sphere is like a ball, a cone has a point, and a cylinder is like a can. Look at the faces and think about whether the solid can roll, slide, or stack. For example, a can of soup is a cylinder because it has two round flat ends and can roll on its side. A ball is a sphere because it is round all over. Think about a real object you know to help you choose the right name.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Counting sides',
        explanation:
            'A side is one straight edge of a flat shape. Trace around the shape with your finger and count each straight edge you pass. Round shapes like circles and ovals have no straight sides. For example, a square has one top side, one bottom side, and one side on each end, so it has 4 sides in all. A triangle has 3 sides. Watch out: put a small mark on each side you count so you never count the same side twice.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Comparing lengths',
        explanation:
            'Length tells how long something is. We can measure length in centimetres, written as cm. The object with the bigger number of centimetres is the longer one. For example, a pencil that measures 14 cm is longer than a crayon that measures 9 cm, because 14 is bigger than 9. Line up one end of each object at the same starting point before you measure, or the comparison will not be a fair one.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.spatial,
        topic: 'Time to the hour',
        explanation:
            'A clock has a short hand and a long hand. When the long hand points to 12, a new hour is starting. The short hand points to the hour, so if it points to 3, the time is 3 o\'clock. For example, if the long hand points to 12 and the short hand points to 5, the time is 5 o\'clock. First look at the long hand to check that a new hour is starting, then find the hour with the short hand. That order works every time.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Coin values',
        explanation:
            'Each Canadian coin is worth a set number of cents. A nickel is worth 5 cents, a dime is worth 10 cents, and a quarter is worth 25 cents. A loonie is worth 100 cents and a toonie is worth 200 cents. For example, two nickels are worth 5 + 5 = 10 cents, the same as one dime. Three dimes are worth 30 cents. Watch out: a coin can look big and still be worth less than a smaller coin, so always think of the value, not the size.',
      ),
      const Lesson(
        grade: GradeLevel.one,
        strand: Strand.financial,
        topic: 'Adding coins',
        explanation:
            'To find how much money coins make together, first say the value of each coin in cents. Then add the values. A dime and a nickel make 10 plus 5, which is 15 cents. For example, a quarter and a dime make 25 + 10 = 35 cents. Start with the biggest coin and count on from its value: start at 25 and add 10 to land on 35. Sorting the coins by value first makes the adding much easier to follow.',
      ),
    ];
