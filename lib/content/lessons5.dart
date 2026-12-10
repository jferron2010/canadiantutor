// Lessons for Grade 5 topics. Plain explanations in words a
// grade 5 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade5Lessons => [
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Adding 4 digit numbers',
        explanation:
            'Line the numbers up so the ones are under the ones, the tens under the tens, and so on. Add one column at a time, starting on the right. If a column adds to 10 or more, write the ones digit and carry the ten into the next column. For example, add 3,456 and 1,328. Ones give 6 plus 8 equals 14, so write 4 and carry 1. Tens give 5 plus 2 plus 1 equals 8, hundreds give 4 plus 3 equals 7, and thousands give 3 plus 1 equals 4, so the answer is 4,784. Watch out: write the carried digit small and add it in the very next column.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Subtracting 4 digit numbers',
        explanation:
            'Line the numbers up by place value, with the bigger number on top. Subtract one column at a time, starting on the right. If the top digit is smaller than the bottom digit, borrow 1 from the next place to the left. For example, 5,432 minus 2,658 equals 2,774. Check by adding: 2,774 plus 2,658 equals 5,432, so the answer fits. Follow the columns from the right and borrow only when the top digit is too small. Watch out: after you borrow, the digit you borrowed from is worth 1 less, so update it before you move on.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication facts',
        explanation:
            'A multiplication fact is one number times another, like 7 times 8. Think of it as groups: 7 times 8 means 7 groups of 8. Count by the second number, or use a fact you know to find one you do not. For example, build 8 times 7 from easier facts. Five groups of 8 make 40 and two more groups of 8 make 16, and 40 plus 16 equals 56, so 8 times 7 equals 56. Watch out: count the groups carefully, because a fact built from parts only works when every group is counted exactly once.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division facts',
        explanation:
            'Division undoes multiplication. To solve 56 divided by 8, ask what number times 8 equals 56. The matching multiplication fact gives the answer. Start by naming the two numbers: the number being shared and the number of groups, or the size of each group. Then think of the multiplication table for the divisor and find the fact that lands on the number being shared. For example, 72 divided by 9 equals 8, because 8 times 9 equals 72. Watch out: if no fact lands exactly on the number, the division will have a remainder.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions with like denominators',
        explanation:
            'Fractions with the same bottom number are called like fractions. To add them, add the top numbers and keep the bottom the same. To subtract them, subtract the top numbers and keep the bottom the same. For example, 5/12 plus 3/12 equals 8/12, because you count 5 pieces and then 3 more pieces of the same size. Also 7/12 minus 3/12 equals 4/12. At the end, check whether the answer can be simplified. Watch out: never add or subtract the bottoms, because the piece size never changes during the question.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Adding decimals',
        explanation:
            'Line the decimal points up so tenths are under tenths and hundredths under hundredths. Add one column at a time, starting on the right, just like whole numbers. Put the decimal point in the answer straight below the others. For example, add 4.25 and 1.6. Write 1.6 as 1.60 so both numbers have hundredths. Hundredths give 5, tenths give 2 plus 6 equals 8, and ones give 4 plus 1 equals 5, so the answer is 5.85. Watch out: adding a zero at the end of a decimal is safe, but leaving the points unlined will shift digits into the wrong places.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Percentages',
        explanation:
            'A percent means out of 100. So 25 percent means 25 out of every 100. To find a percent of a number, you can use 10 percent as a building block, since 10 percent is one tenth of the number. To find a percent of a number, first find 10 percent by dividing the number by 10, then build the percent you need. For example, 10 percent of 80 is 8, and 25 percent is a quarter, so 25 percent of 80 is 20. You can check the quarter by dividing 80 by 4, which also gives 20. Watch out: percent always means out of 100, not out of the number itself.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Comparing whole numbers',
        explanation:
            'To compare big numbers, first look at how many digits each number has. The number with more digits is bigger. If they have the same number of digits, compare from the left, place by place, until one digit is bigger. For example, compare 45,231 and 45,198. Both have five digits, so look from the left. The ten thousands and thousands digits match, then the hundreds digits are 2 and 1, so 45,231 is bigger and the digits after that do not matter. Watch out: a number that ends in big digits can still be the smaller number if an earlier place decides the contest first.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplying 2 digit numbers',
        explanation:
            'Split the two digit number into tens and ones. Multiply each part by the other number, then add the two parts together. For example, 23 times 4 is 20 times 4 plus 3 times 4. That gives 80 plus 12, which equals 92, so 23 times 4 equals 92. The steps are always the same: split, multiply each part, then add the parts. For a check, estimate first: 23 times 4 is close to 20 times 4 equals 80, and 92 sits sensibly just above it. Watch out: keep the tens part as a full value like 80, not just 8.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Dividing 3 digit numbers',
        explanation:
            'Division is sharing into equal groups. Take away big chunks of the divisor first, like ten times the divisor, then take away what is left. What is left over at the end, if it is smaller than the divisor, is the remainder. For example, share 168 into 7 groups using chunks. Take away 20 times 7, which is 140, leaving 28. Take away 4 times 7, which is 28, leaving nothing. Add the chunks, 20 plus 4, and the answer is 24. Watch out: keep a running record of each chunk you take away, because the answer is the total of all the chunks together.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplying and dividing by unit fractions',
        explanation:
            'A unit fraction has a 1 on top, like 1/2 or 1/4. Multiplying by a unit fraction means finding that part of the number, so divide the number by the bottom. Dividing by a unit fraction means asking how many of those parts fit, so multiply by the bottom. For example, multiplying 20 by 1/4 means finding a quarter of 20, so divide 20 by 4 to get 5. Dividing 3 by 1/4 means asking how many quarters fit into 3 wholes, so multiply 3 by 4 to get 12. Watch out: the two operations give opposite kinds of answers, so pause and ask whether the answer should be smaller or bigger than the starting number.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Equivalent fractions',
        explanation:
            'Equivalent fractions are different ways to write the same amount, like 1/2 and 2/4. Multiply or divide the top and the bottom by the same number and the value stays the same. The key rule is that whatever you do to the top, you must do to the bottom. For example, start with 2/3 and multiply the top and the bottom by 4 to get 8/12, which is the same amount written with smaller pieces. To simplify, do the trip in reverse and divide the top and the bottom by a number that divides both. Watch out: the number you multiply or divide by must be the same for the top and the bottom every time.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Comparing fractions',
        explanation:
            'To compare fractions, make the bottoms the same first. Then the fraction with the bigger top is bigger. You can also compare each fraction to a benchmark like 1/2. For example, compare 5/6 and 3/4. Change both to twelfths: 5/6 becomes 10/12 and 3/4 becomes 9/12, so 5/6 is bigger. A benchmark check agrees, because 5/6 is close to a whole and 3/4 sits further from a whole. Watch out: comparing only the tops or only the bottoms will mislead you, because both parts of a fraction carry meaning.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set',
        explanation:
            'To find a fraction of a set, split the set into equal groups using the bottom number, then take as many groups as the top number says. For example, 2/3 of 12 means split 12 into 3 groups of 4, then take 2 groups, which is 8. Here is a second example. To find 3/4 of 20, split 20 into 4 groups of 5, then take 3 groups, which is 15. The order matters: divide first to find one group, then multiply to take the groups you need. Watch out: the bottom tells you how many groups to make, and the top tells you how many groups to take, so swapping them gives a wrong answer.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Comparing and ordering decimals',
        explanation:
            'Compare decimals place by place, starting at the tenths. The first place where they differ decides which is bigger. Adding a zero to the end of a decimal does not change its value, so 0.5 and 0.50 are the same. For example, compare 0.47 and 0.5. The tenths digits are 4 and 5, so 0.5 is bigger even though 47 looks bigger than 5. Padding helps: write 0.5 as 0.50 and compare 50 hundredths with 47 hundredths. To order a list, compare the tenths first, then the hundredths only where the tenths match. Watch out: more digits does not mean a bigger decimal.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Rounding decimals',
        explanation:
            'Look at the digit just after the place you are rounding to. If it is 5 or more, round up. If it is 4 or less, round down and leave the rest as it is. For example, round 3.47 to the nearest tenth. The place after the tenths is the hundredths digit, which is 7, so round the tenths digit up and the answer is 3.5. Round 2.34 the same way and the hundredths digit is 4, so the answer stays 2.3. Watch out: only the one digit right after your rounding place makes the decision, not all the digits together.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Subtracting decimals',
        explanation:
            'Line the decimal points up, just like when adding decimals. Subtract one column at a time from the right, borrowing when you need to. Put the decimal point in the answer straight below the others. For example, subtract 2.45 from 5.30. Hundredths give 0 minus 5, so borrow and work with 10 minus 5 equals 5. Tenths then give 2 minus 4 after the borrow, so borrow again and work with 12 minus 4 equals 8. Ones give 4 minus 2 equals 2, so the answer is 2.85. Check by adding: 2.85 plus 2.45 equals 5.30.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Tenths and hundredths',
        explanation:
            'The first digit after the decimal point is tenths, the second is hundredths. So 0.3 means 3 tenths, and 0.37 means 37 hundredths. Ten hundredths make one tenth. Think of a number as a mix of both: 0.37 is 3 tenths and 7 hundredths, which is the same as 37 hundredths in all. That trading helps you compare: 0.3 is 30 hundredths, so 0.37 is bigger than 0.3. On a place value chart, tenths sit right after the decimal point and hundredths sit one place further right. Watch out: the word hundredths in a number like 0.07 means 7 hundredths, not 7 tenths.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Equivalent ratios and rates',
        explanation:
            'A ratio compares two amounts, like 2 apples for every 3 oranges. Equivalent ratios show the same comparison with bigger or smaller numbers, made by multiplying or dividing both sides by the same number. For example, a ratio of 2 apples for every 3 oranges can be scaled by multiplying both sides by 3, giving 6 apples for every 9 oranges, which is the same comparison. Dividing works too: 10 apples for every 15 oranges divides by 5 to give the same 2 for every 3. Watch out: whatever you do to one side of a ratio, you must do exactly the same to the other side.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.algebra,
        topic: 'Number patterns',
        explanation:
            'A pattern is a list of numbers that follows a rule. Look at how each term changes to get to the next one. Once you know the rule, you can find any term in the pattern. For example, in the pattern 5, 9, 13, 17, each term grows by 4, so the next term is 21. Check the jump between every pair of neighbours, not just the first pair, before you trust the rule. Once the rule is sure, keep adding it to extend the pattern or work backwards by subtracting it. Watch out: some patterns jump by a growing amount, so a jump that changes is a clue, not a mistake.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.algebra,
        topic: 'One step equations',
        explanation:
            'An equation is a balance: both sides must be equal. To find the missing number, do the opposite operation to both sides. If the equation adds a number, subtract it from both sides. For example, if x minus 6 equals 11, the number x had 6 taken away, so undo it by adding 6 to both sides and x equals 17. Check by putting 17 back: 17 minus 6 equals 11, so the balance holds. Watch out: do the undoing operation to both sides, never to one side alone, or the two sides will stop being equal.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.algebra,
        topic: 'Evaluating expressions',
        explanation:
            'An expression is a maths sentence with numbers and letters but no equals sign. To evaluate it, replace each letter with its value, then work out the answer. Follow the order of operations: brackets first, then multiply and divide, then add and subtract. For example, if a equals 4, the expression 3 × a plus 2 becomes 3 × 4 plus 2. Multiply first to get 12, then add to get 14. If you added first you would get a different and wrong answer, which is why the order matters. Watch out: write the number in place of the letter clearly before you calculate, so no letter is left behind by accident.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.algebra,
        topic: 'Inequalities',
        explanation:
            'An inequality compares two amounts using signs like greater than or less than. The open end of the sign always points to the bigger side. A number makes the inequality true if it fits the comparison. For example, the statement 8 is greater than 5 is true, and 3 is less than 5 is also true. A letter can stand in too: if n is greater than 6, then 7, 8, and 9 all make the statement true, while 6 itself does not, because 6 is not greater than 6. Watch out: read the sign from the open end, since the open end always faces the bigger amount.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.data,
        topic: 'Reading a bar graph',
        explanation:
            'A bar graph uses bars to show amounts. Read the label under each bar to know what it stands for, then read across to the scale to find its value. The taller the bar, the bigger the amount. Follow three steps every time: read the title to learn what the graph shows, read each label to know what each bar counts, then follow the top of the bar across to the scale. For example, if the scale climbs by 5 and a bar stops at the fourth line, the bar stands for 20. Watch out: check the size of the jumps on the scale, because not every line stands for 1.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.data,
        topic: 'Probability',
        explanation:
            'Probability tells how likely something is to happen. Count how many ways the event can happen, and divide by how many outcomes are possible in all. A probability of 1 means it will always happen, and 0 means it never will. For example, a bag holds 4 red counters and 6 blue counters, for 10 counters in all. The chance of picking red is 4 out of 10, which simplifies to 2/5. The steps are always the same: count the outcomes you want, count all the outcomes, then write the fraction and simplify it. Watch out: the total must include every possible outcome, not only the outcomes you are hoping for.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.data,
        topic: 'Mean, median, and mode',
        explanation:
            'The mean is the average: add all the numbers and divide by how many there are. The median is the middle number when the numbers are in order. The mode is the number that appears most often. For example, use the numbers 3, 5, 5, 7, and 10. The mean is 30 divided by 5, which is 6, because the numbers add to 30. The median is the middle number, 5, and the mode is also 5, because it appears twice. Watch out: the median only works when the numbers are placed in order first, so always sort the list before you pick the middle.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Angles in a triangle',
        explanation:
            'The three angles inside any triangle always add to 180 degrees. If you know two angles, subtract them from 180 to find the third. Use it like a recipe: add the two angles you know, then subtract that total from 180. For example, a triangle has angles of 60 degrees and 70 degrees. Together they make 130 degrees, and 180 minus 130 equals 50, so the third angle is 50 degrees. Check by adding all three: 60 plus 70 plus 50 equals 180. Watch out: this rule is for the inside angles of a triangle only.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Metric conversions',
        explanation:
            'Metric units go up and down by tens. To change to a smaller unit, multiply. To change to a bigger unit, divide. A kilometre is 1,000 metres, a metre is 100 centimetres, and a centimetre is 10 millimetres. For example, 5 metres equals 5 times 100, which is 500 centimetres, and going the other way 400 centimetres divided by 100 equals 4 metres. Before you calculate, ask whether the new unit is smaller or bigger: a smaller unit means a bigger number of them, and a bigger unit means a smaller number. Watch out: a kilometre is 1000 metres, not 100, so check the jump size for the pair of units you are using.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area of a rectangle',
        explanation:
            'Area is the space inside a shape, measured in square units. For a rectangle, multiply the length by the width. The answer is in square units, like square centimetres. For example, a rectangle with length 9 centimetres and width 6 centimetres has an area of 9 times 6, which is 54 square centimetres. Picture 9 rows with 6 squares in each row and the multiplication is just a fast way to count all 54 squares. Watch out: area answers need square units, and adding the length and width instead would give the perimeter measure, which answers a different question.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Perimeter',
        explanation:
            'Perimeter is the distance all the way around a shape. Add up the lengths of every side. For a rectangle you can double the length, double the width, and add them. For example, a rectangle with length 8 and width 5 has perimeter 16 plus 10, which is 26, because doubling the length gives 16 and doubling the width gives 10. Walk around the shape in your mind and count every side once. Watch out: for shapes that are not rectangles, there is no doubling shortcut, so add every side one by one and tick each side off as you count it.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Coordinate grid',
        explanation:
            'A coordinate grid is a map made of squares. The first number tells how far across to go, and the second number tells how far up. A point is written as two numbers in brackets, like (3, 4). To plot a point, always start at the corner where both numbers are zero, move across first, then move up. For example, the point (3, 4) sits 3 squares across and 4 squares up. Watch out: the order of the two numbers matters, because (4, 3) is a different point, sitting 4 squares across and only 3 squares up, so swapping the numbers moves the point.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Slides, flips, and turns',
        explanation:
            'A slide moves a shape without turning it. A flip mirrors it, like a reflection in a mirror. A turn rotates it around a point. In all three, the shape stays the same size and shape. A good way to tell them apart is to watch one corner of the shape. In a slide every corner moves the same distance in the same direction and the shape keeps its facing. In a flip the shape faces the opposite way, as if it were picked up and turned over. In a turn the shape rotates, so a corner that pointed up may end up pointing sideways. Watch out: flips change left and right, so a flipped shape cannot always be matched by sliding.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Best value',
        explanation:
            'Best value means getting the most for your money. Work out the price for one item, or for the same amount, for each choice. The lower price per item is the better buy. For example, 4 pens cost 6 dollars, which is 6 divided by 4, giving 1 dollar and 50 cents per pen. Another pack has 6 pens for 12 dollars, which is 2 dollars per pen, so the first pack is the better buy even though it holds fewer pens. Watch out: compare the price for one item, or for the same amount, never just the price tags on packs of different sizes.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Budgets',
        explanation:
            'A budget is a plan for your money. Add up what you will earn, add up what you will spend, and check that the spending is not more than the earning. What is left over is what you can save. For example, suppose you will earn 50 dollars and plan to spend 20 dollars on a game and 15 dollars on snacks. The spending adds to 35 dollars, which is less than 50 dollars, so the plan fits and 15 dollars is left over to save. Watch out: a budget only works if every cost is listed, because one forgotten cost can quietly push the spending past the earning.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Cost with tax',
        explanation:
            'Tax is extra money added to the price. In Ontario the tax rate is 13 percent, so for every 100 dollars, the tax is 13 dollars. Work out 13 percent of the price and add it on. For example, an item costs 50 dollars. Ten percent of 50 dollars is 5 dollars, and 1 percent is 50 cents, so 3 percent is 1 dollar and 50 cents. Add them and 13 percent is 6 dollars and 50 cents, so the total cost is 56 dollars and 50 cents. Watch out: the tax is worked out on the price before tax, and the total is always bigger than the shelf price.',
      ),
      const Lesson(
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Unit rates',
        explanation:
            'A unit rate tells the price or amount for one thing, like dollars per litre. Divide the total price by the number of units to find it. Unit rates let you compare two different sizes fairly. For example, if 4 litres of juice cost 12 dollars, divide 12 by 4 to get a unit rate of 3 dollars per litre. Once you have the rate for one, any amount is easy: 7 litres would cost 7 times 3, which is 21 dollars. Watch out: divide the total by the number of units, not the other way around, or the rate will describe one dollar worth instead of one unit.',
      ),
    ];
