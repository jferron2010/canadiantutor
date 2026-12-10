// Lessons for Grade 3 topics. Plain explanations in words a
// grade 3 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade3Lessons => [
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        explanation:
            'In a number like 638, the 6 means 6 hundreds, the 3 means 3 tens, and the 8 means 8 ones. Each place is worth ten times the place to its right. Reading the places helps you build and compare numbers up to 1000. For example, 274 is 2 hundreds, 7 tens, and 4 ones, or 200 + 70 + 4. To compare 274 and 247, the hundreds match, then 7 tens beat 4 tens, so 274 is bigger. Watch out: read the places from the left, starting with the hundreds place.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        explanation:
            'To add big numbers, split the second number into its parts: hundreds, tens, and ones. Add one part at a time to the first number. For 456 plus 278, add 200 to get 656, then 70 to get 726, then 8 to get 734. Check the answer by taking away: 734 take away 278 gives back 456. For example, 324 + 215: add 200 to get 524, then 10 to get 534, then 5 to get 539. Keep each part in order and say each new total out loud as you go.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        explanation:
            'To subtract big numbers, split the number you take away into its parts: hundreds, tens, and ones. Take away one part at a time. For 825 take away 367, first take away 300, then 60, then 7. Following those steps gives 525, then 465, then 458, so 825 take away 367 equals 458. Check by adding: 458 + 367 = 825. Watch out: take away every part of the second number, the hundreds, the tens, and the ones, not just the hundreds part.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        explanation:
            'Multiplication means equal groups. Six times 4 means 6 groups of 4. You can count by the second number, use a fact you know, or split one number into parts and multiply each part. For example, 6 × 4: count by 4s six times: 4, 8, 12, 16, 20, 24, so the answer is 24. Another example is 3 × 7 = 21, because three groups of 7 make 21 in all. Drawing the groups as rows of dots can help you check.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        explanation:
            'Division undoes multiplication. To solve 24 divided by 4, ask what number times 4 equals 24. The matching multiplication fact gives the answer, so 24 divided by 4 is 6. For example, 35 ÷ 5: ask what number times 5 equals 35. Since 7 × 5 = 35, the answer is 7. Watch out: division shares things into equal groups, so every group must end up with the same amount, with nothing extra given to one group.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        explanation:
            'A fraction of a set compares part of the set with the whole set. If 3 of 12 marbles are red, the fraction that are red is 3/12, which simplifies to 1/4. The bottom number is the whole set and the top number is the part you are describing. For example, if 2 of 8 crayons are blue, the fraction that are blue is 2/8, which simplifies to 1/4. First count the whole set, then count the part you are describing, then write the part over the whole set in that order every single time.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        explanation:
            'A fraction of a whole counts equal parts. The bottom number tells how many equal parts the whole is cut into, including halves, thirds, quarters, and eighths. The top number tells how many of those parts you take. For example, a pizza cut into 8 equal slices with 3 slices taken is three eighths of the pizza, written as 3/8. Watch out: all the parts must be equal in size, or the fraction does not describe the whole fairly, no matter how carefully you count them.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        explanation:
            'A number pattern follows a rule. Each number might grow by the same amount, shrink by the same amount, or be multiplied by the same number. Find the rule by comparing two numbers that sit side by side, then use the rule to find the next number. For example, in 4, 7, 10, 13, each number grows by 3, so the next number is 13 + 3 = 16. In 20, 15, 10, each number shrinks by 5, so the next number is 5. Check the rule on every step, not just on the first two numbers.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        explanation:
            'An equation says two sides are equal, and x stands for a missing number. To find x, do the opposite operation to both sides. If x plus 7 equals 15, subtract 7 from both sides to get x equals 8. Check by putting 8 back in: 8 + 7 = 15, so both sides match. For example, if x take away 4 equals 9, add 4 to both sides to get x equals 13, and 13 take away 4 is 9, so that answer checks out as well.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        explanation:
            'A bar graph uses bars and a scale to show amounts. Read the value where each bar ends. Then you can compare values, add two values together, or add all the values for a total. For example, if one bar shows 12 and another shows 7, together they make 12 + 7 = 19, and the first bar is bigger by 5. Watch out: check the scale first, because the bars might count by 2s, 5s, or even 10s instead of by 1s.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        explanation:
            'A pictograph uses pictures to show amounts, and the key tells what each picture stands for. Count the pictures for each row and use the key to find the real amount before you add or compare. For example, if each picture stands for 5 votes and a row has 3 pictures, that row means 3 × 5 = 15 votes. Watch out: a half picture means half of the key value, so with a key of 10, a half picture stands for 5 votes.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        explanation:
            'Probability tells how likely an outcome is, written as a fraction. The top number counts the ways the outcome can happen, and the bottom number counts all the possible outcomes. Picking a red marble from a bag of 2 red and 4 blue marbles has probability 2/6, which is 1/3. For example, rolling a 3 on a normal die has probability 1/6, because only one face shows 3 out of 6 faces in all. An outcome that cannot happen has probability 0, and an outcome that must happen has probability 1, the two ends of the scale.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        explanation:
            'Area is the space a flat shape covers. If you cover a rectangle with square tiles, count the tiles. A quick way is to multiply the number of rows by the number of tiles in each row. For example, a rectangle with 4 rows of 5 tiles has 4 × 5 = 20 tiles, so its area is 20 square units. Watch out: cover the whole shape with no gaps between the tiles and no tiles piled on top of each other, or the count will lie.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        explanation:
            'Perimeter is the distance around a shape. Add the lengths of all the sides. A rectangle has two lengths and two widths, so add the length and the width twice each. For example, a rectangle with length 6 cm and width 4 cm has perimeter 6 + 4 + 6 + 4 = 20 cm. Watch out: add every side, all the way around the shape. Leaving out one side is the most common perimeter mistake, so count the sides as you add.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        explanation:
            'Mass tells how heavy something is. Grams are small units and kilograms are big units. One kilogram is 1000 grams, so multiply by 1000 to change kilograms into grams. For example, 3 kilograms is 3 × 1000 = 3000 grams. A bag of apples might have a mass of 2 kilograms, while a single grape is better measured in grams. Pick the unit that fits the size of the object, so your number stays friendly and sensible.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        explanation:
            'Capacity tells how much a container can hold. Litres are big units and millilitres are small units. One litre is 1000 millilitres, so multiply by 1000 to change litres into millilitres. For example, 2 litres is 2 × 1000 = 2000 millilitres. A juice box holds about 200 millilitres, while a big jug holds litres. Watch out: a tall thin container can hold less than a short wide one, so measure instead of guessing from the look of it.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        explanation:
            'Prices in dollars and cents can be added in cents first. A price of \$1.25 is 125 cents. Add the cents, then write the total back in dollars and cents, like 200 cents written as \$2.00. For example, \$1.25 plus \$0.75 is 125 + 75 = 200 cents, written as \$2.00. Another example: \$2.50 plus \$1.25 is 375 cents, or \$3.75. Watch out: line up dollars with dollars and cents with cents when you add, so the places stay in order.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        explanation:
            'A budget is a plan for money. Add up what you spend, then take it away from what you have to see what is left. Saving the same amount each week adds up too: multiply the weekly amount by the number of weeks. For example, if you have \$20 and spend \$12 on a book and \$5 on a snack, you spent \$17 and have \$3 left. Saving \$4 each week for 5 weeks gives 4 × 5 = 20 dollars saved in all, which shows how steady saving grows over time.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        explanation:
            'Change is the money you get back when you pay more than the cost. Work in cents: take the cost away from the amount you paid. Then write the answer in dollars and cents. For example, an item costs \$3.40 and you pay with \$5.00. Work in cents: 500 take away 340 equals 160 cents, so the change is \$1.60. Check by adding: \$3.40 plus \$1.60 equals \$5.00, so the change is right and nothing is missing.',
      ),
    ];
