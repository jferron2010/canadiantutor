// Lessons for Grade 4 topics. Plain explanations in words a
// grade 4 student can follow. All user facing text avoids dashes.

import '../models.dart';

List<Lesson> get grade4Lessons => [
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Place value to 10,000',
    explanation: 'Every digit in a number has a value that depends on where it sits. In 7,345 the 7 is in the thousands place, so it is worth 7,000. The 3 is worth 300, the 4 is worth 40, and the 5 is worth 5. To compare two numbers, look at the digits from the left, place by place, until one digit is bigger.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Rounding whole numbers',
    explanation: 'Rounding makes a number simpler while keeping it close to the real value. To round to the nearest hundred, look at the tens digit. If it is 5 or more, the hundreds digit goes up by 1. If it is 4 or less, the hundreds digit stays the same. All the digits after the place you round to become zeros.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Adding numbers to 10,000',
    explanation: 'Line the numbers up so the ones are under the ones, the tens under the tens, and so on. Add one column at a time, starting on the right. If a column adds to 10 or more, write the ones digit and carry the ten into the next column.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Subtracting numbers to 10,000',
    explanation: 'Line the numbers up by place value, with the bigger number on top. Subtract one column at a time, starting on the right. If the top digit is smaller than the bottom digit, borrow 1 from the next place to the left, which adds 10 to the top digit.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Multiplication facts',
    explanation: 'A multiplication fact is one number times another, like 7 times 8. Think of it as groups: 7 times 8 means 7 groups of 8. Count by the second number to find the total, or use a fact you already know to work out one you do not.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Multiplying by a 1 digit number',
    explanation: 'Split the bigger number into its parts, then multiply each part by the 1 digit number, and add the parts. For example, 234 times 3 is 200 times 3 plus 30 times 3 plus 4 times 3, which is 600 plus 90 plus 12, giving 702.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Dividing by a 1 digit number',
    explanation: 'Division is sharing into equal groups. Work from the left: divide, multiply, subtract, then bring down the next digit, and repeat. What is left at the end, if it is smaller than the number you are dividing by, is the remainder.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Equivalent fractions',
    explanation: 'Equivalent fractions are different ways to write the same amount, like 1/2 and 2/4. Multiply or divide the top and the bottom by the same number and the value stays the same. The key rule is that whatever you do to the top, you must do to the bottom.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Comparing fractions',
    explanation: 'To compare fractions, make the bottoms the same first. Multiply each fraction so both bottoms match, then the fraction with the bigger top is the bigger fraction. You can also compare each fraction to a benchmark like 1/2 to get a quick idea of its size.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Fractions with like denominators',
    explanation: 'Fractions with the same bottom number are called like fractions. To add them, add the top numbers and keep the bottom the same. To subtract them, subtract the top numbers and keep the bottom the same. At the end, check whether the answer can be written in lowest terms.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Decimals to hundredths',
    explanation: 'The first digit after the decimal point is tenths and the second is hundredths. So 0.47 means 4 tenths and 7 hundredths. Ten hundredths make one tenth. To add or subtract decimals, line the decimal points up so tenths are under tenths and hundredths are under hundredths.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.algebra,
    topic: 'Growing and shrinking patterns',
    explanation: 'A pattern is a list of numbers that follows a rule. If each number is bigger than the one before, the pattern is growing. If each number is smaller, the pattern is shrinking. Find the rule by looking at how much each number changes, then use the rule to find any term. The first term only needs the start, and each later term uses the rule one more time.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.algebra,
    topic: 'One step equations',
    explanation: 'An equation says two sides are equal, and a letter like x stands for a missing number. To find x, undo the operation that was done to it, and do the same thing to both sides. Adding is undone by subtracting, subtracting is undone by adding, multiplying is undone by dividing, and dividing is undone by multiplying.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Reading graphs and tables',
    explanation: 'A bar graph uses bars to show amounts, and the height of each bar tells you its value. Read the labels and the scale carefully before you answer. A stem and leaf style table lists values in order, so you can count them, find the biggest and smallest, and spot values that show up more than once.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Finding the mean',
    explanation: 'The mean is a way to share a total equally. Add all the numbers together, then divide by how many numbers there are. The answer tells you what each number would be if the total were split into equal parts.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Probability',
    explanation: 'Probability tells how likely something is to happen. Write it as a fraction: the number of ways the event can happen on top, and the total number of possible outcomes on the bottom. Then write the fraction in lowest terms. An event that cannot happen has probability 0, and an event that always happens has probability 1.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Angles',
    explanation: 'An angle measures a turn, in degrees. A right angle measures exactly 90 degrees and makes a square corner. An acute angle is smaller than 90 degrees. An obtuse angle is bigger than 90 degrees but smaller than 180 degrees. A straight angle measures 180 degrees and makes a straight line.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Symmetry and transformations',
    explanation: 'A line of symmetry is a fold line where the two halves of a shape match exactly. A slide moves a shape to a new spot without turning it. A flip mirrors a shape, like its reflection in a mirror. A turn spins a shape around a point. Slides, flips, and turns keep the shape the same size.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Area perimeter and volume',
    explanation: 'Perimeter is the distance around a shape, found by adding all its sides. Area is the space a flat shape covers, and for a rectangle it is length times width, counted in square units. Volume counts how much space a solid takes up. For a box built from unit cubes, multiply the cubes in one layer by the number of layers.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Metric conversions',
    explanation: 'Metric units grow and shrink by 10, 100, and 1000. One centimetre is 10 millimetres, one metre is 100 centimetres, and one kilometre is 1000 metres. One litre is 1000 millilitres. Multiply to change a bigger unit into a smaller one, and divide to change a smaller unit into a bigger one.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.financial,
    topic: 'Money and making change',
    explanation: 'Money amounts are decimals, so line up the decimal points when you add or subtract them. Change is the money you get back when you pay more than the cost, so subtract the cost from the amount you handed over. A percent of a money amount can be found with fractions: 50 percent is one half, 25 percent is one quarter, and 10 percent is one tenth.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.financial,
    topic: 'Unit rates and budgets',
    explanation: 'A unit rate is the cost of one single item. Divide the total cost by the number of items to find it. The pack with the lower unit rate is the better value, even if its total price is higher. A budget is a plan for money: add up what you spend, then subtract it from the budget to see what is left.',
  ),
];
