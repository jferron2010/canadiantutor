// Lessons for Grade 9 topics, MTH1W. Plain explanations in
// words a grade 9 student can follow, with an exam readiness
// flavour. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade9Lessons => [
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Exponent laws',
        explanation:
            'When multiplying powers with the same base, add the exponents. When dividing, subtract them. A power raised to a power means multiply the exponents. A zero exponent gives 1, and a negative exponent gives the reciprocal of the positive power. Multiply 2 cubed by 2 squared. Count the factors: three copies of 2 times two more copies makes five copies, so the answer is 2 to the fifth power, which is 32. Watch out: a negative exponent flips the power into a fraction, so 2 to the negative first power is 1/2, not negative 2.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Rational numbers',
        explanation:
            'Rational numbers are numbers that can be written as a fraction, including integers, terminating decimals, and repeating decimals. To add, subtract, multiply, or divide them, write them all in the same form first, then follow the sign rules for integers. Add 1/2 and negative 3/4 by using a common bottom of 4: 2/4 plus negative 3/4 gives negative 1/4. Multiply negative 2/3 by 3/4 and the sign rules give a negative answer: the sizes multiply to 6/12, so the result is negative 1/2 after simplifying. Watch out: convert mixed forms to one form before choosing an operation.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Percent and proportional reasoning',
        explanation:
            'Percent problems all rest on one idea: a percent is a part out of 100. To find a percent of a number, multiply by the decimal form. To find what percent one number is of another, divide and multiply by 100. Proportional situations, like map scales, grow both amounts by the same factor. Find 15 percent of 80 by multiplying 0.15 by 80, giving 12. To find what percent 30 is of 120, divide 30 by 120 to get 0.25, then multiply by 100 to get 25 percent. Watch out: the whole amount always sits under the part in the division, never the other way around.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Solving linear equations',
        explanation:
            'A linear equation can be solved by keeping it balanced. Collect the unknown terms on one side, then undo the constant, then undo the coefficient. With brackets, expand first. Always check by substituting the answer back into the original equation. Solve 2(x + 3) = 16. Expand the bracket first: 2x + 6 = 16. Subtract 6 from both sides to get 2x = 10, then divide by 2 to get x = 5. Check in the original: 2 times (5 + 3) is 2 times 8, which is 16, exactly right. Watch out: the outside factor multiplies every term inside the bracket.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Solving linear inequalities',
        explanation:
            'An inequality has many solutions, not one. Solve it like an equation to find the boundary value. For a strict inequality the boundary itself is not a solution, and every whole number on the correct side of the boundary works. Solve 3x > 12 by dividing both sides by 3, giving x > 4. The value 5 works because 3 times 5 is 15, which is greater than 12, while 4 only reaches 12 and fails. Watch out: dividing negative 2x < 10 by negative 2 flips the sign, giving x > negative 5, and forgetting that flip is the classic error.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Rearranging formulas',
        explanation:
            'Rearranging a formula means getting one variable alone. Undo the operations around it in reverse order, doing the same thing to both sides. Once the formula is rearranged, substitute the known values and compute. Rearrange the perimeter formula P = 2l + 2w to solve for w. Subtract 2l from both sides, then divide everything by 2, giving w as P take away 2l, all divided by 2. Test it with P = 30 and l = 9: w is (30 take away 18) divided by 2, which is 6, and the perimeter checks: 18 plus 12 is 30.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Linear relations slope and intercepts',
        explanation:
            'A linear relation has the form y equals m x plus b. The slope m is the change in y over the change in x, and b is the value of y when x is 0, called the y intercept. Two points are enough to find both. Use the points (0, 3) and (2, 7). The slope is the change in y, 4, divided by the change in x, 2, giving 2. The intercept is 3, the y value where x is 0, so the equation is y = 2x + 3. Check the second point: 2 times 2 plus 3 is 7, which matches the point exactly.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Parallel and perpendicular slopes',
        explanation:
            'Parallel lines never meet and have equal slopes. Perpendicular lines meet at a right angle, and their slopes multiply to give negative 1, so each one is the negative reciprocal of the other. A line with slope 2 has parallels with slope 2 as well, at every height. A line perpendicular to it has slope negative 1/2, and the test confirms it: 2 times negative 1/2 is negative 1. Watch out: perpendicular means flip the fraction and change the sign; doing only one of those two moves gives a wrong slope.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Systems of two equations',
        explanation:
            'A system of two equations asks for values that satisfy both at once. In elimination, scale the equations so one unknown cancels when they are added or subtracted. Solve for the first unknown, then substitute back to find the second. Solve x + y = 10 together with x take away y = 2. Add the two equations and the y terms cancel, leaving 2x = 12, so x = 6. Substitute back into the first equation: 6 + y = 10, so y = 4. Check both: 6 + 4 is 10 and 6 take away 4 is 2, so the pair satisfies the whole system.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Expanding and factoring expressions',
        explanation:
            'Expanding means multiplying out brackets: the factor outside multiplies every term inside. Factoring is the reverse: find the greatest common factor of all the terms and move it outside a bracket. Expand 3(x + 4): the 3 multiplies both terms, giving 3x + 12. Now run it backwards on 6x + 9. The greatest common factor of 6x and 9 is 3, so factoring gives 3(2x + 3). Expand that answer and you return to 6x + 9, which proves the factoring. Watch out: the factor must divide every term, variables included.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Sampling and bias',
        explanation:
            'A sample is a part of a population used to learn about the whole. A sample is biased when it favours one part of the population, like surveying gym members about exercise. Random, systematic, and stratified samples are designed to be fair. Imagine asking only the basketball team what the school favourite sport is. Their answers would tilt toward basketball no matter how many players you asked, because the sample favours one group. A fairer plan picks 100 names at random from all 1,000 students, giving every group a chance to appear in proportion. Watch out: a bigger biased sample is still biased.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Single variable data measures',
        explanation:
            'The mean, median, and mode describe the centre of a data set, and the range describes its spread. Adding a value changes the mean: rebuild the total, add the new value, and divide by the new count. Take the data 4, 6, 6, 8, 11. The total is 35 over 5 values, so the mean is 7, the median is 6, the mode is 6, and the range is 7. Now add the value 13. The new total is 48 over 6 values, so the mean becomes 8, and the new median is the average of 6 and 8, which is 7.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Scatter plots and correlation',
        explanation:
            'A scatter plot shows how two variables move together. Points climbing to the right show a positive correlation, and points falling show a negative one. A line of best fit summarises the trend and can predict a y value for a given x value. Suppose a plot of study hours against test marks climbs to the right. That upward drift is a positive correlation, and a line of best fit drawn through the cloud might predict a mark of about 70 for a student who studied 4 hours. Watch out: the prediction is an estimate from the trend, and correlation alone never proves that studying caused the marks.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        explanation:
            'In a right triangle, the square of the hypotenuse equals the sum of the squares of the legs. The same idea extends to 3D: the longest line inside a rectangular box is found by squaring all three edges, adding them, and taking the square root. Take a box with edges 3, 4, and 12. Square all three edges: 9, 16, and 144. Add them to get 169, then take the square root to get 13, so the longest line inside the box measures 13 units. Watch out: use all three edges for a space diagonal; using only two gives a shorter face diagonal instead.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Volume and surface area',
        explanation:
            'Prisms and cylinders have volume equal to base area times height. A cone or pyramid holds one third of the matching prism or cylinder. A sphere has volume four thirds pi r cubed and surface area four pi r squared, using 3.14 for pi in this app. Take a cylinder with radius 3 and height 5, using pi as 3.14. Its base area is 28.26, so its volume is 28.26 times 5, which is 141.3 cubic units. A cone with the same base and height holds exactly one third of that, which is 47.1 cubic units. Watch out: the one third factor belongs to cones and pyramids only.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Angle properties',
        explanation:
            'Angles in a triangle add to 180 degrees, and an exterior angle equals the sum of the two opposite interior angles. In an isosceles triangle the base angles are equal. Interior angles of a polygon sum to (sides minus 2) times 180, and exterior angles always sum to 360. In a triangle with angles of 50 and 60 degrees, the third angle is 180 take away 110, which is 70 degrees. The exterior angle at that corner equals 50 plus 60, which is 110 degrees, and it agrees with the straight line check: 180 take away 70 is also 110. Watch out: the exterior angle uses the two far interior angles, never the neighbour.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Properties of triangles and quadrilaterals',
        explanation:
            'Shapes are named by their properties. Triangles are equilateral, isosceles, or scalene by their sides. Quadrilaterals are classified by parallel sides, equal sides, and right angles, and their interior angles always add to 360 degrees. Classify a triangle with sides 5, 5, and 8. Two sides match, so it is isosceles, whatever its angles turn out to be. A quadrilateral with both pairs of opposite sides parallel is a parallelogram, and a square goes further, adding equal sides and right angles. Watch out: classify by measured properties, not by how a shape happens to be drawn.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Simple and compound interest',
        explanation:
            'Simple interest pays only on the principal, using I equals P times r times t. Compound interest pays on the growing amount, so each year the whole balance is multiplied by 1 plus the rate. Over time, compounding grows money faster. Put 1,000 dollars at 10 percent for 2 years. Simple interest adds 100 dollars each year, reaching 1,200 dollars. Compound interest grows faster: after year one the balance is 1,100 dollars, and year two pays 10 percent of 1,100, which is 110, reaching 1,210 dollars. That extra 10 dollars is interest earned on interest, and the gap widens every year.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent change and budgeting',
        explanation:
            'Appreciation raises a value by a percent of itself, and depreciation lowers it. A budget splits income into parts, often planned as percents of the total, and what is left after expenses is what can be saved. A bike worth 500 dollars depreciates by 10 percent in a year. Ten percent of 500 is 50, so the bike is then worth 450 dollars. On the budget side, a plan that saves 20 percent of a 2,000 dollar income sets aside 400 dollars, and the same percent still works if the income changes next month.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'EQAO style mixed review',
        explanation:
            'EQAO questions are short and direct, and they mix all the strands: number sense, algebra, data, geometry, and financial literacy. Read each question for exactly what it asks, show the numbers you use, and give the answer in the units named. Try a typical short question: find 20 percent of 45. Multiply 0.20 by 45 to get 9, state the answer plainly, and move on. The marks reward exactly that routine: read what is asked, show the numbers, compute carefully, and answer in the units named. Watch out: most lost marks come from answering a slightly different question than the one printed.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Exam readiness: linear relations',
        explanation:
            'Exam questions on linear relations ask for slope, intercepts, equations, and values from graphs, tables, points, and word descriptions. Find the slope first, then the intercept, then use the equation to answer whatever is asked. Work a standard question from the points (0, 1) and (2, 5). The slope is 4 divided by 2, which is 2, and the intercept is 1, so the equation is y = 2x + 1. Use it to find y when x = 4: 2 times 4 plus 1 is 9. Watch out: find the intercept from the equation, not by guessing from a rough graph.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Exam readiness: number sense',
        explanation:
            'Exam number sense questions combine exponent laws, rational number operations, percents, scientific notation, and order of operations. Work in a clear order, keep signs straight, and estimate first so you can spot an answer that cannot be right. Open with an estimate: 19 percent of 200 is close to 20 percent of 200, which is 40, and the exact answer is 38, safely near the estimate. Then work a law question cleanly: 2 cubed times 2 squared adds the exponents to give 2 to the fifth power, which is 32. Watch out: an answer far from its estimate is a signal to redo the question, not to hand it in.',
      ),
    ];
