// Lessons for Grade 7 topics. Plain explanations in words a
// grade 7 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade7Lessons => [
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Adding and subtracting integers',
        explanation:
            'Integers can be positive or negative. Adding a negative is the same as subtracting, and subtracting a negative is the same as adding. A number line helps: right means bigger, left means smaller. Picture the temperature at negative 3 degrees in the morning. If it rises 5 degrees, count up five steps on the number line: negative 2, negative 1, 0, 1, 2, so the new temperature is 2 degrees. Watch out: subtracting a negative moves you right, not left, so 7 take away negative 2 equals 9, not 5.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Fractions with unlike denominators',
        explanation:
            'Fractions with different bottom numbers cannot be added or subtracted until the bottoms match. Find a common bottom, change each fraction to an equivalent fraction with that bottom, then add or subtract the tops. For example, to add 1/2 and 1/3, choose 6 as the common bottom. Change 1/2 to 3/6 and 1/3 to 2/6, then add the tops to get 5/6. Watch out: never add the bottoms together, because the size of each piece stays set by its bottom from start to finish.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Factors and multiples',
        explanation:
            'A factor divides a number evenly. A multiple is what you get when you multiply a number by a whole number. The greatest common factor is the biggest factor two numbers share, and the least common multiple is the smallest multiple they share. For 12 and 18, the factors of 12 are 1, 2, 3, 4, 6, and 12, and the factors of 18 are 1, 2, 3, 6, 9, and 18. The biggest shared factor is 6. The multiples of 12 run 12, 24, 36, and the multiples of 18 run 18, 36, so the least common multiple is 36.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Exponents and square roots',
        explanation:
            'An exponent tells how many times to multiply a number by itself, like 3 squared means 3 times 3. A square root undoes squaring: the square root of 25 is 5, because 5 times 5 is 25. Work through 2 cubed step by step: 2 times 2 is 4, and 4 times 2 is 8, so 2 cubed equals 8. Going the other way, the square root of 49 is 7 because 7 times 7 is 49. Watch out: an exponent counts how many copies are multiplied, so 3 squared is 9, never 6.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Fractions, decimals, and percents',
        explanation:
            'Fractions, decimals, and percents are three ways to write the same amount. To change a fraction to a decimal, divide the top by the bottom. To change a decimal to a percent, multiply by 100. Take 3/4 as a full example. Divide 3 by 4 to get 0.75, then multiply 0.75 by 100 to get 75 percent, so 3/4, 0.75, and 75 percent all name the same amount. Watch out: moving the decimal point the wrong way turns 0.75 into 7.5 percent, which is ten times too small.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Whole numbers to 1 billion',
        explanation:
            'Place value tells what each digit is worth, and each place is ten times the place to its right. Read big numbers in groups of three digits: billions, millions, thousands, then ones. Read 3,450,000 in groups: the first group says 3 million, the next group says 450 thousand, and the ones group is empty, so the number reads three million, four hundred fifty thousand. Watch out: the digit 4 in that number is worth 400,000, not 400, because of the group it sits in.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Comparing and ordering rational numbers',
        explanation:
            'Rational numbers include fractions, decimals, and integers. To compare them, write them all in the same form, usually decimals. On a number line, numbers further to the right are bigger. For example, change 2/5 to a decimal by dividing: 2 divided by 5 is 0.4. Now 0.35, 2/5, and 0.5 line up as 0.35, 0.4, and 0.5, so their order from smallest to biggest is clear. Watch out: a longer decimal is not always bigger, since 0.9 beats 0.75 even though 75 looks bigger than 9.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Numbers between two amounts',
        explanation:
            'To find a number between two amounts, look at the place values where they differ. A number with more decimal places can fit between two close numbers. For example, 0.45 sits between 0.4 and 0.5. Between 2.7 and 2.8, for instance, the number 2.75 fits because it is bigger than 2.7 and smaller than 2.8. Adding another decimal place finds still more room: 2.751 and 2.759 both fit between 2.75 and 2.76. Watch out: between two whole numbers like 5 and 6 there are also decimals, such as 5.5, not just nothing.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Rounding decimals',
        explanation:
            'Look at the digit just after the place you are rounding to. If it is 5 or more, round up. If it is 4 or less, round down. Round 3.76 to the nearest tenth. The tenths digit is 7 and the digit after it is 6, which is 5 or more, so round up to 3.8. Round 2.43 the same way and the digit after the tenths place is 3, so it rounds down to 2.4. Watch out: round in one step from the original number, not place by place.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying integers',
        explanation:
            'When you multiply integers, multiply the numbers first, then decide the sign. Same signs give a positive answer, different signs give a negative answer. Work 4 times negative 3 in two parts. First multiply the sizes: 4 times 3 is 12. The signs are different, so the answer is negative 12. Now try negative 2 times negative 5: the sizes give 10 and the signs match, so the answer is positive 10. Watch out: the sign decision comes after the multiplication, every single time.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Dividing integers',
        explanation:
            'When you divide integers, divide the numbers first, then decide the sign. Same signs give a positive answer, different signs give a negative answer, just like multiplication. Work negative 12 divided by 3 in two parts. First divide the sizes: 12 divided by 3 is 4. The signs are different, so the answer is negative 4. With negative 20 divided by negative 5, the sizes still give 4, but the signs match, so the answer is positive 4. Watch out: zero divided by any number is zero, but dividing by zero has no answer.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions',
        explanation:
            'To multiply fractions, multiply the tops together and the bottoms together. Simplify the answer if you can. Cancelling common factors before you multiply makes the numbers smaller. Try 2/3 times 3/4. Before multiplying, cancel the 3 on the bottom of the first fraction with the 3 on the top of the second, leaving 2/1 times 1/4 in effect, which gives 2/4, or 1/2. Multiplying straight across gives 6/12, which also simplifies to 1/2. Watch out: multiplying fractions never needs a common bottom.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Dividing fractions',
        explanation:
            'To divide by a fraction, flip the second fraction upside down and multiply instead. That flipped fraction is called the reciprocal. Try 1/2 divided by 1/4. Flip the second fraction to get 4/1, then multiply: 1/2 times 4/1 is 4/2, which equals 2. The answer makes sense in plain words too, because two quarter pieces fit inside one half. Watch out: flip only the second fraction, the one you are dividing by, and never flip the first one.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying and dividing decimals',
        explanation:
            'Multiply decimals like whole numbers, then put the decimal places back in the answer. To divide decimals, move the decimal point in the divisor until it is whole, move the dividend the same way, then divide as usual. For 1.2 times 3, multiply 12 by 3 to get 36, then place one decimal place back, giving 3.6. For 4.5 divided by 0.5, move both decimal points one place to change the question into 45 divided by 5, which is 9. Watch out: in division both numbers must move the same number of places.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Percent increase and decrease',
        explanation:
            'A percent increase means the amount goes up by a percent of the starting amount. Work out the percent, then add it on. A percent decrease works the same way, but you subtract it. Suppose a jacket costs 80 dollars and the price drops by 25 percent. First find 25 percent of 80, which is 20, then subtract: 80 take away 20 is 60, so the sale price is 60 dollars. An increase works in mirror image: find the percent of the start, then add it on instead.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Common equivalents',
        explanation:
            'Some fractions, decimals, and percents are worth knowing by heart: 1/2 is 0.5 and 50 percent, 1/4 is 0.25 and 25 percent, and 3/4 is 0.75 and 75 percent. Knowing these makes many questions faster. Add 1/5 to the family: it equals 0.2 and 20 percent, and doubling it gives 2/5, which is 0.4 and 40 percent. These anchors pay off in questions like 50 percent of 30: since 50 percent is one half, the answer is half of 30, which is 15. Watch out: 1/4 is 25 percent, not 40 percent, even though the 4 tempts you.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Order of operations',
        explanation:
            'When a question has more than one operation, do them in order: brackets first, then exponents, then multiply and divide from left to right, then add and subtract from left to right. The order is sometimes called BEDMAS. Compare two close questions. In 2 + 3 × 4, multiply first: 3 × 4 is 12, then add 2 to get 14. In (2 + 3) × 4, the brackets come first: 2 + 3 is 5, then 5 × 4 is 20. Watch out: multiply and divide are worked left to right, so neither one jumps ahead of the other.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equations with x on both sides',
        explanation:
            'When x appears on both sides, collect the x terms on one side first. Subtract the smaller x term from both sides. Then solve the one step equation that is left. Solve 5x + 2 = 3x + 10. Subtract 3x from both sides to get 2x + 2 = 10, then subtract 2 from both sides to get 2x = 8, then divide both sides by 2 to get x = 4. Check it: 5 times 4 plus 2 is 22, and 3 times 4 plus 10 is also 22, so the answer balances.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Proportional relationships',
        explanation:
            'Two amounts are proportional if they grow in the same ratio, like a recipe that doubles. If you multiply one amount, the other multiplies by the same factor. A proportional relationship can be written as an equation like y equals 3x. A muffin recipe uses 2 cups of flour for 12 muffins. Doubling the batch to 24 muffins doubles the flour to 4 cups, and halving it to 6 muffins halves the flour to 1 cup. The unit rate hiding inside is 6 muffins for each cup of flour, and it stays the same at every batch size.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Evaluating expressions',
        explanation:
            'To evaluate an expression, replace each letter with its value, then work out the answer. Follow the order of operations: brackets first, then exponents, then multiply and divide, then add and subtract. Evaluate 3x + 4 when x = 5. Replace x with 5 to get 3 times 5 plus 4, multiply first to get 15 plus 4, and finish with 19. Watch out: 3x means 3 times x, so the multiplication is part of the expression even though no sign is written. Always substitute before you calculate anything.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Combining like terms',
        explanation:
            'Like terms have the same letter with the same exponent, like 3x and 5x. Add or subtract the numbers in front and keep the letter. Terms with different letters cannot be combined. Simplify 3x + 5x + 2y. The x terms combine: 3 plus 5 gives 8, so they become 8x. The 2y has no partner, so it stays as it is, and the answer is 8x + 2y. Watch out: 3x and 3y look alike but cannot combine, because the letters name different things.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Inequalities',
        explanation:
            'An inequality compares two amounts using signs like greater than or less than. The open end of the sign always points to the bigger side. You can solve it like an equation, doing the same thing to both sides. If you multiply or divide both sides by a negative number, the sign flips. Solve x + 3 > 7 by subtracting 3 from both sides, giving x > 4. The number 5 works because 5 + 3 is 8, which is greater than 7, while 4 itself fails because it only reaches 7. Watch out: with negative 2x < 6, dividing by negative 2 flips the sign, giving x > negative 3.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Patterns with integers',
        explanation:
            'Patterns with integers can go down as well as up, and can use negative numbers. Find the change from one term to the next and write the rule. Use the rule to find any term in the pattern. Look at 10, 7, 4, 1. Each term drops by 3, so the next term is 1 take away 3, which is negative 2, and the term after that is negative 5. To jump ahead, count the steps: the fifth term is four steps from the first, so it is 10 take away 12, which is negative 2, matching the list.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.data,
        topic: 'Reading a circle graph',
        explanation:
            'A circle graph shows parts of a whole as slices of a circle. Each slice is labelled with a percent, and all the slices add to 100 percent. To find an amount, work out that percent of the total. Suppose 200 students were surveyed and the sports slice shows 25 percent. Find 25 percent of 200: one quarter of 200 is 50, so 50 students chose sports. Watch out: the percent is always taken from the total surveyed, not from another slice, and the slices must add to 100 percent before you trust any of them.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.data,
        topic: 'Independent events',
        explanation:
            'Independent events do not affect each other, like flipping two coins. To find the chance of both happening, multiply the probabilities together. Flip a coin and roll a standard die. The chance of heads is 1/2 and the chance of rolling a 6 is 1/6, and the coin cannot change what the die does. Multiply to find the chance of both: 1/2 times 1/6 is 1/12. Watch out: multiply for both happening in a row, and never add the two chances together.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.data,
        topic: 'Mean, median, and mode changes',
        explanation:
            'Adding a number to a set changes the mean, median, and mode in different ways. A very big or very small new number pulls the mean toward it, but the median only moves if the middle of the order changes. Start with 2, 4, and 6. The mean is 12 divided by 3, which is 4, and the median is also 4. Now add 20. The new mean is 32 divided by 4, which is 8, a big jump, while the new median is the average of 4 and 6, which is 5, a small move. That contrast is the whole lesson.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.data,
        topic: 'Dependent events',
        explanation:
            'Dependent events affect each other, like drawing two cards without putting the first one back. After the first event, the total number of outcomes changes. Multiply the chance of the first event by the chance of the second event with the new total. A bag holds 3 red marbles and 2 blue marbles. The chance of red on the first draw is 3/5. Keep that marble out, and the chance of red again is 2/4, because only 2 red marbles and 4 marbles in total remain. Multiply for both draws: 3/5 times 2/4 is 6/20, which simplifies to 3/10.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Area of a circle',
        explanation:
            'The area of a circle is pi times the radius squared. Pi is about 3.14. Square the radius first, then multiply by pi. Work an example with radius 3, using pi as 3.14. Square the radius first: 3 times 3 is 9. Then multiply by pi: 9 times 3.14 is 28.26, so the area is 28.26 square units. Watch out: square the radius before multiplying by pi, and never use the diameter in place of the radius, because that mistake makes the answer four times too big.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume of a cylinder',
        explanation:
            'A cylinder is a solid with two circle ends. Its volume is the area of the circle base times the height. Work out pi times the radius squared, then multiply by the height. Take a cylinder with radius 2 and height 5, using pi as 3.14. The base area is 3.14 times 2 squared, which is 3.14 times 4, giving 12.56. Multiply by the height: 12.56 times 5 is 62.8, so the volume is 62.8 cubic units. Watch out: the height measures the straight side, not a slanted edge.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Scale and dilations',
        explanation:
            'A scale tells how a drawing compares to the real thing, like 1 centimetre stands for 2 metres. A dilation makes a shape bigger or smaller by a scale factor. Multiply every length by the scale factor to get the new size. On a map with a scale of 1 centimetre for 2 metres, a road drawn 6 centimetres long is really 6 times 2, which is 12 metres long. For a dilation with scale factor 2, a side of 5 centimetres becomes 10 centimetres. Watch out: a scale factor below 1 shrinks a shape instead of growing it.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference of a circle',
        explanation:
            'The circumference is the distance around a circle. It is pi times the diameter, or 2 times pi times the radius. Pi is about 3.14. Take a circle with diameter 10, using pi as 3.14. Multiply: 3.14 times 10 is 31.4, so the circumference is 31.4 units. The same circle has radius 5, and the other formula agrees: 2 times 3.14 times 5 is also 31.4. Watch out: use the diameter with pi alone, or the radius with 2 times pi, and never mix the two.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Surface area of a cylinder',
        explanation:
            'A cylinder has two circle ends and a curved side that unrolls into a rectangle. Add the areas of the two circles to the area of the rectangle. The rectangle is as wide as the circumference and as tall as the cylinder. Work a can with radius 3 and height 4, using pi as 3.14. Each circle end has area 3.14 times 9, which is 28.26, so the two ends give 56.52. The curved side unrolls to a rectangle 18.84 wide and 4 tall, giving 75.36. Add the parts: 56.52 plus 75.36 is 131.88 square units.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume and capacity',
        explanation:
            'Volume is the space inside a solid, measured in cubic units. Capacity is how much a container can hold, usually in litres or millilitres. One cubic centimetre holds one millilitre. A juice box holding 500 millilitres takes up 500 cubic centimetres of space, and since 1000 millilitres make 1 litre, it holds half a litre. A 2 litre bottle holds 2000 millilitres and matches 2000 cubic centimetres. Watch out: capacity questions often switch units mid question, so convert everything to one unit before comparing or calculating.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Transformations on a coordinate grid',
        explanation:
            'Transformations move shapes on a coordinate grid. A translation adds the same amount to every x and y. A reflection flips the shape across an axis, which changes the sign of one coordinate. A rotation turns the shape around the origin. Move the point (2, 3) right 3 and up 1 and it lands at (5, 4), and every point of the shape moves in exactly the same way. Reflect that shape across the x axis instead and the point (2, 3) lands where x is still 2 and y is negative 3. Watch out: a reflection changes position, never size.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Exchange rates',
        explanation:
            'An exchange rate tells how much one currency is worth in another. To change money, multiply the amount by the exchange rate. To go the other way, divide by the rate. Suppose the rate is 1.5, meaning each dollar converts to 1.5 units of the other currency. Then 20 dollars becomes 20 times 1.5, which is 30 units. To change 30 units back, divide by 1.5 to return to 20 dollars. Watch out: multiplying when you should divide gives an answer on the wrong side of the starting amount.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest on savings and loans',
        explanation:
            'Interest is money earned on savings or paid on a loan. Simple interest is principal times rate times time. A loan costs more than you borrow because the interest is added on top. Borrow or save 500 dollars at 4 percent simple interest for 2 years. The interest is 500 times 0.04 times 2, which is 40 dollars. A savings account would grow to 540 dollars, while a loan of the same size would cost 540 dollars in total to repay. Watch out: the rate must be written as a decimal, so 4 percent becomes 0.04.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Exchange rates, Canadian to US',
        explanation:
            'To change Canadian dollars to US dollars, multiply by the exchange rate. If one Canadian dollar is worth 0.75 US dollars, then 100 Canadian dollars is worth 75 US dollars. Going back the other way, 75 US dollars divided by 0.75 gives 100 Canadian dollars again, so the two directions undo each other. Watch out: since each Canadian dollar is worth less than a US dollar here, the US amount should come out smaller, and if your answer grows instead, you used the rate in the wrong direction.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Budgets for savings goals',
        explanation:
            'A savings budget plans how much to set aside each week or month. Divide your goal by the number of weeks you have. If the weekly amount is too big, give yourself more time or lower the goal. Suppose you want to save 240 dollars in 12 weeks. Divide 240 by 12 to get 20, so setting aside 20 dollars each week reaches the goal exactly on time. If 20 dollars a week is too much, stretching the plan to 24 weeks halves the weekly amount to 10 dollars. Watch out: count the weeks honestly, including weeks with other expenses.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Comparing loan rates',
        explanation:
            'Loans charge different interest rates. To compare them, work out the total interest each loan would cost over the same time. The loan with the lower total cost is the better deal, even if the monthly payments look similar. Borrow 1,000 dollars for one year at 5 percent and the simple interest is 50 dollars. The same loan at 8 percent costs 80 dollars in interest, so the first loan is cheaper by 30 dollars over the year. Watch out: a loan with a lower rate but a much longer term can still cost more in total interest.',
      ),
      const Lesson(
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying 4 digit numbers',
        explanation:
            'A 4 digit multiplication works the same way as a 3 digit one, with one more part. Multiply by the ones, then the tens, then the hundreds, and add the three parts together. Line every part up by place value so the ones sit under the ones and the tens under the tens. Try 2,340 times 12 by splitting the 12. Multiply 2,340 by 2 to get 4,680, then multiply 2,340 by 10 to get 23,400, then add the parts: 4,680 plus 23,400 is 28,080. Watch out: a part that belongs in the tens must start one place to the left, or the total collapses.',
      ),
    ];
