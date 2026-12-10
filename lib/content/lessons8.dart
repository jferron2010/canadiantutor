// Lessons for Grade 8 topics. Plain explanations in words a
// grade 8 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade8Lessons => [
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        explanation:
            'Multiply or divide the numbers as if there were no signs, then decide the sign. If the two signs are the same, the answer is positive. If the signs are different, the answer is negative. Work negative 6 times 4 in two steps: 6 times 4 is 24, and the signs differ, so the answer is negative 24. Now divide that answer back: negative 24 divided by negative 6 gives positive 4, because the signs match. Watch out: decide the sign from the pair of signs in front of you, not from the size of the numbers.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Fraction operations review',
        explanation:
            'Adding and subtracting fractions need a common bottom first. Multiplying fractions means multiplying the tops and the bottoms. To divide by a fraction, flip the second fraction and multiply. Always simplify the answer. Run one of each. Adding: 1/2 plus 1/4 needs bottoms of 4, giving 2/4 plus 1/4, which is 3/4. Multiplying: 2/3 times 3/5 gives 6/15, which simplifies to 2/5. Dividing: 1/2 divided by 1/4 means flip and multiply, giving 2. Watch out: only adding and subtracting need common bottoms; multiplying and dividing never do.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        explanation:
            'A percent is a part out of 100. Percent change compares the change to the starting amount: divide the change by the start, then multiply by 100. A positive result is an increase and a negative result is a decrease. A price rises from 40 dollars to 50 dollars. The change is 10 dollars, and 10 divided by the starting 40 is 0.25, so the percent change is a 25 percent increase. Watch out: always divide by the starting amount, even when the ending amount is the rounder number sitting in front of you.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Rates ratios and proportions',
        explanation:
            'A ratio compares two amounts. A rate compares amounts in different units, like kilometres and hours. A unit rate has 1 as its second amount, found by dividing. In a proportion, two ratios are equal, and cross multiplying helps find a missing value. A car travels 150 kilometres in 3 hours. Divide 150 by 3 to get a unit rate of 50 kilometres per hour. For a proportion, 2/3 equals x/12: cross multiply to get 3x = 24, so x is 8. Watch out: a unit rate must name both units, because 50 alone says nothing about speed.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Exponents and square roots',
        explanation:
            'An exponent tells how many times a number is multiplied by itself. Squaring uses the number twice and cubing uses it three times. A square root undoes squaring: the square root of 144 is 12 because 12 times 12 is 144. Build 2 to the fifth power by multiplying step by step: 2, 4, 8, 16, 32, so the answer is 32 after five copies of 2. Cubing 3 gives 27, from 3 times 3 times 3. For roots, the square root of 81 is 9 because 9 times 9 is 81. Watch out: 2 to the fifth is not 2 times 5.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        explanation:
            'Scientific notation writes a big or small number as a coefficient between 1 and 10 multiplied by a power of ten. The power tells how many places the decimal point moves when you write the number in standard form. Write 4,500,000 in scientific notation. Move the decimal point 6 places to sit after the 4, giving 4.5, so the number is 4.5 times 10 to the sixth power. A tiny number works in reverse: 0.003 is 3 times 10 to the negative third power. Watch out: the coefficient must land between 1 and 10, no exceptions.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        explanation:
            'To solve an equation, undo the operations in reverse order. First undo any adding or subtracting, then undo any multiplying or dividing. Whatever you do to one side, do the same to the other side. Solve 3x + 5 = 20. Subtract 5 from both sides to get 3x = 15, then divide both sides by 3 to get x = 5. Check by substituting back: 3 times 5 plus 5 is 20, which matches the original equation exactly. Watch out: undo the adding before the multiplying, because operations are peeled off in reverse order.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving simple inequalities',
        explanation:
            'An inequality compares amounts with a less than or greater than sign. Solve it like an equation to find the boundary value. The boundary itself does not count for a strict inequality, and any number on the correct side of the boundary makes the statement true. Solve 2x + 1 < 9. Subtract 1 from both sides to get 2x < 8, then divide by 2 to get x < 4. Test x = 3: 2 times 3 plus 1 is 7, which is indeed less than 9, while the boundary value 4 gives exactly 9 and fails. Watch out: multiplying or dividing by a negative flips the sign.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Slope from two points',
        explanation:
            'Slope measures how steep a line is. It is the change in y divided by the change in x between two points. A positive slope rises to the right, a negative slope falls, and a bigger slope means a steeper line. Use the points (1, 2) and (3, 6). The change in y is 6 take away 2, which is 4, and the change in x is 3 take away 1, which is 2. Divide: 4 divided by 2 gives a slope of 2. Watch out: subtract the coordinates in the same order top and bottom, or the sign of the slope comes out wrong.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        explanation:
            'In a linear table, y grows by the same amount each time x grows by 1. That growth is the multiplier of x. The value of y when x is 0 is the starting value, and together they give the equation. A table shows y = 3 when x = 0, y = 5 when x = 1, and y = 7 when x = 2. Each step adds 2 to y, so the multiplier is 2, and the starting value at x = 0 is 3, giving y = 2x + 3. Check the last row: 2 times 2 plus 3 is 7, which matches.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Coding and patterns',
        explanation:
            'A loop repeats a step a set number of times. If each loop adds the same amount, the total added is that amount times the number of loops. If each loop multiplies, the result grows by a power. Number patterns work the same way term by term. Imagine a loop that runs 6 times and adds 4 on every pass. The total added is 6 times 4, which is 24, no matter what the loop is counting. A multiplying loop behaves very differently: starting at 3 and doubling three times runs 3, 6, 12, 24, reaching the same 24 by growth instead of steady steps. Naming which kind you face is the first move.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        explanation:
            'The mean is the total of the values divided by how many there are. The median is the middle value when the data is in order. The mode is the value that appears most often, and the range is the greatest value minus the least value. Take the data set 3, 5, 5, 7, 10. The total is 30 and there are 5 values, so the mean is 30 divided by 5, which is 6. The middle value is 5, so the median is 5, the mode is also 5, and the range is 10 take away 3, which is 7. Watch out: order the data before hunting for the median.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Probability of independent and dependent events',
        explanation:
            'For two events in a row, multiply their probabilities. Events are independent when the first does not change the second, like drawing a marble and putting it back. Events are dependent when the first changes what is left, like keeping the marble. A bag holds 2 red marbles and 3 blue marbles. Draw red and put it back, and the chance of red stays 2/5 on the second draw, so red twice has chance 2/5 times 2/5. Keep the first marble instead, and the second draw has only 1 red marble left out of 4, so the chance becomes 2/5 times 1/4. That single difference is the whole distinction.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Reading scatter plots',
        explanation:
            'A scatter plot shows pairs of values as points. The first number of a pair goes across and the second goes up. Reading a scatter plot means matching pairs, counting points that meet a condition, and spotting whether the points climb, fall, or spread out. Read the point (3, 80) as one pair: 3 hours of practice paired with a score of 80. A second point at (1, 55) pairs 1 hour with a score of 55, and together the points climbing to the right suggest more practice goes with higher scores. Watch out: each point is one person or one trial, never two separate readings.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Circle graphs',
        explanation:
            'A circle graph shows parts of a whole as sectors of a circle. Each sector percent can be turned into a count by taking that percent of the total, or into an angle by taking that percent of 360 degrees. Suppose 300 students were surveyed and one slice shows 20 percent. The count is 20 percent of 300, which is 60 students. The angle is 20 percent of 360 degrees, which is 72 degrees, wide enough to draw and measure with a protractor. Watch out: percent, count, and angle are three views of the same slice, so all three must agree.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        explanation:
            'In a right triangle, the square of the hypotenuse equals the sum of the squares of the two legs. To find the hypotenuse, add the squares and take the square root. To find a leg, subtract the squares and take the square root. Use legs of 6 and 8. Square each one: 36 and 64. Add them to get 100, then take the square root to get a hypotenuse of 10. To find a leg instead, subtract: with hypotenuse 10 and one leg 6, the other leg squared is 100 take away 36, which is 64, so the leg is 8. Watch out: the hypotenuse is always the side opposite the right angle.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        explanation:
            'The area of a circle is pi times the radius squared. Square the radius first, then multiply by pi, using 3.14 in this app. If you are given the diameter, halve it first to get the radius. Take a circle with diameter 10, using pi as 3.14. Halve the diameter to get a radius of 5, square it to get 25, then multiply by 3.14 to get an area of 78.5 square units. Watch out: squaring the diameter instead of the radius would give an answer four times too big, the most common circle error of all.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        explanation:
            'The volume of a prism or cylinder is the area of its base times its height. The surface area is the total area of all its faces. For a cylinder, the curved side unrolls into a rectangle whose length is the circumference of the circle. Take a box 4 long, 3 wide, and 2 high. Its base area is 12, so its volume is 12 times 2, which is 24 cubic units. Its surface area adds the face pairs: 2 times (12 + 8 + 6), which is 52 square units. Watch out: volume fills and uses cubic units, while surface area wraps and uses square units.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Transformations and congruence',
        explanation:
            'A translation slides a shape, a reflection flips it, and a rotation turns it. These three keep the size and shape the same, so the image is congruent to the original. A dilation changes the size, so the image is not congruent. Slide a triangle 5 units right and every side and angle stays exactly as it was, so the moved triangle is congruent to the start. Dilate the same triangle by a scale factor of 2 instead and a side of 3 becomes 6, so the image is bigger and no longer congruent. Watch out: size change is the one move that breaks congruence.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Angle theorems with parallel lines',
        explanation:
            'When parallel lines are cut by a transversal, corresponding angles are equal and alternate interior angles are equal. Co interior angles on the same side add to 180 degrees. Vertically opposite angles are always equal. Suppose a corresponding angle measures 70 degrees. Its alternate interior partner also measures 70 degrees, and the vertically opposite angle at the same corner measures 70 degrees too. The co interior angle on the same side measures 110 degrees, because 70 plus 110 makes 180. Watch out: co interior angles are the odd pair out; they add to 180 instead of matching.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        explanation:
            'Simple interest is earned only on the starting amount, called the principal. It is worked out with I equals P times r times t, where r is the yearly rate as a decimal and t is the time in years. Invest 1,000 dollars at 3 percent for 4 years. Change the rate to a decimal, 0.03, then multiply: 1,000 times 0.03 times 4 is 120, so the interest earned is 120 dollars. Watch out: the time must be in years to match a yearly rate, so 6 months enters the formula as 0.5, not as 6.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        explanation:
            'A unit price is the cost for one unit, found by dividing the total price by the count. Unit prices let you compare pack sizes fairly. In Ontario, HST adds 13 percent to most prices, so the total is the price plus 13 percent of the price. Compare two snack packs. Six bars for 3 dollars cost 3 divided by 6, which is 0.50 dollars per bar, while four bars for 2.40 dollars cost 0.60 dollars per bar, so the bigger pack wins. Add tax to a 20 dollar item: 13 percent of 20 is 2.60, so the till total is 22.60 dollars.',
      ),
    ];
