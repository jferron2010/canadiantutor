// Lessons for Grade 6 topics. Plain explanations in words a
// grade 6 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade6Lessons => [
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Adding integers',
        explanation:
            'Integers are whole numbers that can be positive or negative, like 3 and negative 4. When you add numbers with the same sign, add and keep the sign. When the signs are different, subtract the smaller size from the bigger size and keep the sign of the bigger one. Try negative 6 plus 2. The signs are different, so subtract 2 from 6 to get 4, and keep the sign of 6, the bigger size, giving negative 4. Watch out: the sign of the answer is not always the sign of the first number.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Subtracting integers',
        explanation:
            'Subtracting an integer is the same as adding its opposite. To subtract a negative number, add the positive number instead. A number line helps: subtracting moves you to the left, adding moves you to the right. For example, 5 subtract negative 3 becomes 5 plus 3, which is 8, because subtracting a negative moves you up the number line. Try 2 subtract 7: rewrite it as 2 plus negative 7, and the different signs give negative 5. Watch out: only the number being subtracted changes to its opposite, not the first number.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing by a fraction',
        explanation:
            'To divide by a fraction, flip the second fraction upside down and multiply instead. That flipped fraction is called the reciprocal. For example, dividing by 1/2 is the same as multiplying by 2. For example, 6 ÷ 1/2: flip 1/2 to 2/1, then multiply, 6 × 2 = 12, so twelve halves fit in 6. Check by thinking in wholes: each whole holds 2 halves, and 6 wholes hold 12 halves. Watch out: flip only the second fraction, never the first one.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Multiplying decimals',
        explanation:
            'Multiply decimals like whole numbers, ignoring the decimal points at first. Then count the decimal places in both numbers and put that many decimal places in the answer. For example, 2.4 × 3: multiply 24 × 3 = 72, then place one decimal place because 2.4 has one, giving 7.2. Check with an estimate: 2.4 is close to 2, and 2 × 3 = 6, so 7.2 is sensible. Watch out: count the decimal places in both numbers together, not just in the first one.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions with unlike denominators',
        explanation:
            'Fractions with different bottom numbers cannot be added or subtracted until the bottoms match. Find a common bottom, change each fraction to an equivalent fraction with that bottom, then add or subtract the tops. For example, 1/2 + 1/3: use 6 as the common bottom. Change 1/2 to 3/6 and 1/3 to 2/6, then add the tops to get 5/6. Watch out: never add the bottoms together, because the bottom names the size of the pieces and stays the same while you count pieces.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Whole numbers to 1,000,000',
        explanation:
            'Place value tells what each digit is worth. In a big number, each place is ten times the place to its right. Read the number in groups of three digits: thousands, then ones. For example, 472,305 has 4 hundred thousands, 7 ten thousands, 2 thousands, 3 hundreds, 0 tens, and 5 ones, and it reads as four hundred seventy two thousand, three hundred five. Watch out: a zero still holds a place, so dropping it changes the number completely.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Comparing integers, decimals, and fractions',
        explanation:
            'To compare numbers of different kinds, change them into the same kind first. Decimals and fractions can both be written as decimals. On a number line, numbers further to the right are bigger. For example, compare 3/4 and 0.7. Change 3/4 into a decimal by dividing 3 by 4, which gives 0.75, and 0.75 is bigger than 0.7, so 3/4 is the bigger number. Watch out: 0.7 and 0.70 are equal, because the trailing zero adds no value.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Rounding decimals',
        explanation:
            'Look at the digit just after the place you are rounding to. If it is 5 or more, round up. If it is 4 or less, round down. For example, round 4.67 to the nearest tenth. The digit after the tenths place is 7, which is 5 or more, so the 6 rounds up and the answer is 4.7. Round 4.63 the same way and the digit is 3, so the answer stays 4.6. Watch out: round in one step, looking only at the digit right after your place.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Divisibility rules',
        explanation:
            'Divisibility rules are quick checks for whether one number divides evenly into another. A number is divisible by 2 if it is even, by 5 if it ends in 0 or 5, and by 3 if its digits add to a multiple of 3. For example, 126 is divisible by 3 because 1 plus 2 plus 6 is 9, a multiple of 3, and it is also divisible by 2 because it is even, so it is divisible by 6 as well. Watch out: ending in 0 or 5 is the test for 5, not the test for 2.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Prime factorization',
        explanation:
            'A prime number has only two factors: 1 and itself. Prime factorization means breaking a number into a product of prime numbers. Use a factor tree: keep splitting each number until only primes are left. For example, split 36 into 4 × 9, then split 4 into 2 × 2 and 9 into 3 × 3, so 36 is 2 × 2 × 3 × 3. Multiply back to check: 2 × 2 is 4, 3 × 3 is 9, and 4 × 9 is 36. Watch out: keep splitting until every branch ends in a prime.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Mental math percents',
        explanation:
            'Some percents are easy to do in your head. 50 percent is one half, 25 percent is one quarter, and 10 percent is one tenth. Find 10 percent first, then build other percents from it. For example, find 25 percent of 80. A quarter of 80 is 80 ÷ 4 = 20. Find 30 percent of 50 by taking 10 percent, which is 5, and tripling it to get 15. Watch out: a percent is always taken of the whole named in the question, so be sure you start from the right number.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals',
        explanation:
            'To divide decimals, move the decimal point in the divisor until it is a whole number. Move the point in the dividend the same number of places. Then divide as usual and put the decimal point in the answer above the one in the dividend. For example, 4.8 ÷ 0.6: move both decimal points one place to get 48 ÷ 6, which is 8. Check with multiplication: 8 × 0.6 = 4.8, so the answer is right. Watch out: move the point in both numbers the same number of places, or the answer will land in the wrong place value.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Multiplying fractions by a whole number',
        explanation:
            'To multiply a fraction by a whole number, multiply the top number by the whole number and keep the bottom the same. Then simplify the answer if you can. For example, 3 × 2/5: multiply the top, 3 × 2 = 6, and keep the bottom 5, giving 6/5, which is 1 and 1/5 written as a mixed number. You can also picture three groups of two fifths laid end to end. Watch out: never multiply the bottom by the whole number.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fraction of a whole number',
        explanation:
            'To find a fraction of a whole number, divide the number by the bottom, then multiply by the top. For example, 3/4 of 20 is 20 divided by 4, which is 5, times 3, which is 15. Try 2/3 of 18: divide 18 by 3 to get 6, then multiply by 2 to get 12. Dividing first keeps the numbers small and the work easy. Watch out: dividing by the bottom comes first; multiplying by the top first can still work, but it gives bigger numbers and more chances to slip.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Multiplying by tenths',
        explanation:
            'Multiplying by a tenth like 0.1 means taking one tenth of the number, so the answer is smaller. Move the decimal point one place to the left. For example, 46 × 0.1: move the decimal point one place to the left in 46.0 to get 4.6, which is one tenth of 46. Try 7 × 0.1 and you get 0.7. Watch out: multiplying by 0.1 makes a positive number smaller, not bigger, because you are taking only a part of it.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing by decimal tenths',
        explanation:
            'Dividing by a tenth like 0.1 means asking how many tenths fit in the number. Multiply both numbers by 10 to turn the divisor into a whole number, then divide as usual. For example, 3 ÷ 0.1: multiply both numbers by 10 to get 30 ÷ 1, which is 30, because thirty tenths fit inside 3 wholes. Check the answer: 30 × 0.1 = 3. Watch out: the answer is bigger than the number you started with, which is normal whenever the divisor is less than one.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios',
        explanation:
            'A ratio compares two amounts. You can write it with a colon, like 3:2, or as a fraction. Ratios can be simplified by dividing both sides by the same number. For example, a drink mix uses 6 cups of water and 4 cups of juice, a ratio of 6:4. Divide both sides by 2 and the ratio simplifies to 3:2, which describes exactly the same mix. Watch out: order matters, because 3:2 and 2:3 compare the two amounts the other way around.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Unit rates',
        explanation:
            'A unit rate tells the price or amount for one thing. Divide the total by the number of units. Unit rates let you compare choices fairly. For example, 12 pencils cost 6 dollars, so divide 6 by 12 to get 0.50 dollars, or 50 cents, for one pencil. Another pack costs 5 dollars for 8 pencils, which is about 0.63 dollars each, so the first pack is the better buy. Watch out: divide the total cost by the number of items, not the other way around.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.algebra,
        topic: 'Growing patterns',
        explanation:
            'A growing pattern increases by the same rule each time. Look at how much each term grows, and write a rule that gives any term. A table helps: the term number and the term value. For example, the pattern 4, 7, 10, 13 grows by 3 each time, so the next term is 16 and the rule for term n is 3n plus 1. Check term 2 with the rule: 3 × 2 plus 1 is 7, which matches the pattern. Watch out: the first term is not always the same as the amount of the jump.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.algebra,
        topic: 'Two step equations',
        explanation:
            'A two step equation needs two opposite operations to undo it. Undo the addition or subtraction first, then undo the multiplication or division. Do the same thing to both sides to keep the balance. For example, solve 3x plus 4 = 19. Subtract 4 from both sides to get 3x = 15, then divide both sides by 3 to get x = 5. Check by putting 5 back in: 3 × 5 plus 4 is 19, so it works. Watch out: undo the adding or subtracting before undoing the multiplying or dividing.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.algebra,
        topic: 'Evaluating expressions',
        explanation:
            'To evaluate an expression, replace each letter with its value, then work out the answer. Follow the order of operations: brackets first, then multiply and divide, then add and subtract. For example, evaluate 2x plus 3 when x is 4. Replace x with 4 to get 2 × 4 plus 3, multiply first to get 8 plus 3, and the answer is 11. Watch out: do the multiplying before the adding, even when you feel tempted to work straight across from left to right.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.algebra,
        topic: 'Combining like terms',
        explanation:
            'Like terms have the same letter with the same exponent, like 3x and 5x. Add or subtract the numbers in front and keep the letter. Terms with different letters cannot be combined. For example, 3x plus 5x plus 2y simplifies to 8x plus 2y, because the two x terms combine and the y term has no partner. Picture three bags labelled x and five more bags labelled x making eight bags in one pile. Watch out: 3x plus 5y cannot be combined, because the letters name different things.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.algebra,
        topic: 'Inequalities',
        explanation:
            'An inequality compares two amounts using signs like greater than or less than. The open end of the sign always points to the bigger side. You can solve it like an equation, doing the same thing to both sides. For example, x plus 3 is less than 7 exactly when x is less than 4, found by subtracting 3 from both sides. The values 0, 1, 2, and 3 all work, while 4 does not, because 4 plus 3 equals 7 instead of falling below it. Watch out: an inequality usually has many answers, not just one.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.algebra,
        topic: 'Pattern rules with equations',
        explanation:
            'A pattern rule can be written as an equation using a letter for the term number. If the rule is 3n + 1, then term 5 is 3 times 5 plus 1. Use the equation to find any term without listing them all. For example, the pattern 5, 8, 11, 14 jumps by 3 and starts at 5, so its rule is 3n plus 2. Term 1 gives 3 plus 2, which is 5, and term 10 is 3 × 10 plus 2, which is 32. Watch out: test your rule on the first two terms before you trust it for far away terms.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.data,
        topic: 'Mean average',
        explanation:
            'The mean is the average of a set of numbers. Add all the numbers, then divide by how many numbers there are. The mean gives one number that describes the whole set. For example, the numbers 4, 6, 8, and 10 add to 28, and there are 4 numbers, so the mean is 28 ÷ 4 = 7. That 7 shares the total fairly, giving every value in the set the same equal share. Watch out: divide by how many numbers there are, not by the biggest number in the set.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.data,
        topic: 'Reading a broken line graph',
        explanation:
            'A broken line graph joins points with line segments to show change over time. Read the value at each point, and look at whether the line goes up, down, or stays flat. A steep line means fast change. For example, if a graph shows a plant at 10 centimetres on Monday and 16 centimetres on Friday, the plant grew 6 centimetres over those days. A flat part of the line would mean the plant did not grow at all during that stretch of time. Watch out: read the scale carefully, because each grid step may stand for more than one unit.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.data,
        topic: 'Median and mode',
        explanation:
            'The median is the middle number when the numbers are in order. If there are two middle numbers, the median is halfway between them. The mode is the number that appears most often. For example, in 3, 5, 5, 8, 9 the median is 5, the middle value, and the mode is also 5, because it appears twice. In 2, 4, 6, 8 the two middle values are 4 and 6, so the median is 5, halfway between them. Watch out: put the numbers in order before you pick out the middle one.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.data,
        topic: 'Probability as a fraction, decimal, or percent',
        explanation:
            'Probability can be written as a fraction, a decimal, or a percent. The fraction is the number of ways the event can happen over the total number of outcomes. To change a fraction to a percent, divide the top by the bottom and multiply by 100. For example, rolling a 3 on one die has probability 1/6, because exactly one face out of six works. As a decimal that is about 0.17, and as a percent it is about 17 percent. Watch out: the bottom of the fraction counts every possible outcome, not only the outcomes you want.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.data,
        topic: 'Independent events',
        explanation:
            'Independent events do not affect each other, like flipping two coins. To find the chance of both happening, multiply the probabilities together. For example, flip a coin and roll a die together. The chance of heads is 1/2 and the chance of rolling a 6 is 1/6, so the chance of both happening is 1/2 × 1/6 = 1/12. The coin result does not change the die, and the die result does not change the coin, which is exactly what independent means. Watch out: multiply when you want both events together; adding is for one event or the other.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area of a parallelogram',
        explanation:
            'A parallelogram is a slanted rectangle. Its area is base times height, where the height is the straight up distance, not the slanted side. Cut off a triangle from one end and move it to the other end to see why it works. For example, a parallelogram with base 8 centimetres and height 5 centimetres has area 8 × 5 = 40 square centimetres. If you used the slanted side length of 6 centimetres instead, you would get 48, which is too big. Watch out: the height must meet the base at a right angle, so it is always the straight up distance.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Surface area of a rectangular prism',
        explanation:
            'Surface area is the total area of all the faces of a solid. A rectangular prism has three pairs of equal faces: front and back, top and bottom, and the two sides. Find the area of each pair and add them all together. For example, a box 4 long, 3 wide, and 2 high has face areas of 12, 8, and 6 square units. Each face appears twice, so the surface area is 2 × (12 plus 8 plus 6) = 52 square units. Watch out: count all six faces, including the bottom face that you cannot see.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Complementary and supplementary angles',
        explanation:
            'Two angles are complementary if they add to 90 degrees, like the corners of a square cut in half. They are supplementary if they add to 180 degrees, like a straight line. For example, 35 degrees and 55 degrees are complementary because they add to 90 degrees, while 35 degrees and 145 degrees are supplementary because they add to 180 degrees. To find the partner of a 70 degree angle on a straight line, subtract 70 from 180 and get 110 degrees. Watch out: check which total, 90 or 180, the question is asking about.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Quadrilaterals',
        explanation:
            'A quadrilateral is a shape with four sides. Squares, rectangles, parallelograms, trapezoids, and rhombuses are all quadrilaterals. They are sorted by their sides and angles: parallel sides, equal sides, and right angles. For example, a square has four equal sides and four right angles, while a trapezoid needs only one pair of parallel sides. Sorting questions usually give clues about sides and angles, so list the properties of the shape in front of you before you name it. Watch out: one shape can belong to more than one family at the same time.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Coordinate grid in four quadrants',
        explanation:
            'A coordinate grid with four quadrants lets points have negative coordinates too. The first number tells how far across from zero, and the second tells how far up or down. Points to the left of zero or below zero have negative numbers. For example, the point (negative 2, 3) sits 2 steps to the left of zero and 3 steps up, in the top left quadrant. The point (2, negative 3) sits 2 steps to the right and 3 steps down, in the bottom right quadrant. Watch out: always move across first and then up or down, because swapping the order lands you on a different point.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Transformations',
        explanation:
            'A transformation moves a shape on a grid. A translation slides it, a reflection flips it over a line, and a rotation turns it around a point. The shape keeps its size and angles. For example, sliding a triangle 3 steps to the right and 2 steps up is a translation, and every point on the triangle moves in exactly the same way. Flipping that triangle over a vertical line gives its mirror image instead. Watch out: after a reflection the shape faces the other way, so no slide alone can ever match it.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area of a trapezoid',
        explanation:
            'A trapezoid is a quadrilateral with one pair of parallel sides. Its area is the average of the two parallel sides times the height. Add the two parallel sides, divide by 2, then multiply by the height. For example, a trapezoid with parallel sides of 6 and 10 and a height of 4 has area (6 plus 10) ÷ 2 × 4 = 32 square units. The middle step, 16 ÷ 2 = 8, gives the average length of the two parallel sides. Watch out: only the two parallel sides get averaged; the other sides play no part in the formula.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume of a rectangular prism',
        explanation:
            'Volume is the space inside a solid, measured in cubic units. For a rectangular prism, multiply length times width times height. You can think of it as counting how many unit cubes fill the box. For example, a box 5 long, 3 wide, and 2 high has volume 5 × 3 × 2 = 30 cubic units. Picture two layers of cubes, each layer holding 15 unit cubes, and the layers together hold 30 cubes. Watch out: volume answers are written in cubic units, because you are counting cubes rather than flat squares.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Simple interest',
        explanation:
            'Simple interest is money earned or paid on a starting amount. Multiply the principal by the interest rate as a decimal and by the time in years. The interest is added to the principal to find the total. For example, 400 dollars at 5 percent for 2 years earns 400 × 0.05 × 2 = 40 dollars of interest, so the total grows to 440 dollars. Each year adds the same 20 dollars, because the interest is always figured on the starting 400 dollars. Watch out: change the percent into a decimal before you multiply.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving goals',
        explanation:
            'A saving goal is an amount you want to reach by a certain time. Divide the goal by the number of weeks or months you have to find how much to save each time. Saving a little every week adds up. For example, to save 240 dollars in 12 weeks, divide 240 by 12 and set aside 20 dollars each week. If you can save 30 dollars a week instead, you reach the goal in 8 weeks, because 240 ÷ 30 = 8. Watch out: count the weeks you actually have, and decide whether the current week counts toward the plan.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Multiplying 3 digit numbers',
        explanation:
            'Multiply in parts. First multiply the 3 digit number by the ones, then by the tens, then by the hundreds. Write each part under the line, lined up by place value, and add the parts together. The parts are called partial products. For example, 312 × 4 gives the parts 1200, 40, and 8, coming from 300 × 4, 10 × 4, and 2 × 4, and the parts add to 1248. Estimating first, 312 × 4 is close to 300 × 4 = 1200, so 1248 is a sensible answer. Watch out: line each part up by its place value before you add the parts together.',
      ),
      const Lesson(
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Long division',
        explanation:
            'Long division works one digit at a time. Divide to find the next digit of the answer, multiply, subtract, then bring down the next digit. Repeat until no digits are left to bring down. What is left over at the end, if it is smaller than the divisor, is the remainder. For example, 96 ÷ 4: 4 goes into 9 two times with 1 left over, then bring down the 6 to make 16, and 4 goes into 16 exactly four times, so the answer is 24. Check by multiplying back: 24 × 4 = 96. Watch out: bring down exactly one digit at a time, and write each new answer digit above the digit you just used.',
      ),
    ];
