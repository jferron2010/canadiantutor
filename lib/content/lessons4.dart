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
    explanation: 'Line the numbers up so the ones are under the ones, the tens under the tens, and so on. Add one column at a time, starting on the right. If a column adds to 10 or more, write the ones digit and carry the ten into the next column. For example, add 2,456 and 1,328. Ones give 6 plus 8 equals 14, so write 4 and carry 1. Tens give 5 plus 2 plus 1 equals 8. Hundreds give 7 and thousands give 3, so the answer is 3,784. Watch out: keep every column lined up, or digits land in the wrong place.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Subtracting numbers to 10,000',
    explanation: 'Line the numbers up by place value, with the bigger number on top. Subtract one column at a time, starting on the right. If the top digit is smaller than the bottom digit, borrow 1 from the next place to the left, which adds 10 to the top digit. For example, 5,238 minus 2,479 equals 2,759. Check by adding: 2,759 plus 2,479 equals 5,238, so the answer fits. Watch out: when you borrow, the next digit goes down by 1, so cross it out and write the new value above it clearly before you keep going.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Multiplication facts',
    explanation: 'A multiplication fact is one number times another, like 7 times 8. Think of it as groups: 7 times 8 means 7 groups of 8. Count by the second number to find the total, or use a fact you already know to work out one you do not. For example, if 6 times 7 feels hard, start with 5 times 7 equals 35, then add one more group of 7 to get 42. Watch out: swapping the numbers keeps the same answer, so 7 times 6 is also 42, and that swap can sometimes make a hard fact feel much easier.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Multiplying by a 1 digit number',
    explanation: 'Split the bigger number into its parts, then multiply each part by the 1 digit number, and add the parts. For example, 234 times 3 is 200 times 3 plus 30 times 3 plus 4 times 3, which is 600 plus 90 plus 12, giving 702. Follow the steps in order: multiply the ones, then the tens, then the hundreds, then add all the parts together. Watch out: do not forget the last part. Leaving out 4 times 3 in the example would give 690, which is close but wrong, so tick off each part as you use it.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Dividing by a 1 digit number',
    explanation: 'Division is sharing into equal groups. Work from the left: divide, multiply, subtract, then bring down the next digit, and repeat. What is left at the end, if it is smaller than the number you are dividing by, is the remainder. For example, 96 divided by 4 works like this. Four goes into 9 two times with 1 left over. Bring down the 6 to make 16. Four goes into 16 four times, so the answer is 24. Watch out: the remainder must always be smaller than the number you are dividing by.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Equivalent fractions',
    explanation: 'Equivalent fractions are different ways to write the same amount, like 1/2 and 2/4. Multiply or divide the top and the bottom by the same number and the value stays the same. The key rule is that whatever you do to the top, you must do to the bottom. For example, start with 1/2. Multiply the top and the bottom by 3 and you get 3/6, which is exactly the same amount. To go back, divide the top and the bottom by 3. Watch out: adding the same number to the top and the bottom does not work, because that changes the value.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Comparing fractions',
    explanation: 'To compare fractions, make the bottoms the same first. Multiply each fraction so both bottoms match, then the fraction with the bigger top is the bigger fraction. You can also compare each fraction to a benchmark like 1/2 to get a quick idea of its size. For example, compare 3/4 and 2/3. Change both to twelfths: 3/4 becomes 9/12 and 2/3 becomes 8/12. Since 9 is bigger than 8, 3/4 is the bigger fraction. Watch out: a bigger bottom alone does not mean a bigger fraction, because a bigger bottom means smaller pieces.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Fractions with like denominators',
    explanation: 'Fractions with the same bottom number are called like fractions. To add them, add the top numbers and keep the bottom the same. To subtract them, subtract the top numbers and keep the bottom the same. At the end, check whether the answer can be written in lowest terms. For example, 3/8 plus 2/8 equals 5/8, because you count 3 pieces and then 2 more pieces of the same size. Also 7/8 minus 4/8 equals 3/8. Watch out: never add the bottoms together, because the size of each piece stays the same the whole way through the question.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.number,
    topic: 'Decimals to hundredths',
    explanation: 'The first digit after the decimal point is tenths and the second is hundredths. So 0.47 means 4 tenths and 7 hundredths. Ten hundredths make one tenth. To add or subtract decimals, line the decimal points up so tenths are under tenths and hundredths are under hundredths. For example, add 0.47 and 0.25. Hundredths give 7 plus 5 equals 12, so write 2 and carry 1 tenth. Tenths give 4 plus 2 plus 1 equals 7, so the answer is 0.72. Watch out: line up the decimal points, not the last digits, or tenths may land under hundredths.',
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
    explanation: 'An equation says two sides are equal, and a letter like x stands for a missing number. To find x, undo the operation that was done to it, and do the same thing to both sides. Adding is undone by subtracting, subtracting is undone by adding, multiplying is undone by dividing, and dividing is undone by multiplying. For example, if x plus 5 equals 12, subtract 5 from both sides and x equals 7. Check by putting 7 back in place of x: 7 plus 5 equals 12, so the answer works and the balance is level again.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Reading graphs and tables',
    explanation: 'A bar graph uses bars to show amounts, and the height of each bar tells you its value. Read the labels and the scale carefully before you answer. A stem and leaf style table lists values in order, so you can count them, find the biggest and smallest, and spot values that show up more than once. For example, if the scale goes up by 5 and a bar reaches the third line, its value is 15. Watch out: always check what each line on the scale stands for before you read a bar, because scales change from graph to graph and a tall bar is not always a big value.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Finding the mean',
    explanation: 'The mean is a way to share a total equally. Add all the numbers together, then divide by how many numbers there are. The answer tells you what each number would be if the total were split into equal parts. For example, find the mean of 4, 6, 8, and 6. Add them to get 24, then divide by 4 to get 6. Watch out: divide by how many numbers you added, not by the biggest number, and include every value in the total even if the same value appears more than once.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.data,
    topic: 'Probability',
    explanation: 'Probability tells how likely something is to happen. Write it as a fraction: the number of ways the event can happen on top, and the total number of possible outcomes on the bottom. Then write the fraction in lowest terms. An event that cannot happen has probability 0, and an event that always happens has probability 1. For example, a bag holds 3 red counters and 2 blue counters, for 5 counters in all. The chance of picking red is 3/5, because 3 of the 5 counters are red, and the chance of picking blue is 2/5.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Angles',
    explanation: 'An angle measures a turn, in degrees. A right angle measures exactly 90 degrees and makes a square corner. An acute angle is smaller than 90 degrees. An obtuse angle is bigger than 90 degrees but smaller than 180 degrees. A straight angle measures 180 degrees and makes a straight line. For example, an angle of 60 degrees is acute because it is smaller than 90 degrees, and an angle of 120 degrees is obtuse because it sits between 90 and 180 degrees. Watch out: judge an angle by the size of its opening, not by the length of its arms.',
  ),
  const Lesson(
    grade: GradeLevel.four,
    strand: Strand.spatial,
    topic: 'Symmetry and transformations',
    explanation: 'A line of symmetry is a fold line where the two halves of a shape match exactly. A slide moves a shape to a new spot without turning it. A flip mirrors a shape, like its reflection in a mirror. A turn spins a shape around a point. Slides, flips, and turns keep the shape the same size. For example, a square folds in half four different ways, so it has four lines of symmetry, while a plain rectangle has two. Watch out: a diagonal fold counts only when both halves match exactly, corner to corner and edge to edge, with nothing sticking out.',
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
    explanation: 'Metric units grow and shrink by 10, 100, and 1000. One centimetre is 10 millimetres, one metre is 100 centimetres, and one kilometre is 1000 metres. One litre is 1000 millilitres. Multiply to change a bigger unit into a smaller one, and divide to change a smaller unit into a bigger one. For example, 4 kilometres equals 4 times 1000, which is 4000 metres. Going back the other way, 300 centimetres divided by 100 equals 3 metres. Watch out: before you choose, check whether the answer should be a bigger number or a smaller number, because smaller units always need more of them.',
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
