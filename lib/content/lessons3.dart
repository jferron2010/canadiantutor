// Lessons for Grade 3 topics. Plain explanations in words a
// grade 3 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade3Lessons => [
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Place value to 1000',
        explanation:
            'In a number like 638, the 6 means 6 hundreds, the 3 means 3 tens, and the 8 means 8 ones. Each place is worth ten times the place to its right. Reading the places helps you build and compare numbers up to 1000.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Adding within 1000',
        explanation:
            'To add big numbers, split the second number into its parts: hundreds, tens, and ones. Add one part at a time to the first number. For 456 plus 278, add 200 to get 656, then 70 to get 726, then 8 to get 734.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Subtracting within 1000',
        explanation:
            'To subtract big numbers, split the number you take away into its parts: hundreds, tens, and ones. Take away one part at a time. For 825 take away 367, first take away 300, then 60, then 7.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Multiplication to 7 by 7',
        explanation:
            'Multiplication means equal groups. Six times 4 means 6 groups of 4. You can count by the second number, use a fact you know, or split one number into parts and multiply each part.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Division facts',
        explanation:
            'Division undoes multiplication. To solve 24 divided by 4, ask what number times 4 equals 24. The matching multiplication fact gives the answer, so 24 divided by 4 is 6.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a set',
        explanation:
            'A fraction of a set compares part of the set with the whole set. If 3 of 12 marbles are red, the fraction that are red is 3/12, which simplifies to 1/4. The bottom number is the whole set and the top number is the part you are describing.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.number,
        topic: 'Fractions of a whole',
        explanation:
            'A fraction of a whole counts equal parts. The bottom number tells how many equal parts the whole is cut into, including halves, thirds, quarters, and eighths. The top number tells how many of those parts you take.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Number patterns',
        explanation:
            'A number pattern follows a rule. Each number might grow by the same amount, shrink by the same amount, or be multiplied by the same number. Find the rule by comparing two numbers that sit side by side, then use the rule to find the next number.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.algebra,
        topic: 'Simple equations',
        explanation:
            'An equation says two sides are equal, and x stands for a missing number. To find x, do the opposite operation to both sides. If x plus 7 equals 15, subtract 7 from both sides to get x equals 8.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        explanation:
            'A bar graph uses bars and a scale to show amounts. Read the value where each bar ends. Then you can compare values, add two values together, or add all the values for a total.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Reading a pictograph',
        explanation:
            'A pictograph uses pictures to show amounts, and the key tells what each picture stands for. Count the pictures for each row and use the key to find the real amount before you add or compare.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.data,
        topic: 'Probability experiments',
        explanation:
            'Probability tells how likely an outcome is, written as a fraction. The top number counts the ways the outcome can happen, and the bottom number counts all the possible outcomes. Picking a red marble from a bag of 2 red and 4 blue marbles has probability 2/6, which is 1/3.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Area with tiles',
        explanation:
            'Area is the space a flat shape covers. If you cover a rectangle with square tiles, count the tiles. A quick way is to multiply the number of rows by the number of tiles in each row.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Perimeter',
        explanation:
            'Perimeter is the distance around a shape. Add the lengths of all the sides. A rectangle has two lengths and two widths, so add the length and the width twice each.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Mass in grams and kilograms',
        explanation:
            'Mass tells how heavy something is. Grams are small units and kilograms are big units. One kilogram is 1000 grams, so multiply by 1000 to change kilograms into grams.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.spatial,
        topic: 'Capacity in litres and millilitres',
        explanation:
            'Capacity tells how much a container can hold. Litres are big units and millilitres are small units. One litre is 1000 millilitres, so multiply by 1000 to change litres into millilitres.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Adding money',
        explanation:
            'Prices in dollars and cents can be added in cents first. A price of \$1.25 is 125 cents. Add the cents, then write the total back in dollars and cents, like 200 cents written as \$2.00.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Budgets',
        explanation:
            'A budget is a plan for money. Add up what you spend, then take it away from what you have to see what is left. Saving the same amount each week adds up too: multiply the weekly amount by the number of weeks.',
      ),
      const Lesson(
        grade: GradeLevel.three,
        strand: Strand.financial,
        topic: 'Making change',
        explanation:
            'Change is the money you get back when you pay more than the cost. Work in cents: take the cost away from the amount you paid. Then write the answer in dollars and cents.',
      ),
    ];
