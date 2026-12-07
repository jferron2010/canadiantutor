// Lessons for Grade 8 topics. Plain explanations in words a
// grade 8 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade8Lessons => [
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        explanation:
            'Multiply or divide the numbers as if there were no signs, then decide the sign. If the two signs are the same, the answer is positive. If the signs are different, the answer is negative.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Fraction operations review',
        explanation:
            'Adding and subtracting fractions need a common bottom first. Multiplying fractions means multiplying the tops and the bottoms. To divide by a fraction, flip the second fraction and multiply. Always simplify the answer.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        explanation:
            'A percent is a part out of 100. Percent change compares the change to the starting amount: divide the change by the start, then multiply by 100. A positive result is an increase and a negative result is a decrease.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Rates ratios and proportions',
        explanation:
            'A ratio compares two amounts. A rate compares amounts in different units, like kilometres and hours. A unit rate has 1 as its second amount, found by dividing. In a proportion, two ratios are equal, and cross multiplying helps find a missing value.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Exponents and square roots',
        explanation:
            'An exponent tells how many times a number is multiplied by itself. Squaring uses the number twice and cubing uses it three times. A square root undoes squaring: the square root of 144 is 12 because 12 times 12 is 144.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        explanation:
            'Scientific notation writes a big or small number as a coefficient between 1 and 10 multiplied by a power of ten. The power tells how many places the decimal point moves when you write the number in standard form.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        explanation:
            'To solve an equation, undo the operations in reverse order. First undo any adding or subtracting, then undo any multiplying or dividing. Whatever you do to one side, do the same to the other side.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving simple inequalities',
        explanation:
            'An inequality compares amounts with a less than or greater than sign. Solve it like an equation to find the boundary value. The boundary itself does not count for a strict inequality, and any number on the correct side of the boundary makes the statement true.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Slope from two points',
        explanation:
            'Slope measures how steep a line is. It is the change in y divided by the change in x between two points. A positive slope rises to the right, a negative slope falls, and a bigger slope means a steeper line.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        explanation:
            'In a linear table, y grows by the same amount each time x grows by 1. That growth is the multiplier of x. The value of y when x is 0 is the starting value, and together they give the equation.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Coding and patterns',
        explanation:
            'A loop repeats a step a set number of times. If each loop adds the same amount, the total added is that amount times the number of loops. If each loop multiplies, the result grows by a power. Number patterns work the same way term by term.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        explanation:
            'The mean is the total of the values divided by how many there are. The median is the middle value when the data is in order. The mode is the value that appears most often, and the range is the greatest value minus the least value.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Probability of independent and dependent events',
        explanation:
            'For two events in a row, multiply their probabilities. Events are independent when the first does not change the second, like drawing a marble and putting it back. Events are dependent when the first changes what is left, like keeping the marble.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Reading scatter plots',
        explanation:
            'A scatter plot shows pairs of values as points. The first number of a pair goes across and the second goes up. Reading a scatter plot means matching pairs, counting points that meet a condition, and spotting whether the points climb, fall, or spread out.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Circle graphs',
        explanation:
            'A circle graph shows parts of a whole as sectors of a circle. Each sector percent can be turned into a count by taking that percent of the total, or into an angle by taking that percent of 360 degrees.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        explanation:
            'In a right triangle, the square of the hypotenuse equals the sum of the squares of the two legs. To find the hypotenuse, add the squares and take the square root. To find a leg, subtract the squares and take the square root.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        explanation:
            'The area of a circle is pi times the radius squared. Square the radius first, then multiply by pi, using 3.14 in this app. If you are given the diameter, halve it first to get the radius.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        explanation:
            'The volume of a prism or cylinder is the area of its base times its height. The surface area is the total area of all its faces. For a cylinder, the curved side unrolls into a rectangle whose length is the circumference of the circle.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Transformations and congruence',
        explanation:
            'A translation slides a shape, a reflection flips it, and a rotation turns it. These three keep the size and shape the same, so the image is congruent to the original. A dilation changes the size, so the image is not congruent.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Angle theorems with parallel lines',
        explanation:
            'When parallel lines are cut by a transversal, corresponding angles are equal and alternate interior angles are equal. Co interior angles on the same side add to 180 degrees. Vertically opposite angles are always equal.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        explanation:
            'Simple interest is earned only on the starting amount, called the principal. It is worked out with I equals P times r times t, where r is the yearly rate as a decimal and t is the time in years.',
      ),
      const Lesson(
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        explanation:
            'A unit price is the cost for one unit, found by dividing the total price by the count. Unit prices let you compare pack sizes fairly. In Ontario, HST adds 13 percent to most prices, so the total is the price plus 13 percent of the price.',
      ),
    ];
