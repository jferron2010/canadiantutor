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
            'When multiplying powers with the same base, add the exponents. When dividing, subtract them. A power raised to a power means multiply the exponents. A zero exponent gives 1, and a negative exponent gives the reciprocal of the positive power.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Rational numbers',
        explanation:
            'Rational numbers are numbers that can be written as a fraction, including integers, terminating decimals, and repeating decimals. To add, subtract, multiply, or divide them, write them all in the same form first, then follow the sign rules for integers.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Percent and proportional reasoning',
        explanation:
            'Percent problems all rest on one idea: a percent is a part out of 100. To find a percent of a number, multiply by the decimal form. To find what percent one number is of another, divide and multiply by 100. Proportional situations, like map scales, grow both amounts by the same factor.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Solving linear equations',
        explanation:
            'A linear equation can be solved by keeping it balanced. Collect the unknown terms on one side, then undo the constant, then undo the coefficient. With brackets, expand first. Always check by substituting the answer back into the original equation.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Solving linear inequalities',
        explanation:
            'An inequality has many solutions, not one. Solve it like an equation to find the boundary value. For a strict inequality the boundary itself is not a solution, and every whole number on the correct side of the boundary works.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Rearranging formulas',
        explanation:
            'Rearranging a formula means getting one variable alone. Undo the operations around it in reverse order, doing the same thing to both sides. Once the formula is rearranged, substitute the known values and compute.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Linear relations slope and intercepts',
        explanation:
            'A linear relation has the form y equals m x plus b. The slope m is the change in y over the change in x, and b is the value of y when x is 0, called the y intercept. Two points are enough to find both.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Parallel and perpendicular slopes',
        explanation:
            'Parallel lines never meet and have equal slopes. Perpendicular lines meet at a right angle, and their slopes multiply to give negative 1, so each one is the negative reciprocal of the other.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Systems of two equations',
        explanation:
            'A system of two equations asks for values that satisfy both at once. In elimination, scale the equations so one unknown cancels when they are added or subtracted. Solve for the first unknown, then substitute back to find the second.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Expanding and factoring expressions',
        explanation:
            'Expanding means multiplying out brackets: the factor outside multiplies every term inside. Factoring is the reverse: find the greatest common factor of all the terms and move it outside a bracket.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Sampling and bias',
        explanation:
            'A sample is a part of a population used to learn about the whole. A sample is biased when it favours one part of the population, like surveying gym members about exercise. Random, systematic, and stratified samples are designed to be fair.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Single variable data measures',
        explanation:
            'The mean, median, and mode describe the centre of a data set, and the range describes its spread. Adding a value changes the mean: rebuild the total, add the new value, and divide by the new count.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.data,
        topic: 'Scatter plots and correlation',
        explanation:
            'A scatter plot shows how two variables move together. Points climbing to the right show a positive correlation, and points falling show a negative one. A line of best fit summarises the trend and can predict a y value for a given x value.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem and 3D problems',
        explanation:
            'In a right triangle, the square of the hypotenuse equals the sum of the squares of the legs. The same idea extends to 3D: the longest line inside a rectangular box is found by squaring all three edges, adding them, and taking the square root.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Volume and surface area',
        explanation:
            'Prisms and cylinders have volume equal to base area times height. A cone or pyramid holds one third of the matching prism or cylinder. A sphere has volume four thirds pi r cubed and surface area four pi r squared, using 3.14 for pi in this app.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Angle properties',
        explanation:
            'Angles in a triangle add to 180 degrees, and an exterior angle equals the sum of the two opposite interior angles. In an isosceles triangle the base angles are equal. Interior angles of a polygon sum to (sides minus 2) times 180, and exterior angles always sum to 360.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.spatial,
        topic: 'Properties of triangles and quadrilaterals',
        explanation:
            'Shapes are named by their properties. Triangles are equilateral, isosceles, or scalene by their sides. Quadrilaterals are classified by parallel sides, equal sides, and right angles, and their interior angles always add to 360 degrees.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Simple and compound interest',
        explanation:
            'Simple interest pays only on the principal, using I equals P times r times t. Compound interest pays on the growing amount, so each year the whole balance is multiplied by 1 plus the rate. Over time, compounding grows money faster.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.financial,
        topic: 'Percent change and budgeting',
        explanation:
            'Appreciation raises a value by a percent of itself, and depreciation lowers it. A budget splits income into parts, often planned as percents of the total, and what is left after expenses is what can be saved.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'EQAO style mixed review',
        explanation:
            'EQAO questions are short and direct, and they mix all the strands: number sense, algebra, data, geometry, and financial literacy. Read each question for exactly what it asks, show the numbers you use, and give the answer in the units named.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.algebra,
        topic: 'Exam readiness: linear relations',
        explanation:
            'Exam questions on linear relations ask for slope, intercepts, equations, and values from graphs, tables, points, and word descriptions. Find the slope first, then the intercept, then use the equation to answer whatever is asked.',
      ),
      const Lesson(
        grade: GradeLevel.nine,
        strand: Strand.number,
        topic: 'Exam readiness: number sense',
        explanation:
            'Exam number sense questions combine exponent laws, rational number operations, percents, scientific notation, and order of operations. Work in a clear order, keep signs straight, and estimate first so you can spot an answer that cannot be right.',
      ),
    ];
