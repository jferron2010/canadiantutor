// Extra word problems, batch B. Written to deepen every Grade 5
// to 8 word problem topic pool to at least ten unique items, so
// a ten question run never has to repeat a question. Each item is
// a short story with a typed number answer, worked steps whose
// last step states the answer, and a hint. All user facing text
// avoids dashes; money answers carry a dollar sign in answerText.

import '../models.dart';
import 'builders.dart';

List<MathExercise> get wordProblemsExtraB => [
      // ================= Grade 5 =================
      // Area in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb1',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A classroom rug is 7 m long and 4 m wide. What is the area of the rug in square metres?',
        answerValue: 28,
        steps: [
          'The area of a rectangle is length times width.',
          '7 × 4 = 28.',
          'The rug has an area of 28 square metres.',
        ],
        hint: 'Area is length times width.',
      ),
      wordProblem(
        id: 'wxb2',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'Ana is tiling a kitchen floor that measures 8 m by 3 m. How many square metres of tile does she need?',
        answerValue: 24,
        steps: [
          'Multiply the two sides to find the area.',
          '8 × 3 = 24.',
          'Ana needs 24 square metres of tile.',
        ],
        hint: 'Multiply the length by the width.',
      ),
      wordProblem(
        id: 'wxb3',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A poster is 12 cm wide and 5 cm tall. What is the area of the poster in square centimetres?',
        answerValue: 60,
        steps: [
          'Area is width times height for a rectangle.',
          '12 × 5 = 60.',
          'The poster has an area of 60 square centimetres.',
        ],
        hint: 'Multiply the width by the height.',
      ),
      wordProblem(
        id: 'wxb4',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'Ben builds a square sandbox with sides of 6 m. What is the area of the sandbox in square metres?',
        answerValue: 36,
        steps: [
          'A square has equal sides, so multiply 6 by 6.',
          '6 × 6 = 36.',
          'The sandbox has an area of 36 square metres.',
        ],
        hint: 'Both sides of a square are the same.',
      ),
      wordProblem(
        id: 'wxb5',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A patio is 11 m long and 4 m wide. How many square metres does the patio cover?',
        answerValue: 44,
        steps: [
          'The area of a rectangle is length times width.',
          '11 × 4 = 44.',
          'The patio covers 44 square metres.',
        ],
        hint: 'Area is length times width.',
      ),
      wordProblem(
        id: 'wxb6',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'Cara covers a bulletin board that is 10 m wide and 3 m tall with paper. What area does she cover in square metres?',
        answerValue: 30,
        steps: [
          'Multiply the width by the height.',
          '10 × 3 = 30.',
          'Cara covers 30 square metres.',
        ],
        hint: 'Multiply the two side lengths.',
      ),
      wordProblem(
        id: 'wxb7',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A sticker sheet is 9 cm long and 7 cm wide. What is its area in square centimetres?',
        answerValue: 63,
        steps: [
          'Area is length times width.',
          '9 × 7 = 63.',
          'The sticker sheet has an area of 63 square centimetres.',
        ],
        hint: 'Multiply the length by the width.',
      ),
      wordProblem(
        id: 'wxb8',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A farmer plants a field that is 20 m long and 8 m wide. What is the area of the field in square metres?',
        answerValue: 160,
        steps: [
          'The area of a rectangle is length times width.',
          '20 × 8 = 160.',
          'The field has an area of 160 square metres.',
        ],
        hint: 'Area is length times width.',
      ),
      wordProblem(
        id: 'wxb9',
        grade: GradeLevel.five,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'Dan knits a blanket that is 5 m long and 4 m wide. What is the area of the blanket in square metres?',
        answerValue: 20,
        steps: [
          'Multiply the length by the width.',
          '5 × 4 = 20.',
          'The blanket has an area of 20 square metres.',
        ],
        hint: 'Area is length times width.',
      ),
      // Decimals in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb10',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'Emma has a rope 3.6 m long. She cuts off a piece 1.2 m long. How many metres of rope are left?',
        answerValue: 2.4,
        steps: [
          'Subtract the piece that was cut off.',
          '3.6 $minus 1.2 = 2.4.',
          'Emma has 2.4 m of rope left.',
        ],
        hint: 'Subtract the smaller decimal from the bigger one.',
      ),
      wordProblem(
        id: 'wxb11',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'A puppy weighs 1.5 kg and a kitten weighs 2.25 kg. What is their total weight in kilograms?',
        answerValue: 3.75,
        steps: [
          'Add the two weights.',
          '1.5 + 2.25 = 3.75.',
          'Their total weight is 3.75 kg.',
        ],
        hint: 'Line up the decimal points and add.',
      ),
      wordProblem(
        id: 'wxb12',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'Finn runs 2.4 km on Saturday and 1.6 km on Sunday. How many kilometres does he run in all?',
        answerValue: 4,
        steps: [
          'Add the two distances.',
          '2.4 + 1.6 = 4.',
          'Finn runs 4 km in all.',
        ],
        hint: 'Add the two distances together.',
      ),
      wordProblem(
        id: 'wxb13',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'A bottle holds 1.75 litres of water. Gia drinks 0.5 litres. How many litres are left in the bottle?',
        answerValue: 1.25,
        steps: [
          'Subtract what Gia drank from the full amount.',
          '1.75 $minus 0.5 = 1.25.',
          'There are 1.25 litres left in the bottle.',
        ],
        hint: 'Subtract the amount drunk.',
      ),
      wordProblem(
        id: 'wxb14',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'Hal buys a snack for \$4.50 and a drink for \$2.75. How much does he spend in all?',
        answerValue: 7.25,
        answerText: '\$7.25',
        steps: [
          'Add the two prices.',
          '\$4.50 + \$2.75 = \$7.25.',
          'Hal spends \$7.25 in all.',
        ],
        hint: 'Add the two prices.',
      ),
      wordProblem(
        id: 'wxb15',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'A ribbon is 5.5 m long. Ivy uses 2.25 m to wrap gifts. How many metres of ribbon are left?',
        answerValue: 3.25,
        steps: [
          'Subtract the part Ivy used.',
          '5.5 $minus 2.25 = 3.25.',
          'Ivy has 3.25 m of ribbon left.',
        ],
        hint: 'Subtract the used part from the whole ribbon.',
      ),
      wordProblem(
        id: 'wxb16',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'Jay is 1.45 m tall and his little sister is 1.2 m tall. How much taller is Jay in metres?',
        answerValue: 0.25,
        steps: [
          'Subtract the smaller height from the bigger height.',
          '1.45 $minus 1.2 = 0.25.',
          'Jay is 0.25 m taller.',
        ],
        hint: 'Find the difference between the heights.',
      ),
      wordProblem(
        id: 'wxb17',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'Two bags of apples weigh 2.3 kg and 1.7 kg. What is the total weight of the bags in kilograms?',
        answerValue: 4,
        steps: [
          'Add the weights of the two bags.',
          '2.3 + 1.7 = 4.',
          'The bags weigh 4 kg in total.',
        ],
        hint: 'Add the two weights.',
      ),
      wordProblem(
        id: 'wxb18',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Decimals in a story',
        question:
            'A tank holds 4.5 litres of water. Kim pours out 1.75 litres to water the plants. How many litres remain in the tank?',
        answerValue: 2.75,
        steps: [
          'Subtract what was poured out.',
          '4.5 $minus 1.75 = 2.75.',
          'There are 2.75 litres left in the tank.',
        ],
        hint: 'Subtract the poured amount from the full tank.',
      ),
      // Division with a remainder in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb19',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            '85 cookies are placed 10 to a tray. How many full trays are there?',
        answerValue: 8,
        steps: [
          'Divide 85 by 10: 85 ÷ 10 = 8 remainder 5.',
          '8 full trays use 80 cookies, with 5 cookies left over.',
          'There are 8 full trays.',
        ],
        hint: 'Divide, and count only the full trays.',
      ),
      wordProblem(
        id: 'wxb20',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            '53 students are put into teams of 6. How many students are left without a full team?',
        answerValue: 5,
        steps: [
          'Divide 53 by 6: 53 ÷ 6 = 8 remainder 5.',
          '8 teams use 48 students.',
          '5 students are left without a full team.',
        ],
        hint: 'The answer is the remainder this time.',
      ),
      wordProblem(
        id: 'wxb21',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            'A hall has 130 chairs to set out in rows of 12. How many rows are needed so every chair fits?',
        answerValue: 11,
        steps: [
          'Divide 130 by 12: 130 ÷ 12 = 10 remainder 10.',
          '10 rows hold 120 chairs, and 10 chairs still need a row.',
          'So 11 rows are needed.',
        ],
        hint: 'A part row still counts as a row.',
      ),
      wordProblem(
        id: 'wxb22',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            'Liam packs 74 pencils into packs of 8. How many full packs does he make?',
        answerValue: 9,
        steps: [
          'Divide 74 by 8: 74 ÷ 8 = 9 remainder 2.',
          '9 full packs use 72 pencils, with 2 pencils left over.',
          'Liam makes 9 full packs.',
        ],
        hint: 'Divide, and count only the full packs.',
      ),
      wordProblem(
        id: 'wxb23',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            'A jug holds 250 mL of juice. Each cup holds 40 mL. How many full cups can be poured from the jug?',
        answerValue: 6,
        steps: [
          'Divide 250 by 40: 250 ÷ 40 = 6 remainder 10.',
          '6 full cups use 240 mL, with 10 mL left in the jug.',
          '6 full cups can be poured.',
        ],
        hint: 'Divide the jug size by the cup size.',
      ),
      wordProblem(
        id: 'wxb24',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            'Mia bakes 47 cupcakes. Boxes hold 5 cupcakes each. How many boxes does she need for all the cupcakes?',
        answerValue: 10,
        steps: [
          'Divide 47 by 5: 47 ÷ 5 = 9 remainder 2.',
          '9 boxes hold 45 cupcakes, and 2 cupcakes still need a box.',
          'Mia needs 10 boxes.',
        ],
        hint: 'Round up, because the last part box still counts.',
      ),
      wordProblem(
        id: 'wxb25',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            'Noah reads 15 pages a day from a book of 91 pages. For how many full days does he read exactly 15 pages?',
        answerValue: 6,
        steps: [
          'Divide 91 by 15: 91 ÷ 15 = 6 remainder 1.',
          '6 full days use 90 pages, with 1 page left.',
          'Noah reads exactly 15 pages for 6 full days.',
        ],
        hint: 'Divide, and count only the full days.',
      ),
      wordProblem(
        id: 'wxb26',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            'Ola strings bracelets using 9 beads each. She has 68 beads. How many beads are left after she makes as many bracelets as she can?',
        answerValue: 5,
        steps: [
          'Divide 68 by 9: 68 ÷ 9 = 7 remainder 5.',
          '7 bracelets use 63 beads.',
          '5 beads are left.',
        ],
        hint: 'The answer is the remainder this time.',
      ),
      wordProblem(
        id: 'wxb27',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Division with a remainder in a story',
        question:
            '145 students are going on a trip. Each van holds 14 students. How many vans are needed?',
        answerValue: 11,
        steps: [
          'Divide 145 by 14: 145 ÷ 14 = 10 remainder 5.',
          '10 vans hold 140 students, and 5 students still need a van.',
          'So 11 vans are needed.',
        ],
        hint: 'A part full van still counts as a van.',
      ),
      // Fractions in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb28',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A cake is cut into 12 equal slices. Pam serves 4 slices at lunch and 3 slices after dinner. How many slices are left?',
        answerValue: 5,
        steps: [
          'Add the slices served: 4 + 3 = 7 slices.',
          'Take them from the whole cake: 12 $minus 7 = 5 slices.',
          'There are 5 slices left.',
        ],
        hint: 'Add up what is gone first.',
      ),
      wordProblem(
        id: 'wxb29',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A chocolate bar has 16 equal squares. Sam eats 5 squares and Zoe eats 6 squares. How many squares are left?',
        answerValue: 5,
        steps: [
          'Add the squares eaten: 5 + 6 = 11 squares.',
          'Take them from the whole bar: 16 $minus 11 = 5 squares.',
          'There are 5 squares left.',
        ],
        hint: 'Add up what is eaten first.',
      ),
      wordProblem(
        id: 'wxb30',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'An orange is peeled into 6 equal segments. Ana eats 2 segments in the morning and 1 segment later. How many segments remain?',
        answerValue: 3,
        steps: [
          'Add the segments eaten: 2 + 1 = 3 segments.',
          'Take them from the whole orange: 6 $minus 3 = 3 segments.',
          '3 segments remain.',
        ],
        hint: 'Add up what is eaten first.',
      ),
      wordProblem(
        id: 'wxb31',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A class mural has 15 equal panels. Students paint 6 panels on Monday and 5 panels on Tuesday. How many panels are still blank?',
        answerValue: 4,
        steps: [
          'Add the panels painted: 6 + 5 = 11 panels.',
          'Take them from the whole mural: 15 $minus 11 = 4 panels.',
          '4 panels are still blank.',
        ],
        hint: 'Add up what is painted first.',
      ),
      wordProblem(
        id: 'wxb32',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A short book has 24 pages. Ben reads 9 pages before lunch and 7 pages after lunch. How many pages does he still have to read?',
        answerValue: 8,
        steps: [
          'Add the pages read: 9 + 7 = 16 pages.',
          'Take them from the whole book: 24 $minus 16 = 8 pages.',
          'Ben still has 8 pages to read.',
        ],
        hint: 'Add up what is read first.',
      ),
      wordProblem(
        id: 'wxb33',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A ribbon is 24 cm long. Cara uses 3/4 of the ribbon for a gift. How many centimetres of ribbon does she use?',
        answerValue: 18,
        steps: [
          'One quarter of 24 is 24 ÷ 4 = 6 cm.',
          'Three quarters is 3 × 6 = 18 cm.',
          'Cara uses 18 cm of ribbon.',
        ],
        hint: 'Find one quarter first, then take three of them.',
      ),
      wordProblem(
        id: 'wxb34',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A pie is cut into 10 equal slices. Dan takes 2 slices and Emma takes 4 slices. How many slices are left on the plate?',
        answerValue: 4,
        steps: [
          'Add the slices taken: 2 + 4 = 6 slices.',
          'Take them from the whole pie: 10 $minus 6 = 4 slices.',
          'There are 4 slices left on the plate.',
        ],
        hint: 'Add up what is taken first.',
      ),
      wordProblem(
        id: 'wxb35',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'One hour has 60 minutes. Eve spends 1/3 of an hour practising piano. How many minutes does she practise?',
        answerValue: 20,
        steps: [
          'One third means divide by 3.',
          '60 ÷ 3 = 20.',
          'Eve practises for 20 minutes.',
        ],
        hint: 'Divide 60 minutes into 3 equal parts.',
      ),
      wordProblem(
        id: 'wxb36',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A garden has 9 equal rows. Finn plants 4 rows of beans and 2 rows of peas. How many rows are still empty?',
        answerValue: 3,
        steps: [
          'Add the rows planted: 4 + 2 = 6 rows.',
          'Take them from the whole garden: 9 $minus 6 = 3 rows.',
          '3 rows are still empty.',
        ],
        hint: 'Add up what is planted first.',
      ),
      // Fractions of a set in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb37',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'Gia has 36 marbles. One third of them are red. How many red marbles does she have?',
        answerValue: 12,
        steps: [
          'One third means divide by 3.',
          '36 ÷ 3 = 12.',
          'Gia has 12 red marbles.',
        ],
        hint: 'Divide the set into 3 equal parts.',
      ),
      wordProblem(
        id: 'wxb38',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'There are 24 crayons in a box. 3/8 of them are broken. How many crayons are broken?',
        answerValue: 9,
        steps: [
          'One eighth of 24 is 24 ÷ 8 = 3.',
          'Three eighths is 3 × 3 = 9.',
          '9 crayons are broken.',
        ],
        hint: 'Find one eighth first, then take three of them.',
      ),
      wordProblem(
        id: 'wxb39',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'In a month of 30 days, it rained on 2/5 of the days. On how many days did it rain?',
        answerValue: 12,
        steps: [
          'One fifth of 30 is 30 ÷ 5 = 6.',
          'Two fifths is 2 × 6 = 12.',
          'It rained on 12 days.',
        ],
        hint: 'Find one fifth first, then take two of them.',
      ),
      wordProblem(
        id: 'wxb40',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'Hal has 45 stickers. He gives 2/9 of them to his cousin. How many stickers does he give away?',
        answerValue: 10,
        steps: [
          'One ninth of 45 is 45 ÷ 9 = 5.',
          'Two ninths is 2 × 5 = 10.',
          'Hal gives away 10 stickers.',
        ],
        hint: 'Find one ninth first, then take two of them.',
      ),
      wordProblem(
        id: 'wxb41',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'A class has 40 students. 5/8 of the students are girls. How many girls are in the class?',
        answerValue: 25,
        steps: [
          'One eighth of 40 is 40 ÷ 8 = 5.',
          'Five eighths is 5 × 5 = 25.',
          'There are 25 girls in the class.',
        ],
        hint: 'Find one eighth first, then take five of them.',
      ),
      wordProblem(
        id: 'wxb42',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'Ivy buys 18 eggs. 1/6 of them crack on the way home. How many eggs crack?',
        answerValue: 3,
        steps: [
          'One sixth means divide by 6.',
          '18 ÷ 6 = 3.',
          '3 eggs crack.',
        ],
        hint: 'Divide the set into 6 equal parts.',
      ),
      wordProblem(
        id: 'wxb43',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'Jay collects 32 trading cards. One quarter of them are hockey cards. How many hockey cards does he have?',
        answerValue: 8,
        steps: [
          'One quarter means divide by 4.',
          '32 ÷ 4 = 8.',
          'Jay has 8 hockey cards.',
        ],
        hint: 'One quarter is one part out of four.',
      ),
      wordProblem(
        id: 'wxb44',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'A necklace uses 50 beads. 3/10 of the beads are blue. How many blue beads are on the necklace?',
        answerValue: 15,
        steps: [
          'One tenth of 50 is 50 ÷ 10 = 5.',
          'Three tenths is 3 × 5 = 15.',
          'There are 15 blue beads.',
        ],
        hint: 'Find one tenth first, then take three of them.',
      ),
      wordProblem(
        id: 'wxb45',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Fractions of a set in a story',
        question:
            'An orchard has 27 apple trees. Workers pick apples from 2/3 of the trees today. From how many trees do they pick apples?',
        answerValue: 18,
        steps: [
          'One third of 27 is 27 ÷ 3 = 9.',
          'Two thirds is 2 × 9 = 18.',
          'They pick apples from 18 trees.',
        ],
        hint: 'Find one third first, then take two of them.',
      ),
      // Money in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb46',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Kim buys 3 toy cars at \$7 each and pays with \$25. How much change does she get?',
        answerValue: 4,
        answerText: '\$4',
        steps: [
          'Three toy cars cost 3 × \$7 = \$21.',
          'Take that from what she paid with: \$25 $minus \$21 = \$4.',
          'Kim gets \$4 change.',
        ],
        hint: 'Work out the total cost first.',
      ),
      wordProblem(
        id: 'wxb47',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'A book costs \$14 and a board game costs \$23. How much do they cost together?',
        answerValue: 37,
        answerText: '\$37',
        steps: [
          'Add the two prices.',
          '\$14 + \$23 = \$37.',
          'Together they cost \$37.',
        ],
        hint: 'Add the two prices.',
      ),
      wordProblem(
        id: 'wxb48',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Liam has \$36 saved. A helmet he wants costs \$60. How much more money does he need?',
        answerValue: 24,
        answerText: '\$24',
        steps: [
          'Subtract what he has from the cost.',
          '\$60 $minus \$36 = \$24.',
          'Liam needs \$24 more.',
        ],
        hint: 'Subtract the savings from the price.',
      ),
      wordProblem(
        id: 'wxb49',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Five friends share a lunch bill of \$45 equally. How much does each friend pay?',
        answerValue: 9,
        answerText: '\$9',
        steps: [
          'Divide the bill by the number of friends.',
          '\$45 ÷ 5 = \$9.',
          'Each friend pays \$9.',
        ],
        hint: 'Divide the bill by 5.',
      ),
      wordProblem(
        id: 'wxb50',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Notebooks cost \$6.50 each. Mia buys 2 notebooks. How much does she spend?',
        answerValue: 13,
        answerText: '\$13',
        steps: [
          'Multiply the price by the number of notebooks.',
          '2 × \$6.50 = \$13.',
          'Mia spends \$13.',
        ],
        hint: 'Multiply the price by 2.',
      ),
      wordProblem(
        id: 'wxb51',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Noah buys a plant for \$13.50 and pays with a \$20 bill. How much change does he get?',
        answerValue: 6.5,
        answerText: '\$6.50',
        steps: [
          'Subtract the price from the bill he paid with.',
          '\$20 $minus \$13.50 = \$6.50.',
          'Noah gets \$6.50 change.',
        ],
        hint: 'Subtract the price from \$20.',
      ),
      wordProblem(
        id: 'wxb52',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Ola earns \$8 a week walking dogs. How much does she earn in 6 weeks?',
        answerValue: 48,
        answerText: '\$48',
        steps: [
          'Multiply the weekly pay by the number of weeks.',
          '6 × \$8 = \$48.',
          'Ola earns \$48 in 6 weeks.',
        ],
        hint: 'Multiply the weekly pay by 6.',
      ),
      wordProblem(
        id: 'wxb53',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Apples cost \$2 each. Pam buys 7 apples and pays with \$20. How much change does she get?',
        answerValue: 6,
        answerText: '\$6',
        steps: [
          'Seven apples cost 7 × \$2 = \$14.',
          'Take that from what she paid with: \$20 $minus \$14 = \$6.',
          'Pam gets \$6 change.',
        ],
        hint: 'Work out the total cost first.',
      ),
      wordProblem(
        id: 'wxb54',
        grade: GradeLevel.five,
        strand: Strand.financial,
        topic: 'Money in a story',
        question:
            'Sam has \$52. He spends \$17 on a shirt and \$15 on a cap. How much money does he have left?',
        answerValue: 20,
        answerText: '\$20',
        steps: [
          'Add what he spent: \$17 + \$15 = \$32.',
          'Take that from what he had: \$52 $minus \$32 = \$20.',
          'Sam has \$20 left.',
        ],
        hint: 'Add the spends first, then subtract.',
      ),
      // Multi step story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb55',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'A library has 6 shelves with 18 books on each shelf. 29 books are borrowed. How many books are left on the shelves?',
        answerValue: 79,
        steps: [
          'First work out how many books there were: 6 × 18 = 108.',
          'Then take away the borrowed books: 108 $minus 29 = 79.',
          'There are 79 books left on the shelves.',
        ],
        hint: 'Work out the total first, then subtract.',
      ),
      wordProblem(
        id: 'wxb56',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'Three classes of 27 students go on a trip, along with 9 teachers. How many people go on the trip in all?',
        answerValue: 90,
        steps: [
          'First work out the students: 3 × 27 = 81.',
          'Then add the teachers: 81 + 9 = 90.',
          '90 people go on the trip in all.',
        ],
        hint: 'Find the students first, then add the teachers.',
      ),
      wordProblem(
        id: 'wxb57',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'Sara bakes 5 trays of 12 cookies. She sells 47 cookies at the market. How many cookies does she have left?',
        answerValue: 13,
        steps: [
          'First work out how many cookies she baked: 5 × 12 = 60.',
          'Then take away the ones she sold: 60 $minus 47 = 13.',
          'Sara has 13 cookies left.',
        ],
        hint: 'Work out the total first, then subtract.',
      ),
      wordProblem(
        id: 'wxb58',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'Sofia has 250 game points. She earns 40 points in each of 3 games, then spends 95 points on a prize. How many points does she have now?',
        answerValue: 275,
        steps: [
          'Points earned: 3 × 40 = 120, so she has 250 + 120 = 370.',
          'Then she spends: 370 $minus 95 = 275.',
          'Sofia has 275 points now.',
        ],
        hint: 'Add what she earns before you subtract what she spends.',
      ),
      wordProblem(
        id: 'wxb59',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'A gardener plants 8 rows of 9 tomato plants. 13 plants do not grow. How many plants grow?',
        answerValue: 59,
        steps: [
          'First work out how many plants were planted: 8 × 9 = 72.',
          'Then take away the ones that did not grow: 72 $minus 13 = 59.',
          '59 plants grow.',
        ],
        hint: 'Work out the total first, then subtract.',
      ),
      wordProblem(
        id: 'wxb60',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'Zoe has \$100. She buys 2 games that cost \$24 each. How much money does she have left?',
        answerValue: 52,
        answerText: '\$52',
        steps: [
          'First work out the cost of the games: 2 × \$24 = \$48.',
          'Then take it from what she had: \$100 $minus \$48 = \$52.',
          'Zoe has \$52 left.',
        ],
        hint: 'Work out the total cost first.',
      ),
      wordProblem(
        id: 'wxb61',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'Ethan walks 350 m to school each day for 5 days, then walks 250 m more on the weekend. How many metres does he walk in all?',
        answerValue: 2000,
        steps: [
          'First work out the school days: 5 × 350 = 1750 m.',
          'Then add the weekend walk: 1750 + 250 = 2000 m.',
          'Ethan walks 2000 m in all.',
        ],
        hint: 'Multiply first, then add.',
      ),
      wordProblem(
        id: 'wxb62',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'A farmer collects 7 crates of 24 eggs. 9 eggs are cracked. How many eggs are not cracked?',
        answerValue: 159,
        steps: [
          'First work out how many eggs were collected: 7 × 24 = 168.',
          'Then take away the cracked eggs: 168 $minus 9 = 159.',
          '159 eggs are not cracked.',
        ],
        hint: 'Work out the total first, then subtract.',
      ),
      wordProblem(
        id: 'wxb63',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multi step story',
        question:
            'A book has 240 pages. Lucas reads 25 pages a day for 6 days. How many pages does he still have to read?',
        answerValue: 90,
        steps: [
          'First work out how many pages he read: 6 × 25 = 150.',
          'Then take them from the whole book: 240 $minus 150 = 90.',
          'Lucas still has 90 pages to read.',
        ],
        hint: 'Work out the pages read first.',
      ),
      // Multiplication in a story, grade 5, 9 new items.
      wordProblem(
        id: 'wxb64',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'A hall is set up with 18 rows of 12 chairs. How many chairs are there in all?',
        answerValue: 216,
        steps: [
          'Each row holds 12 chairs.',
          '18 × 12 = 216.',
          'There are 216 chairs in all.',
        ],
        hint: 'Multiply the rows by the chairs in each row.',
      ),
      wordProblem(
        id: 'wxb65',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'A store stocks 26 boxes with 8 pens in each box. How many pens does the store have?',
        answerValue: 208,
        steps: [
          'Each box holds 8 pens.',
          '26 × 8 = 208.',
          'The store has 208 pens.',
        ],
        hint: 'Multiply the boxes by the pens in each box.',
      ),
      wordProblem(
        id: 'wxb66',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'Ana fills 14 bags with 25 marbles in each bag. How many marbles does she use?',
        answerValue: 350,
        steps: [
          'Each bag holds 25 marbles.',
          '14 × 25 = 350.',
          'Ana uses 350 marbles.',
        ],
        hint: 'Multiply the bags by the marbles in each bag.',
      ),
      wordProblem(
        id: 'wxb67',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'A parking lot has 9 vans with 15 seats in each van. How many seats are there in total?',
        answerValue: 135,
        steps: [
          'Each van holds 15 seats.',
          '9 × 15 = 135.',
          'There are 135 seats in total.',
        ],
        hint: 'Multiply the vans by the seats in each van.',
      ),
      wordProblem(
        id: 'wxb68',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'Ben has a sticker album with 16 pages. Each page holds 9 stickers. How many stickers fill the album?',
        answerValue: 144,
        steps: [
          'Each page holds 9 stickers.',
          '16 × 9 = 144.',
          '144 stickers fill the album.',
        ],
        hint: 'Multiply the pages by the stickers on each page.',
      ),
      wordProblem(
        id: 'wxb69',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'Cara practises drums for 45 minutes a day. How many minutes does she practise in 7 days?',
        answerValue: 315,
        steps: [
          'Each day she practises 45 minutes.',
          '7 × 45 = 315.',
          'Cara practises 315 minutes in 7 days.',
        ],
        hint: 'Multiply the daily minutes by the days.',
      ),
      wordProblem(
        id: 'wxb70',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'A bookcase has 23 shelves with 11 books on each shelf. How many books are on the bookcase?',
        answerValue: 253,
        steps: [
          'Each shelf holds 11 books.',
          '23 × 11 = 253.',
          'There are 253 books on the bookcase.',
        ],
        hint: 'Multiply the shelves by the books on each shelf.',
      ),
      wordProblem(
        id: 'wxb71',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'A league has 17 teams with 6 players on each team. How many players are in the league?',
        answerValue: 102,
        steps: [
          'Each team has 6 players.',
          '17 × 6 = 102.',
          'There are 102 players in the league.',
        ],
        hint: 'Multiply the teams by the players on each team.',
      ),
      wordProblem(
        id: 'wxb72',
        grade: GradeLevel.five,
        strand: Strand.number,
        topic: 'Multiplication in a story',
        question:
            'Dan loads 28 crates with 20 oranges in each crate. How many oranges does he load?',
        answerValue: 560,
        steps: [
          'Each crate holds 20 oranges.',
          '28 × 20 = 560.',
          'Dan loads 560 oranges.',
        ],
        hint: 'Multiply the crates by the oranges in each crate.',
      ),
      // ================= Grade 6 =================
      // Area in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb73',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A rectangular playground is 12 m long and 7 m wide. What is its area in square metres?',
        answerValue: 84,
        steps: [
          'The area of a rectangle is length times width.',
          '12 × 7 = 84.',
          'The playground has an area of 84 square metres.',
        ],
        hint: 'Area is length times width.',
      ),
      wordProblem(
        id: 'wxb74',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A triangular garden bed has a base of 10 m and a height of 6 m. What is its area in square metres?',
        answerValue: 30,
        steps: [
          'The area of a triangle is base times height divided by 2.',
          '10 × 6 = 60, and 60 ÷ 2 = 30.',
          'The garden bed has an area of 30 square metres.',
        ],
        hint: 'Multiply base by height, then halve it.',
      ),
      wordProblem(
        id: 'wxb75',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A parallelogram shaped sign has a base of 9 cm and a height of 5 cm. What is the area of the sign in square centimetres?',
        answerValue: 45,
        steps: [
          'The area of a parallelogram is base times height.',
          '9 × 5 = 45.',
          'The sign has an area of 45 square centimetres.',
        ],
        hint: 'For a parallelogram, multiply base by height.',
      ),
      wordProblem(
        id: 'wxb76',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'Emma paints a wall that is 15 m long and 4 m high. What is the area of the wall in square metres?',
        answerValue: 60,
        steps: [
          'The wall is a rectangle, so multiply length by height.',
          '15 × 4 = 60.',
          'The wall has an area of 60 square metres.',
        ],
        hint: 'Area is length times height here.',
      ),
      wordProblem(
        id: 'wxb77',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A triangular flag has a base of 8 cm and a height of 8 cm. What is its area in square centimetres?',
        answerValue: 32,
        steps: [
          'The area of a triangle is base times height divided by 2.',
          '8 × 8 = 64, and 64 ÷ 2 = 32.',
          'The flag has an area of 32 square centimetres.',
        ],
        hint: 'Multiply base by height, then halve it.',
      ),
      wordProblem(
        id: 'wxb78',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A square patio has sides of 11 m. What is the area of the patio in square metres?',
        answerValue: 121,
        steps: [
          'A square has equal sides, so multiply 11 by 11.',
          '11 × 11 = 121.',
          'The patio has an area of 121 square metres.',
        ],
        hint: 'Both sides of a square are the same.',
      ),
      wordProblem(
        id: 'wxb79',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'The sail on a model boat is a triangle with a base of 6 cm and a height of 9 cm. What is the area of the sail in square centimetres?',
        answerValue: 27,
        steps: [
          'The area of a triangle is base times height divided by 2.',
          '6 × 9 = 54, and 54 ÷ 2 = 27.',
          'The sail has an area of 27 square centimetres.',
        ],
        hint: 'Multiply base by height, then halve it.',
      ),
      wordProblem(
        id: 'wxb80',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'Finn covers a table that is 13 m long and 6 m wide with a cloth. What area does the cloth cover in square metres?',
        answerValue: 78,
        steps: [
          'The area of a rectangle is length times width.',
          '13 × 6 = 78.',
          'The cloth covers 78 square metres.',
        ],
        hint: 'Area is length times width.',
      ),
      wordProblem(
        id: 'wxb81',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Area in a story',
        question:
            'A parallelogram shaped garden plot has a base of 14 m and a height of 3 m. What is its area in square metres?',
        answerValue: 42,
        steps: [
          'The area of a parallelogram is base times height.',
          '14 × 3 = 42.',
          'The plot has an area of 42 square metres.',
        ],
        hint: 'For a parallelogram, multiply base by height.',
      ),
      // Dividing decimals in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb82',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'Gia pours 7.2 litres of juice equally into 8 bottles. How many litres are in each bottle?',
        answerValue: 0.9,
        steps: [
          'Divide the total juice by the number of bottles.',
          '7.2 ÷ 8 = 0.9.',
          'Each bottle holds 0.9 litres.',
        ],
        hint: 'Divide the total by the number of bottles.',
      ),
      wordProblem(
        id: 'wxb83',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'A bag of rice weighs 5.6 kg. Hal splits it equally into 7 bags. How many kilograms are in each bag?',
        answerValue: 0.8,
        steps: [
          'Divide the weight by the number of bags.',
          '5.6 ÷ 7 = 0.8.',
          'Each bag holds 0.8 kg.',
        ],
        hint: 'Divide the total weight by 7.',
      ),
      wordProblem(
        id: 'wxb84',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'Four friends share a pizza bill of \$19.60 equally. How much does each friend pay?',
        answerValue: 4.9,
        answerText: '\$4.90',
        steps: [
          'Divide the bill by the number of friends.',
          '\$19.60 ÷ 4 = \$4.90.',
          'Each friend pays \$4.90.',
        ],
        hint: 'Divide the bill by 4.',
      ),
      wordProblem(
        id: 'wxb85',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'A ribbon 9.6 m long is cut into 4 equal bows. How long is the ribbon in each bow, in metres?',
        answerValue: 2.4,
        steps: [
          'Divide the length by the number of bows.',
          '9.6 ÷ 4 = 2.4.',
          'Each bow uses 2.4 m of ribbon.',
        ],
        hint: 'Divide the total length by 4.',
      ),
      wordProblem(
        id: 'wxb86',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'Ivy shares 3.75 kg of trail mix equally among 5 hikers. How many kilograms does each hiker get?',
        answerValue: 0.75,
        steps: [
          'Divide the total weight by the number of hikers.',
          '3.75 ÷ 5 = 0.75.',
          'Each hiker gets 0.75 kg.',
        ],
        hint: 'Divide the total by 5.',
      ),
      wordProblem(
        id: 'wxb87',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'Jay cycles 12.6 km over 3 days, riding the same distance each day. How many kilometres does he ride each day?',
        answerValue: 4.2,
        steps: [
          'Divide the total distance by the number of days.',
          '12.6 ÷ 3 = 4.2.',
          'Jay rides 4.2 km each day.',
        ],
        hint: 'Divide the total distance by 3.',
      ),
      wordProblem(
        id: 'wxb88',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'A rope 8.4 m long is cut into 6 equal jump ropes. How long is each jump rope in metres?',
        answerValue: 1.4,
        steps: [
          'Divide the length by the number of ropes.',
          '8.4 ÷ 6 = 1.4.',
          'Each jump rope is 1.4 m long.',
        ],
        hint: 'Divide the total length by 6.',
      ),
      wordProblem(
        id: 'wxb89',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'Kim fills 5 jars from 15.5 litres of honey, putting the same amount in each jar. How many litres go into each jar?',
        answerValue: 3.1,
        steps: [
          'Divide the honey by the number of jars.',
          '15.5 ÷ 5 = 3.1.',
          'Each jar gets 3.1 litres.',
        ],
        hint: 'Divide the total by the number of jars.',
      ),
      wordProblem(
        id: 'wxb90',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Dividing decimals in a story',
        question:
            'A plank 2.7 m long is sawed into 9 equal pieces. How long is each piece in metres?',
        answerValue: 0.3,
        steps: [
          'Divide the length by the number of pieces.',
          '2.7 ÷ 9 = 0.3.',
          'Each piece is 0.3 m long.',
        ],
        hint: 'Divide the total length by 9.',
      ),
      // Fractions in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb91',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A recipe needs 3/4 cup of milk for one batch of pancakes. How many cups are needed for 4 batches?',
        answerValue: 3,
        steps: [
          'Four batches need 4 times as much milk.',
          '4 × 3/4 = 12/4.',
          '12/4 = 3, so 3 cups are needed.',
        ],
        hint: 'Multiply the amount by the number of batches.',
      ),
      wordProblem(
        id: 'wxb92',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A trail is 12 km long. Liam walks 2/3 of the trail before lunch. How many kilometres has he walked?',
        answerValue: 8,
        steps: [
          'One third of 12 is 12 ÷ 3 = 4.',
          'Two thirds is 2 × 4 = 8.',
          'Liam has walked 8 km.',
        ],
        hint: 'Find one third first, then take two of them.',
      ),
      wordProblem(
        id: 'wxb93',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A class has 30 students. 5/6 of them bring a lunch from home. How many students bring a lunch?',
        answerValue: 25,
        steps: [
          'One sixth of 30 is 30 ÷ 6 = 5.',
          'Five sixths is 5 × 5 = 25.',
          '25 students bring a lunch.',
        ],
        hint: 'Find one sixth first, then take five of them.',
      ),
      wordProblem(
        id: 'wxb94',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A water tank holds 40 litres. Mia uses 3/8 of the water on her garden. How many litres does she use?',
        answerValue: 15,
        steps: [
          'One eighth of 40 is 40 ÷ 8 = 5.',
          'Three eighths is 3 × 5 = 15.',
          'Mia uses 15 litres.',
        ],
        hint: 'Find one eighth first, then take three of them.',
      ),
      wordProblem(
        id: 'wxb95',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'Noah has 45 minutes of homework time. He spends 2/5 of it on maths. How many minutes does he spend on maths?',
        answerValue: 18,
        steps: [
          'One fifth of 45 is 45 ÷ 5 = 9.',
          'Two fifths is 2 × 9 = 18.',
          'Noah spends 18 minutes on maths.',
        ],
        hint: 'Find one fifth first, then take two of them.',
      ),
      wordProblem(
        id: 'wxb96',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A pizza has 9 equal slices. Ola eats 1/3 of the pizza. How many slices does she eat?',
        answerValue: 3,
        steps: [
          'One third means divide by 3.',
          '9 ÷ 3 = 3.',
          'Ola eats 3 slices.',
        ],
        hint: 'Divide the slices into 3 equal parts.',
      ),
      wordProblem(
        id: 'wxb97',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A ribbon is 18 m long. Pam uses 5/6 of it for decorations. How many metres does she use?',
        answerValue: 15,
        steps: [
          'One sixth of 18 is 18 ÷ 6 = 3.',
          'Five sixths is 5 × 3 = 15.',
          'Pam uses 15 m of ribbon.',
        ],
        hint: 'Find one sixth first, then take five of them.',
      ),
      wordProblem(
        id: 'wxb98',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'A game is worth 60 points. Sam earns 7/10 of the points. How many points does he earn?',
        answerValue: 42,
        steps: [
          'One tenth of 60 is 60 ÷ 10 = 6.',
          'Seven tenths is 7 × 6 = 42.',
          'Sam earns 42 points.',
        ],
        hint: 'Find one tenth first, then take seven of them.',
      ),
      wordProblem(
        id: 'wxb99',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Fractions in a story',
        question:
            'Each loaf of bread needs 3/4 kg of flour. Sara bakes 8 loaves. How many kilograms of flour does she need?',
        answerValue: 6,
        steps: [
          'Eight loaves need 8 times as much flour.',
          '8 × 3/4 = 24/4.',
          '24/4 = 6, so she needs 6 kg of flour.',
        ],
        hint: 'Multiply the amount by the number of loaves.',
      ),
      // Integers in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb100',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'The temperature was ${minus}6°C at dawn. By midday it rose 11 degrees. What is the temperature at midday?',
        answerValue: 5,
        answerText: '5°C',
        steps: [
          'Start at ${minus}6 on a number line.',
          'Rising 11 degrees moves 11 steps to the right.',
          '${minus}6 + 11 = 5, so the temperature at midday is 5°C.',
        ],
        hint: 'Rising means moving to the right on the number line.',
      ),
      wordProblem(
        id: 'wxb101',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'A diver is 12 m below the surface, written as ${minus}12 m. She swims up 5 m. What is her new position in metres?',
        answerValue: -7,
        answerText: '${minus}7',
        steps: [
          'Start at ${minus}12 on a number line.',
          'Swimming up 5 m moves 5 steps to the right.',
          '${minus}12 + 5 = ${minus}7, so her new position is ${minus}7 m.',
        ],
        hint: 'Moving up adds to the position.',
      ),
      wordProblem(
        id: 'wxb102',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'Sofia has \$40 in her account. She spends \$55 on skates. What is her account balance in dollars?',
        answerValue: -15,
        answerText: '\$${minus}15',
        steps: [
          'Start at \$40.',
          'Spending \$55 takes away more than she has: 40 $minus 55 = ${minus}15.',
          'Her account balance is \$${minus}15.',
        ],
        hint: 'Subtract the spend from the starting balance.',
      ),
      wordProblem(
        id: 'wxb103',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'A golfer is 2 under par, written as ${minus}2. She scores 4 more under par on the next holes. What is her score now?',
        answerValue: -6,
        answerText: '${minus}6',
        steps: [
          'Start at ${minus}2 on a number line.',
          'Scoring 4 more under par moves 4 steps to the left.',
          '${minus}2 $minus 4 = ${minus}6, so her score is ${minus}6.',
        ],
        hint: 'Under par moves the score to the left.',
      ),
      wordProblem(
        id: 'wxb104',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'The temperature is ${minus}9°C at night. It drops 4 more degrees before morning. What is the temperature in the morning?',
        answerValue: -13,
        answerText: '${minus}13°C',
        steps: [
          'Start at ${minus}9 on a number line.',
          'Dropping 4 degrees moves 4 steps to the left.',
          '${minus}9 $minus 4 = ${minus}13, so the temperature is ${minus}13°C.',
        ],
        hint: 'Dropping means moving to the left on the number line.',
      ),
      wordProblem(
        id: 'wxb105',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'An elevator starts at ground level, goes down 3 floors, then up 8 floors. What floor is it on now, counting ground as 0?',
        answerValue: 5,
        steps: [
          'Going down 3 floors puts it at ${minus}3.',
          'Going up 8 floors: ${minus}3 + 8 = 5.',
          'The elevator is on floor 5.',
        ],
        hint: 'Down is negative and up is positive.',
      ),
      wordProblem(
        id: 'wxb106',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'Zoe owes her brother \$20, written as ${minus}20. She pays him \$12. What is her balance with him in dollars?',
        answerValue: -8,
        answerText: '\$${minus}8',
        steps: [
          'Start at ${minus}20.',
          'Paying \$12 moves the balance up: ${minus}20 + 12 = ${minus}8.',
          'Her balance is \$${minus}8, so she still owes \$8.',
        ],
        hint: 'Paying a debt moves the balance toward zero.',
      ),
      wordProblem(
        id: 'wxb107',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'A freezer is set at ${minus}18°C. The setting is raised by 6 degrees. What is the new freezer temperature?',
        answerValue: -12,
        answerText: '${minus}12°C',
        steps: [
          'Start at ${minus}18 on a number line.',
          'Raising the setting moves 6 steps to the right.',
          '${minus}18 + 6 = ${minus}12, so the freezer is at ${minus}12°C.',
        ],
        hint: 'Raising means moving to the right on the number line.',
      ),
      wordProblem(
        id: 'wxb108',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'Ethan starts a board game at 0 points. He loses 15 points on one turn, then gains 20 points on the next. How many points does he have?',
        answerValue: 5,
        steps: [
          'Losing 15 points puts him at 0 $minus 15 = ${minus}15.',
          'Gaining 20 points: ${minus}15 + 20 = 5.',
          'Ethan has 5 points.',
        ],
        hint: 'Losses are negative and gains are positive.',
      ),
      // Percent off in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb109',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A video game costs \$60. It is on sale for 20% off. How much money is saved?',
        answerValue: 12,
        answerText: '\$12',
        steps: [
          '20% of \$60 is 0.20 × 60 = \$12.',
          'The amount taken off is \$12.',
          '\$12 is saved.',
        ],
        hint: 'Find 20% of the price.',
      ),
      wordProblem(
        id: 'wxb110',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'Shoes cost \$80. They are on sale for 15% off. What is the sale price?',
        answerValue: 68,
        answerText: '\$68',
        steps: [
          '15% of \$80 is 0.15 × 80 = \$12.',
          'Take it off the price: \$80 $minus \$12 = \$68.',
          'The sale price is \$68.',
        ],
        hint: 'Find the discount, then subtract it.',
      ),
      wordProblem(
        id: 'wxb111',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A book costs \$25. It is on sale for 40% off. How much money is saved?',
        answerValue: 10,
        answerText: '\$10',
        steps: [
          '40% of \$25 is 0.40 × 25 = \$10.',
          'The amount taken off is \$10.',
          '\$10 is saved.',
        ],
        hint: 'Find 40% of the price.',
      ),
      wordProblem(
        id: 'wxb112',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A winter jacket costs \$120. It is on sale for 30% off. What is the sale price?',
        answerValue: 84,
        answerText: '\$84',
        steps: [
          '30% of \$120 is 0.30 × 120 = \$36.',
          'Take it off the price: \$120 $minus \$36 = \$84.',
          'The sale price is \$84.',
        ],
        hint: 'Find the discount, then subtract it.',
      ),
      wordProblem(
        id: 'wxb113',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A cap costs \$50. It is on sale for 10% off. How much money is saved?',
        answerValue: 5,
        answerText: '\$5',
        steps: [
          '10% means one tenth.',
          'One tenth of \$50 is \$50 ÷ 10 = \$5.',
          '\$5 is saved.',
        ],
        hint: '10% is one tenth of the price.',
      ),
      wordProblem(
        id: 'wxb114',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A bike costs \$200. It is on sale for 25% off. What is the sale price?',
        answerValue: 150,
        answerText: '\$150',
        steps: [
          '25% means one quarter, and one quarter of \$200 is \$50.',
          'Take it off the price: \$200 $minus \$50 = \$150.',
          'The sale price is \$150.',
        ],
        hint: '25% is one quarter of the price.',
      ),
      wordProblem(
        id: 'wxb115',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A shirt costs \$35. It is on sale for 20% off. How much money is saved?',
        answerValue: 7,
        answerText: '\$7',
        steps: [
          '20% of \$35 is 0.20 × 35 = \$7.',
          'The amount taken off is \$7.',
          '\$7 is saved.',
        ],
        hint: 'Find 20% of the price.',
      ),
      wordProblem(
        id: 'wxb116',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'Boots cost \$90. They are on sale for 50% off. What is the sale price?',
        answerValue: 45,
        answerText: '\$45',
        steps: [
          '50% means one half, and one half of \$90 is \$45.',
          'Take it off the price: \$90 $minus \$45 = \$45.',
          'The sale price is \$45.',
        ],
        hint: '50% is one half of the price.',
      ),
      wordProblem(
        id: 'wxb117',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Percent off in a story',
        question:
            'A tablet costs \$150. It is on sale for 10% off. How much money is saved?',
        answerValue: 15,
        answerText: '\$15',
        steps: [
          '10% means one tenth.',
          'One tenth of \$150 is \$150 ÷ 10 = \$15.',
          '\$15 is saved.',
        ],
        hint: '10% is one tenth of the price.',
      ),
      // Ratios in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb118',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'Juice is mixed with a ratio of concentrate to water of 1:4. If 20 cups of water are used, how many cups of concentrate are needed?',
        answerValue: 5,
        steps: [
          '4 parts is 20 cups, so 1 part is 20 ÷ 4 = 5 cups.',
          'The concentrate is 1 part.',
          '5 cups of concentrate are needed.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb119',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'The ratio of boys to girls in a choir is 3:5. There are 25 girls. How many boys are in the choir?',
        answerValue: 15,
        steps: [
          '5 parts is 25, so 1 part is 25 ÷ 5 = 5.',
          '3 parts is 3 × 5 = 15.',
          'There are 15 boys in the choir.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb120',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'Orange paint is made with red and yellow paint in the ratio 2:5. If 8 litres of red paint are used, how many litres of yellow paint are needed?',
        answerValue: 20,
        steps: [
          '2 parts is 8 litres, so 1 part is 8 ÷ 2 = 4 litres.',
          '5 parts is 5 × 4 = 20 litres.',
          '20 litres of yellow paint are needed.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb121',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'At a shelter, the ratio of dogs to cats is 4:3. There are 16 dogs. How many cats are there?',
        answerValue: 12,
        steps: [
          '4 parts is 16, so 1 part is 16 ÷ 4 = 4.',
          '3 parts is 3 × 4 = 12.',
          'There are 12 cats.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb122',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'A recipe mixes flour and sugar in the ratio 5:2. If 30 cups of flour are used, how many cups of sugar are needed?',
        answerValue: 12,
        steps: [
          '5 parts is 30 cups, so 1 part is 30 ÷ 5 = 6 cups.',
          '2 parts is 2 × 6 = 12 cups.',
          '12 cups of sugar are needed.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb123',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'A hockey team has wins and losses in the ratio 5:3. The team has 20 wins. How many losses does it have?',
        answerValue: 12,
        steps: [
          '5 parts is 20, so 1 part is 20 ÷ 5 = 4.',
          '3 parts is 3 × 4 = 12.',
          'The team has 12 losses.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb124',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'The ratio of teachers to students on a trip is 1:6. There are 7 teachers. How many students are on the trip?',
        answerValue: 42,
        steps: [
          '1 part is 7 teachers.',
          '6 parts is 6 × 7 = 42.',
          'There are 42 students on the trip.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb125',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'Beads on a bracelet follow a ratio of blue to white of 3:7. There are 35 white beads. How many blue beads are there?',
        answerValue: 15,
        steps: [
          '7 parts is 35, so 1 part is 35 ÷ 7 = 5.',
          '3 parts is 3 × 5 = 15.',
          'There are 15 blue beads.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      wordProblem(
        id: 'wxb126',
        grade: GradeLevel.six,
        strand: Strand.number,
        topic: 'Ratios in a story',
        question:
            'At a movie night, the ratio of adults to kids is 2:9. There are 27 kids. How many adults are there?',
        answerValue: 6,
        steps: [
          '9 parts is 27, so 1 part is 27 ÷ 9 = 3.',
          '2 parts is 2 × 3 = 6.',
          'There are 6 adults.',
        ],
        hint: 'Find what one part is worth first.',
      ),
      // Saving in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb127',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Ana saves \$12 a week for a \$96 game. How many weeks until she has enough?',
        answerValue: 8,
        steps: [
          'Divide the cost by the weekly savings.',
          '\$96 ÷ \$12 = 8.',
          'Ana needs 8 weeks.',
        ],
        hint: 'Divide the big number by the small weekly number.',
      ),
      wordProblem(
        id: 'wxb128',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Ben has \$45 saved and adds \$9 a week. His goal is \$90. How many more weeks does he need?',
        answerValue: 5,
        steps: [
          'He still needs \$90 $minus \$45 = \$45.',
          'Divide by his weekly savings: \$45 ÷ \$9 = 5.',
          'Ben needs 5 more weeks.',
        ],
        hint: 'Find how much is left to save first.',
      ),
      wordProblem(
        id: 'wxb129',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Cara saves \$25 a week. How much will she have saved after 14 weeks?',
        answerValue: 350,
        answerText: '\$350',
        steps: [
          'Multiply the weekly savings by the number of weeks.',
          '14 × \$25 = \$350.',
          'Cara will have saved \$350.',
        ],
        hint: 'Multiply the weekly amount by the weeks.',
      ),
      wordProblem(
        id: 'wxb130',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Dan wants a \$240 kayak and saves \$30 a week. How many weeks until he can buy it?',
        answerValue: 8,
        steps: [
          'Divide the cost by the weekly savings.',
          '\$240 ÷ \$30 = 8.',
          'Dan needs 8 weeks.',
        ],
        hint: 'Divide the big number by the small weekly number.',
      ),
      wordProblem(
        id: 'wxb131',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Emma earns \$40 a week and spends \$28 a week. The rest goes into savings. How much does she save in 6 weeks?',
        answerValue: 72,
        answerText: '\$72',
        steps: [
          'Each week she saves \$40 $minus \$28 = \$12.',
          'Over 6 weeks: 6 × \$12 = \$72.',
          'Emma saves \$72 in 6 weeks.',
        ],
        hint: 'Find the weekly savings first, then multiply.',
      ),
      wordProblem(
        id: 'wxb132',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Finn has \$130 saved toward a \$310 bike. He saves \$20 a week. How many weeks until he can buy the bike?',
        answerValue: 9,
        steps: [
          'He still needs \$310 $minus \$130 = \$180.',
          'Divide by his weekly savings: \$180 ÷ \$20 = 9.',
          'Finn needs 9 weeks.',
        ],
        hint: 'Find how much is left to save first.',
      ),
      wordProblem(
        id: 'wxb133',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Gia puts \$7 a day into a jar. How much money is in the jar after 9 days?',
        answerValue: 63,
        answerText: '\$63',
        steps: [
          'Multiply the daily amount by the number of days.',
          '9 × \$7 = \$63.',
          'There is \$63 in the jar.',
        ],
        hint: 'Multiply the daily amount by the days.',
      ),
      wordProblem(
        id: 'wxb134',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Hal saves \$11 a week and his sister saves \$14 a week. How much do they save together in 4 weeks?',
        answerValue: 100,
        answerText: '\$100',
        steps: [
          'Together they save \$11 + \$14 = \$25 a week.',
          'Over 4 weeks: 4 × \$25 = \$100.',
          'They save \$100 together in 4 weeks.',
        ],
        hint: 'Add their weekly savings first.',
      ),
      wordProblem(
        id: 'wxb135',
        grade: GradeLevel.six,
        strand: Strand.financial,
        topic: 'Saving in a story',
        question:
            'Ivy has \$275 saved toward a \$500 laptop. She saves \$25 a week. How many weeks until she can buy it?',
        answerValue: 9,
        steps: [
          'She still needs \$500 $minus \$275 = \$225.',
          'Divide by her weekly savings: \$225 ÷ \$25 = 9.',
          'Ivy needs 9 weeks.',
        ],
        hint: 'Find how much is left to save first.',
      ),
      // Volume in a story, grade 6, 9 new items.
      wordProblem(
        id: 'wxb136',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A storage box is 6 cm long, 3 cm wide, and 2 cm high. What is its volume in cubic centimetres?',
        answerValue: 36,
        steps: [
          'Volume is length times width times height.',
          '6 × 3 × 2 = 36.',
          'The volume is 36 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb137',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A fish tank is 10 cm long, 4 cm wide, and 5 cm deep. What is its volume in cubic centimetres?',
        answerValue: 200,
        steps: [
          'Volume is length times width times depth.',
          '10 × 4 × 5 = 200.',
          'The volume is 200 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb138',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A crate is a cube with sides of 8 cm. What is its volume in cubic centimetres?',
        answerValue: 512,
        steps: [
          'A cube multiplies the same side three times.',
          '8 × 8 × 8 = 512.',
          'The volume is 512 cubic centimetres.',
        ],
        hint: 'Multiply the side by itself three times.',
      ),
      wordProblem(
        id: 'wxb139',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'Jay packs a gift box that is 12 cm long, 5 cm wide, and 3 cm high. What is the volume of the box in cubic centimetres?',
        answerValue: 180,
        steps: [
          'Volume is length times width times height.',
          '12 × 5 × 3 = 180.',
          'The volume is 180 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb140',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A planter is 9 cm long, 3 cm wide, and 3 cm deep. What is its volume in cubic centimetres?',
        answerValue: 81,
        steps: [
          'Volume is length times width times depth.',
          '9 × 3 × 3 = 81.',
          'The volume is 81 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb141',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A suitcase is 7 cm long, 4 cm wide, and 2 cm high. What is its volume in cubic centimetres?',
        answerValue: 56,
        steps: [
          'Volume is length times width times height.',
          '7 × 4 × 2 = 56.',
          'The volume is 56 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb142',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A freezer is 15 cm long, 10 cm wide, and 6 cm high. What is its volume in cubic centimetres?',
        answerValue: 900,
        steps: [
          'Volume is length times width times height.',
          '15 × 10 × 6 = 900.',
          'The volume is 900 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb143',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'Workers dig a hole for a pool that is 5 m long, 4 m wide, and 2 m deep. What is the volume of the hole in cubic metres?',
        answerValue: 40,
        steps: [
          'Volume is length times width times depth.',
          '5 × 4 × 2 = 40.',
          'The volume is 40 cubic metres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb144',
        grade: GradeLevel.six,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A brick is 20 cm long, 10 cm wide, and 5 cm high. What is its volume in cubic centimetres?',
        answerValue: 1000,
        steps: [
          'Volume is length times width times height.',
          '20 × 10 × 5 = 1000.',
          'The volume is 1000 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      // ================= Grade 7 =================
      // Circumference in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb145',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A round table has a diameter of 20 cm. Use pi = 3.14. What is its circumference in centimetres?',
        answerValue: 62.8,
        steps: [
          'Circumference is pi times diameter.',
          '3.14 × 20 = 62.8.',
          'The circumference is 62.8 cm.',
        ],
        hint: 'Multiply pi by the diameter.',
      ),
      wordProblem(
        id: 'wxb146',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A bicycle tire has a radius of 5 dm. Use pi = 3.14. What is the circumference of the tire in decimetres?',
        answerValue: 31.4,
        steps: [
          'Circumference is 2 times pi times radius.',
          '2 × 3.14 × 5 = 31.4.',
          'The circumference is 31.4 dm.',
        ],
        hint: 'With a radius, double it or use 2 times pi times r.',
      ),
      wordProblem(
        id: 'wxb147',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'Kim measures around a tree trunk with a diameter of 8 dm. Use pi = 3.14. What is the distance around the trunk in decimetres?',
        answerValue: 25.12,
        steps: [
          'Circumference is pi times diameter.',
          '3.14 × 8 = 25.12.',
          'The distance around the trunk is 25.12 dm.',
        ],
        hint: 'Multiply pi by the diameter.',
      ),
      wordProblem(
        id: 'wxb148',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A circular running track has a radius of 12 m. Use pi = 3.14. How long is one lap of the track in metres?',
        answerValue: 75.36,
        steps: [
          'Circumference is 2 times pi times radius.',
          '2 × 3.14 × 12 = 75.36.',
          'One lap is 75.36 m.',
        ],
        hint: 'With a radius, use 2 times pi times r.',
      ),
      wordProblem(
        id: 'wxb149',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A wheel has a diameter of 50 cm. Use pi = 3.14. How far does the wheel roll in one full turn, in centimetres?',
        answerValue: 157,
        steps: [
          'One full turn rolls out the circumference.',
          'Circumference is pi times diameter: 3.14 × 50 = 157.',
          'The wheel rolls 157 cm in one turn.',
        ],
        hint: 'One turn is exactly the circumference.',
      ),
      wordProblem(
        id: 'wxb150',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A round garden has a radius of 7 m. Use pi = 3.14. How much fencing is needed to go all the way around it, in metres?',
        answerValue: 43.96,
        steps: [
          'The fencing follows the circumference.',
          '2 × 3.14 × 7 = 43.96.',
          '43.96 m of fencing is needed.',
        ],
        hint: 'With a radius, use 2 times pi times r.',
      ),
      wordProblem(
        id: 'wxb151',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'Liam puts a ribbon around a round gift box with a diameter of 15 cm. Use pi = 3.14. How long is the ribbon in centimetres?',
        answerValue: 47.1,
        steps: [
          'The ribbon follows the circumference.',
          '3.14 × 15 = 47.1.',
          'The ribbon is 47.1 cm long.',
        ],
        hint: 'Multiply pi by the diameter.',
      ),
      wordProblem(
        id: 'wxb152',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A coin has a radius of 2 cm. Use pi = 3.14. What is the circumference of the coin in centimetres?',
        answerValue: 12.56,
        steps: [
          'Circumference is 2 times pi times radius.',
          '2 × 3.14 × 2 = 12.56.',
          'The circumference is 12.56 cm.',
        ],
        hint: 'With a radius, use 2 times pi times r.',
      ),
      wordProblem(
        id: 'wxb153',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Circumference in a story',
        question:
            'A circular pond has a diameter of 30 m. Use pi = 3.14. What is the distance around the pond in metres?',
        answerValue: 94.2,
        steps: [
          'Circumference is pi times diameter.',
          '3.14 × 30 = 94.2.',
          'The distance around the pond is 94.2 m.',
        ],
        hint: 'Multiply pi by the diameter.',
      ),
      // Equation in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb154',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Mia buys 3 notebooks and a \$4 pen. She spends \$19 in all. The notebooks cost the same amount each. If x is the cost of one notebook, then 3x + 4 = 19. What is x?',
        answerValue: 5,
        steps: [
          'Subtract 4 from both sides: 3x = 15.',
          'Divide both sides by 3: x = 5.',
          'x = 5, so one notebook costs \$5.',
        ],
        hint: 'Undo the addition first, then the multiplication.',
      ),
      wordProblem(
        id: 'wxb155',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Noah thinks of a number, doubles it, and then subtracts 3 to get 11, so 2x $minus 3 = 11. What is the number x?',
        answerValue: 7,
        steps: [
          'Add 3 to both sides: 2x = 14.',
          'Divide both sides by 2: x = 7.',
          'x = 7.',
        ],
        hint: 'Undo the subtraction first, then the multiplication.',
      ),
      wordProblem(
        id: 'wxb156',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'A gym charges a \$10 sign up fee plus x dollars per month. Ola pays \$45 for 5 months plus the fee, so 5x + 10 = 45. What is x?',
        answerValue: 7,
        steps: [
          'Subtract 10 from both sides: 5x = 35.',
          'Divide both sides by 5: x = 7.',
          'x = 7, so the gym charges \$7 per month.',
        ],
        hint: 'Undo the addition first, then the multiplication.',
      ),
      wordProblem(
        id: 'wxb157',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Pam cuts a ribbon into 4 equal pieces and has 3 cm left over from a ribbon of x cm, and each piece is 5 cm, so x ÷ 4 + 3 = 8. What is x?',
        answerValue: 20,
        steps: [
          'Subtract 3 from both sides: x ÷ 4 = 5.',
          'Multiply both sides by 4: x = 20.',
          'x = 20, so the ribbon was 20 cm.',
        ],
        hint: 'Undo the addition first, then the division.',
      ),
      wordProblem(
        id: 'wxb158',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Two plant stands hold the same number of pots. One stand is described by 4x $minus 6 and the other by 2x + 8, and they are equal. Solve 4x $minus 6 = 2x + 8. What is x?',
        answerValue: 7,
        steps: [
          'Subtract 2x from both sides: 2x $minus 6 = 8.',
          'Add 6 to both sides: 2x = 14.',
          'Divide both sides by 2: x = 7.',
        ],
        hint: 'Get all the x terms on one side first.',
      ),
      wordProblem(
        id: 'wxb159',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Sam buys 6 identical key chains and a \$2 gift bag, spending \$38 in all. If x is the cost of one key chain, then 6x + 2 = 38. What is x?',
        answerValue: 6,
        steps: [
          'Subtract 2 from both sides: 6x = 36.',
          'Divide both sides by 6: x = 6.',
          'x = 6, so one key chain costs \$6.',
        ],
        hint: 'Undo the addition first, then the multiplication.',
      ),
      wordProblem(
        id: 'wxb160',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'A plumber charges for 2 visits. The total bill follows 2(x + 3) = 20, where x is the cost of one visit in dollars before a \$3 parts fee. What is x?',
        answerValue: 7,
        steps: [
          'Divide both sides by 2: x + 3 = 10.',
          'Subtract 3 from both sides: x = 7.',
          'x = 7, so one visit costs \$7 before the fee.',
        ],
        hint: 'Undo the multiplication outside the brackets first.',
      ),
      wordProblem(
        id: 'wxb161',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Two water tanks drain at different rates. Their levels are equal when 9x $minus 5 = 4x + 20, where x is the number of hours. What is x?',
        answerValue: 5,
        steps: [
          'Subtract 4x from both sides: 5x $minus 5 = 20.',
          'Add 5 to both sides: 5x = 25.',
          'Divide both sides by 5: x = 5.',
        ],
        hint: 'Get all the x terms on one side first.',
      ),
      wordProblem(
        id: 'wxb162',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Equation in a story',
        question:
            'Sara splits a prize of x dollars into 3 equal shares and spends \$2 of her share, leaving \$4, so x ÷ 3 $minus 2 = 4. What is x?',
        answerValue: 18,
        steps: [
          'Add 2 to both sides: x ÷ 3 = 6.',
          'Multiply both sides by 3: x = 18.',
          'x = 18, so the prize was \$18.',
        ],
        hint: 'Undo the subtraction first, then the division.',
      ),
      // Integers in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb163',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'The temperature is ${minus}4°C in the evening. Overnight it drops 9 degrees. What is the temperature in the morning?',
        answerValue: -13,
        answerText: '${minus}13°C',
        steps: [
          'Start at ${minus}4 on a number line.',
          'Dropping 9 degrees moves 9 steps to the left.',
          '${minus}4 $minus 9 = ${minus}13, so the temperature is ${minus}13°C.',
        ],
        hint: 'Dropping means moving to the left on the number line.',
      ),
      wordProblem(
        id: 'wxb164',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'A submarine is at ${minus}120 m. It rises 45 m to avoid a reef. What is its new depth in metres?',
        answerValue: -75,
        answerText: '${minus}75',
        steps: [
          'Start at ${minus}120.',
          'Rising 45 m adds 45: ${minus}120 + 45 = ${minus}75.',
          'Its new depth is ${minus}75 m.',
        ],
        hint: 'Rising adds to the depth value.',
      ),
      wordProblem(
        id: 'wxb165',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'An account balance is $minus\$30 after a fee. A deposit of \$50 is made. What is the balance now in dollars?',
        answerValue: 20,
        answerText: '\$20',
        steps: [
          'Start at ${minus}30.',
          'Add the deposit: ${minus}30 + 50 = 20.',
          'The balance is \$20.',
        ],
        hint: 'Add the deposit to the starting balance.',
      ),
      wordProblem(
        id: 'wxb166',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'Each day the temperature in a cold snap falls by 6 degrees. What is the total change after 4 days, in degrees?',
        answerValue: -24,
        answerText: '${minus}24',
        steps: [
          'A fall of 6 degrees is ${minus}6 per day.',
          'Multiply by the days: ${minus}6 × 4 = ${minus}24.',
          'The total change is ${minus}24 degrees.',
        ],
        hint: 'Multiply the daily change by the number of days.',
      ),
      wordProblem(
        id: 'wxb167',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'An elevator is on floor 3. It goes down 5 floors to the parking levels. What floor is it on, counting ground as 0?',
        answerValue: -2,
        answerText: '${minus}2',
        steps: [
          'Start at floor 3.',
          'Going down 5 floors: 3 $minus 5 = ${minus}2.',
          'The elevator is on floor ${minus}2.',
        ],
        hint: 'Down means subtract.',
      ),
      wordProblem(
        id: 'wxb168',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'In a game, Sofia gains 18 points, then loses 25 points. What is her net change in points?',
        answerValue: -7,
        answerText: '${minus}7',
        steps: [
          'Write the gain as +18 and the loss as ${minus}25.',
          'Add them: 18 + (${minus}25) = ${minus}7.',
          'Her net change is ${minus}7 points.',
        ],
        hint: 'Add the signed changes together.',
      ),
      wordProblem(
        id: 'wxb169',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'The temperature is ${minus}15°C. It rises 9 degrees in the sun, then drops 3 degrees in the shade. What is the temperature now?',
        answerValue: -9,
        answerText: '${minus}9°C',
        steps: [
          'Rise first: ${minus}15 + 9 = ${minus}6.',
          'Then the drop: ${minus}6 $minus 3 = ${minus}9.',
          'The temperature is ${minus}9°C.',
        ],
        hint: 'Work through the changes one at a time.',
      ),
      wordProblem(
        id: 'wxb170',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'A debt of \$48 is paid off in 6 equal weekly payments. By how many dollars does the balance go up each week?',
        answerValue: 8,
        answerText: '\$8',
        steps: [
          'The balance starts at $minus\$48 and must reach 0.',
          'It must rise \$48 in total, split into 6 equal rises: 48 ÷ 6 = 8.',
          'The balance goes up by \$8 each week.',
        ],
        hint: 'Divide the total debt by the number of payments.',
      ),
      wordProblem(
        id: 'wxb171',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Integers in a story',
        question:
            'A glacier shrinks by 2 m every year. What is the total change in its length after 7 years, in metres?',
        answerValue: -14,
        answerText: '${minus}14',
        steps: [
          'Shrinking by 2 m is ${minus}2 per year.',
          'Multiply by the years: ${minus}2 × 7 = ${minus}14.',
          'The total change is ${minus}14 m.',
        ],
        hint: 'Multiply the yearly change by the number of years.',
      ),
      // Interest in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb172',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'A savings account has \$400. It earns 3% simple interest in one year. How much interest is earned?',
        answerValue: 12,
        answerText: '\$12',
        steps: [
          'Interest is the principal times the rate.',
          '\$400 × 3% = \$400 × 0.03 = \$12.',
          'The interest earned is \$12.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb173',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'Zoe deposits \$600 in an account paying 5% simple interest for one year. How much interest does she earn?',
        answerValue: 30,
        answerText: '\$30',
        steps: [
          'Interest is the principal times the rate.',
          '\$600 × 5% = \$600 × 0.05 = \$30.',
          'The interest earned is \$30.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb174',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'A bank account holds \$150 and earns 2% simple interest in one year. How much interest is earned?',
        answerValue: 3,
        answerText: '\$3',
        steps: [
          'Interest is the principal times the rate.',
          '\$150 × 2% = \$150 × 0.02 = \$3.',
          'The interest earned is \$3.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb175',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'Ethan invests \$1000 at 4.5% simple interest for one year. How much interest does he earn?',
        answerValue: 45,
        answerText: '\$45',
        steps: [
          'Interest is the principal times the rate.',
          '\$1000 × 4.5% = \$1000 × 0.045 = \$45.',
          'The interest earned is \$45.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb176',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'Eve keeps \$350 in an account that pays 6% simple interest in one year. How much interest does the account earn?',
        answerValue: 21,
        answerText: '\$21',
        steps: [
          'Interest is the principal times the rate.',
          '\$350 × 6% = \$350 × 0.06 = \$21.',
          'The interest earned is \$21.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb177',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'A deposit of \$800 earns 2.5% simple interest in one year. How much interest is earned?',
        answerValue: 20,
        answerText: '\$20',
        steps: [
          'Interest is the principal times the rate.',
          '\$800 × 2.5% = \$800 × 0.025 = \$20.',
          'The interest earned is \$20.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb178',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'Finn lends his savings of \$1200 to a credit union at 3% simple interest for one year. How much interest does he earn?',
        answerValue: 36,
        answerText: '\$36',
        steps: [
          'Interest is the principal times the rate.',
          '\$1200 × 3% = \$1200 × 0.03 = \$36.',
          'The interest earned is \$36.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb179',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'An account with \$500 earns 7% simple interest in one year. How much interest is earned?',
        answerValue: 35,
        answerText: '\$35',
        steps: [
          'Interest is the principal times the rate.',
          '\$500 × 7% = \$500 × 0.07 = \$35.',
          'The interest earned is \$35.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      wordProblem(
        id: 'wxb180',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Interest in a story',
        question:
            'Gia saves \$240 in an account paying 5% simple interest for one year. How much interest does she earn?',
        answerValue: 12,
        answerText: '\$12',
        steps: [
          'Interest is the principal times the rate.',
          '\$240 × 5% = \$240 × 0.05 = \$12.',
          'The interest earned is \$12.',
        ],
        hint: 'Turn the percent into a decimal first.',
      ),
      // Multiplying fractions in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb181',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A smoothie recipe needs 2/3 cup of berries. Hal makes 3/4 of the recipe. How many cups of berries does he need?',
        answerValue: 0.5,
        answerText: '0.5',
        steps: [
          'Multiply the fractions: 2/3 × 3/4 = 6/12.',
          '6/12 simplifies to 1/2.',
          'He needs 0.5 cups of berries.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb182',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A ribbon is 1/2 m long. Ivy uses 4/5 of it on a parcel. How many metres of ribbon does she use?',
        answerValue: 0.4,
        answerText: '0.4',
        steps: [
          'Multiply the fractions: 1/2 × 4/5 = 4/10.',
          '4/10 simplifies to 2/5, which is 0.4.',
          'Ivy uses 0.4 m of ribbon.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb183',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A bottle holds 3/4 litre of juice. Jay drinks 1/5 of the juice. How many litres does he drink?',
        answerValue: 0.15,
        answerText: '0.15',
        steps: [
          'Multiply the fractions: 3/4 × 1/5 = 3/20.',
          '3/20 as a decimal is 0.15.',
          'Jay drinks 0.15 litres.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb184',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A trail segment is 7/10 km long. Kim walks 1/2 of the segment before resting. How many kilometres does she walk?',
        answerValue: 0.35,
        answerText: '0.35',
        steps: [
          'Multiply the fractions: 7/10 × 1/2 = 7/20.',
          '7/20 as a decimal is 0.35.',
          'Kim walks 0.35 km.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb185',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A recipe calls for 3/4 cup of cocoa. Liam makes 3/5 of the recipe. How many cups of cocoa does he use?',
        answerValue: 0.45,
        answerText: '0.45',
        steps: [
          'Multiply the fractions: 3/4 × 3/5 = 9/20.',
          '9/20 as a decimal is 0.45.',
          'Liam uses 0.45 cups of cocoa.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb186',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A garden bed is 5/6 m wide. Lou plants herbs on 3/5 of the width. How many metres wide is the herb strip?',
        answerValue: 0.5,
        answerText: '0.5',
        steps: [
          'Multiply the fractions: 5/6 × 3/5 = 15/30.',
          '15/30 simplifies to 1/2.',
          'The herb strip is 0.5 m wide.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb187',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A full jug holds 2/5 litre. Mia fills 3/4 of the jug with water. How many litres of water are in the jug?',
        answerValue: 0.3,
        answerText: '0.3',
        steps: [
          'Multiply the fractions: 2/5 × 3/4 = 6/20.',
          '6/20 simplifies to 3/10, which is 0.3.',
          'There are 0.3 litres in the jug.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb188',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A rope is 9/10 m long. Ned cuts off 2/3 of it for a tent line. How many metres does he cut off?',
        answerValue: 0.6,
        answerText: '0.6',
        steps: [
          'Multiply the fractions: 9/10 × 2/3 = 18/30.',
          '18/30 simplifies to 3/5, which is 0.6.',
          'Ned cuts off 0.6 m.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      wordProblem(
        id: 'wxb189',
        grade: GradeLevel.seven,
        strand: Strand.number,
        topic: 'Multiplying fractions in a story',
        question:
            'A snack bar weighs 1/4 kg. Ola eats 4/5 of the bar. How many kilograms does she eat?',
        answerValue: 0.2,
        answerText: '0.2',
        steps: [
          'Multiply the fractions: 1/4 × 4/5 = 4/20.',
          '4/20 simplifies to 1/5, which is 0.2.',
          'Ola eats 0.2 kg.',
        ],
        hint: 'Multiply the fractions together.',
      ),
      // Percent increase in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb190',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A game costs \$50. Its price goes up by 20%. What is the new price?',
        answerValue: 60,
        answerText: '\$60',
        steps: [
          '20% of \$50 is \$10.',
          'Add the increase: \$50 + \$10 = \$60.',
          'The new price is \$60.',
        ],
        hint: 'Find the percent of the price first, then add it.',
      ),
      wordProblem(
        id: 'wxb191',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A school has 200 students. Enrollment grows by 5% this year. How many students are there now?',
        answerValue: 210,
        steps: [
          '5% of 200 is 10.',
          'Add the growth: 200 + 10 = 210.',
          'There are now 210 students.',
        ],
        hint: 'Find 5% of the students first, then add it.',
      ),
      wordProblem(
        id: 'wxb192',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A jacket costs \$120. Its price goes up by 25%. What is the new price?',
        answerValue: 150,
        answerText: '\$150',
        steps: [
          '25% of \$120 is \$30.',
          'Add the increase: \$120 + \$30 = \$150.',
          'The new price is \$150.',
        ],
        hint: '25% is one quarter of the price.',
      ),
      wordProblem(
        id: 'wxb193',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A plant is 40 cm tall. It grows by 10% in a month. How tall is it now in centimetres?',
        answerValue: 44,
        steps: [
          '10% of 40 cm is 4 cm.',
          'Add the growth: 40 + 4 = 44.',
          'The plant is now 44 cm tall.',
        ],
        hint: 'Find 10% of the height first, then add it.',
      ),
      wordProblem(
        id: 'wxb194',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A bus pass costs \$75. The price rises by 12%. What is the new price?',
        answerValue: 84,
        answerText: '\$84',
        steps: [
          '12% of \$75 is \$9.',
          'Add the increase: \$75 + \$9 = \$84.',
          'The new price is \$84.',
        ],
        hint: 'Find 12% of the price first, then add it.',
      ),
      wordProblem(
        id: 'wxb195',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A club has 80 members. Membership grows by 15% this year. How many members are there now?',
        answerValue: 92,
        steps: [
          '15% of 80 is 12.',
          'Add the growth: 80 + 12 = 92.',
          'There are now 92 members.',
        ],
        hint: 'Find 15% of the members first, then add it.',
      ),
      wordProblem(
        id: 'wxb196',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A laptop costs \$240. Its price goes up by 5%. What is the new price?',
        answerValue: 252,
        answerText: '\$252',
        steps: [
          '5% of \$240 is \$12.',
          'Add the increase: \$240 + \$12 = \$252.',
          'The new price is \$252.',
        ],
        hint: 'Find 5% of the price first, then add it.',
      ),
      wordProblem(
        id: 'wxb197',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A sapling is 150 cm tall. It grows by 8% over one season. How tall is it after the season, in centimetres?',
        answerValue: 162,
        steps: [
          '8% of 150 cm is 12 cm.',
          'Add the growth: 150 + 12 = 162.',
          'The sapling is 162 cm tall.',
        ],
        hint: 'Find 8% of the height first, then add it.',
      ),
      wordProblem(
        id: 'wxb198',
        grade: GradeLevel.seven,
        strand: Strand.financial,
        topic: 'Percent increase in a story',
        question:
            'A train ticket costs \$60. The fare rises by 35%. What is the new fare?',
        answerValue: 81,
        answerText: '\$81',
        steps: [
          '35% of \$60 is \$21.',
          'Add the increase: \$60 + \$21 = \$81.',
          'The new fare is \$81.',
        ],
        hint: 'Find 35% of the fare first, then add it.',
      ),
      // Unit rate in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb199',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'A store sells 5 pens for \$10. How much do 8 pens cost at the same rate?',
        answerValue: 16,
        answerText: '\$16',
        steps: [
          'Find the cost of 1 pen: \$10 ÷ 5 = \$2.',
          'Multiply by 8: 8 × \$2 = \$16.',
          '8 pens cost \$16.',
        ],
        hint: 'Find the price of one first.',
      ),
      wordProblem(
        id: 'wxb200',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'Apples cost \$12 for 4 kg. How much do 7 kg cost at the same rate?',
        answerValue: 21,
        answerText: '\$21',
        steps: [
          'Find the cost of 1 kg: \$12 ÷ 4 = \$3.',
          'Multiply by 7: 7 × \$3 = \$21.',
          '7 kg cost \$21.',
        ],
        hint: 'Find the price of one kilogram first.',
      ),
      wordProblem(
        id: 'wxb201',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'Six movie tickets cost \$54. How much does 1 ticket cost?',
        answerValue: 9,
        answerText: '\$9',
        steps: [
          'Divide the total by the number of tickets.',
          '\$54 ÷ 6 = \$9.',
          '1 ticket costs \$9.',
        ],
        hint: 'Divide the total cost by the number of tickets.',
      ),
      wordProblem(
        id: 'wxb202',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'A car travels 240 km in 3 hours at a steady speed. How many kilometres does it travel in one hour?',
        answerValue: 80,
        steps: [
          'Divide the distance by the time.',
          '240 ÷ 3 = 80.',
          'The car travels 80 km in one hour.',
        ],
        hint: 'Divide the distance by the hours.',
      ),
      wordProblem(
        id: 'wxb203',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'Eight muffins cost \$6. How much does 1 muffin cost?',
        answerValue: 0.75,
        answerText: '\$0.75',
        steps: [
          'Divide the total by the number of muffins.',
          '\$6 ÷ 8 = \$0.75.',
          '1 muffin costs \$0.75.',
        ],
        hint: 'Divide the total cost by the number of muffins.',
      ),
      wordProblem(
        id: 'wxb204',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'Juice costs \$4.50 for 3 litres. How much do 5 litres cost at the same rate?',
        answerValue: 7.5,
        answerText: '\$7.50',
        steps: [
          'Find the cost of 1 litre: \$4.50 ÷ 3 = \$1.50.',
          'Multiply by 5: 5 × \$1.50 = \$7.50.',
          '5 litres cost \$7.50.',
        ],
        hint: 'Find the price of one litre first.',
      ),
      wordProblem(
        id: 'wxb205',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'A playlist of 12 songs runs for 36 minutes, and every song is the same length. How long is each song in minutes?',
        answerValue: 3,
        steps: [
          'Divide the total time by the number of songs.',
          '36 ÷ 12 = 3.',
          'Each song is 3 minutes long.',
        ],
        hint: 'Divide the total minutes by the number of songs.',
      ),
      wordProblem(
        id: 'wxb206',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'Nine notebooks cost \$13.50. How much do 6 notebooks cost at the same rate?',
        answerValue: 9,
        answerText: '\$9',
        steps: [
          'Find the cost of 1 notebook: \$13.50 ÷ 9 = \$1.50.',
          'Multiply by 6: 6 × \$1.50 = \$9.',
          '6 notebooks cost \$9.',
        ],
        hint: 'Find the price of one first.',
      ),
      wordProblem(
        id: 'wxb207',
        grade: GradeLevel.seven,
        strand: Strand.algebra,
        topic: 'Unit rate in a story',
        question:
            'Sara reads 350 pages in 7 days, reading the same amount each day. How many pages does she read in 12 days at this rate?',
        answerValue: 600,
        steps: [
          'Find the pages per day: 350 ÷ 7 = 50.',
          'Multiply by 12: 12 × 50 = 600.',
          'Sara reads 600 pages in 12 days.',
        ],
        hint: 'Find the pages per day first.',
      ),
      // Volume in a story, grade 7, 9 new items.
      wordProblem(
        id: 'wxb208',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A cylindrical jar has a radius of 4 cm and a height of 5 cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        answerValue: 251.2,
        steps: [
          'Volume is pi times radius squared times height.',
          '3.14 × 4² × 5 = 3.14 × 16 × 5.',
          '3.14 × 80 = 251.2, so the volume is 251.2 cubic centimetres.',
        ],
        hint: 'Square the radius first, then multiply by pi and height.',
      ),
      wordProblem(
        id: 'wxb209',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A round pool has a radius of 10 m and a depth of 2 m. Use pi = 3.14. What is the volume of water it holds in cubic metres?',
        answerValue: 628,
        steps: [
          'Volume is pi times radius squared times depth.',
          '3.14 × 10² × 2 = 3.14 × 100 × 2.',
          '3.14 × 200 = 628, so the volume is 628 cubic metres.',
        ],
        hint: 'Square the radius first, then multiply by pi and depth.',
      ),
      wordProblem(
        id: 'wxb210',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A can has a radius of 2 cm and a height of 9 cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        answerValue: 113.04,
        steps: [
          'Volume is pi times radius squared times height.',
          '3.14 × 2² × 9 = 3.14 × 4 × 9.',
          '3.14 × 36 = 113.04, so the volume is 113.04 cubic centimetres.',
        ],
        hint: 'Square the radius first, then multiply by pi and height.',
      ),
      wordProblem(
        id: 'wxb211',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A storage bin is 8 cm long, 6 cm wide, and 5 cm high. What is its volume in cubic centimetres?',
        answerValue: 240,
        steps: [
          'Volume is length times width times height.',
          '8 × 6 × 5 = 240.',
          'The volume is 240 cubic centimetres.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb212',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A cylindrical pot has a radius of 5 cm and a height of 6 cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        answerValue: 471,
        steps: [
          'Volume is pi times radius squared times height.',
          '3.14 × 5² × 6 = 3.14 × 25 × 6.',
          '3.14 × 150 = 471, so the volume is 471 cubic centimetres.',
        ],
        hint: 'Square the radius first, then multiply by pi and height.',
      ),
      wordProblem(
        id: 'wxb213',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A mug is a cylinder with a radius of 3 cm and a height of 3 cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        answerValue: 84.78,
        steps: [
          'Volume is pi times radius squared times height.',
          '3.14 × 3² × 3 = 3.14 × 9 × 3.',
          '3.14 × 27 = 84.78, so the volume is 84.78 cubic centimetres.',
        ],
        hint: 'Square the radius first, then multiply by pi and height.',
      ),
      wordProblem(
        id: 'wxb214',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A ramp is a triangular prism. The triangle end has a base of 6 cm and a height of 4 cm, and the ramp is 10 cm long. What is its volume in cubic centimetres?',
        answerValue: 120,
        steps: [
          'The triangle end has area 6 × 4 ÷ 2 = 12 square centimetres.',
          'Multiply by the length: 12 × 10 = 120.',
          'The volume is 120 cubic centimetres.',
        ],
        hint: 'Find the area of the triangle end first, then multiply by the length.',
      ),
      wordProblem(
        id: 'wxb215',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A water bottle is a cylinder with a radius of 6 cm and a height of 4 cm. Use pi = 3.14. What is its volume in cubic centimetres?',
        answerValue: 452.16,
        steps: [
          'Volume is pi times radius squared times height.',
          '3.14 × 6² × 4 = 3.14 × 36 × 4.',
          '3.14 × 144 = 452.16, so the volume is 452.16 cubic centimetres.',
        ],
        hint: 'Square the radius first, then multiply by pi and height.',
      ),
      wordProblem(
        id: 'wxb216',
        grade: GradeLevel.seven,
        strand: Strand.spatial,
        topic: 'Volume in a story',
        question:
            'A pipe has a radius of 1 cm and a length of 20 cm. Use pi = 3.14. What is the volume inside the pipe in cubic centimetres?',
        answerValue: 62.8,
        steps: [
          'Volume is pi times radius squared times length.',
          '3.14 × 1² × 20 = 3.14 × 1 × 20.',
          '3.14 × 20 = 62.8, so the volume is 62.8 cubic centimetres.',
        ],
        hint: 'Square the radius first, then multiply by pi and length.',
      ),
      // ================= Grade 8 =================
      // Area of circles, grade 8, 9 new items.
      wordProblem(
        id: 'wxb217',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A circular rug has radius 8 m. Using 3.14 for pi, what is the area of the rug, in square m?',
        answerValue: 200.96,
        steps: [
          'Square the radius: 8 × 8 = 64.',
          'Multiply by 3.14: 3.14 × 64 = 200.96.',
          'The area is 200.96 square m.',
        ],
        hint: 'Area of a circle is pi times radius squared.',
      ),
      wordProblem(
        id: 'wxb218',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A round pool cover has radius 10 m. Using 3.14 for pi, what is the area of the cover, in square m?',
        answerValue: 314,
        steps: [
          'Square the radius: 10 × 10 = 100.',
          'Multiply by 3.14: 3.14 × 100 = 314.',
          'The area is 314 square m.',
        ],
        hint: 'Area of a circle is pi times radius squared.',
      ),
      wordProblem(
        id: 'wxb219',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A pizza has a diameter of 12 cm. Using 3.14 for pi, what is the area of the pizza, in square cm?',
        answerValue: 113.04,
        steps: [
          'The radius is half the diameter: 12 ÷ 2 = 6 cm.',
          'Square the radius and multiply by 3.14: 3.14 × 36 = 113.04.',
          'The area is 113.04 square cm.',
        ],
        hint: 'Find the radius from the diameter first.',
      ),
      wordProblem(
        id: 'wxb220',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A circular flower bed has radius 4 m. Using 3.14 for pi, what is its area, in square m?',
        answerValue: 50.24,
        steps: [
          'Square the radius: 4 × 4 = 16.',
          'Multiply by 3.14: 3.14 × 16 = 50.24.',
          'The area is 50.24 square m.',
        ],
        hint: 'Area of a circle is pi times radius squared.',
      ),
      wordProblem(
        id: 'wxb221',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A roundabout in a park has radius 15 m. Using 3.14 for pi, what is its area, in square m?',
        answerValue: 706.5,
        steps: [
          'Square the radius: 15 × 15 = 225.',
          'Multiply by 3.14: 3.14 × 225 = 706.5.',
          'The area is 706.5 square m.',
        ],
        hint: 'Area of a circle is pi times radius squared.',
      ),
      wordProblem(
        id: 'wxb222',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A circular trampoline has a diameter of 20 dm. Using 3.14 for pi, what is the area of its mat, in square dm?',
        answerValue: 314,
        steps: [
          'The radius is half the diameter: 20 ÷ 2 = 10 dm.',
          'Square the radius and multiply by 3.14: 3.14 × 100 = 314.',
          'The area is 314 square dm.',
        ],
        hint: 'Find the radius from the diameter first.',
      ),
      wordProblem(
        id: 'wxb223',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A sprinkler waters a circle of grass with radius 7 m. Using 3.14 for pi, what area does it water, in square m?',
        answerValue: 153.86,
        steps: [
          'Square the radius: 7 × 7 = 49.',
          'Multiply by 3.14: 3.14 × 49 = 153.86.',
          'The sprinkler waters 153.86 square m.',
        ],
        hint: 'Area of a circle is pi times radius squared.',
      ),
      wordProblem(
        id: 'wxb224',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A round clock face has radius 3 cm. Using 3.14 for pi, what is the area of the clock face, in square cm?',
        answerValue: 28.26,
        steps: [
          'Square the radius: 3 × 3 = 9.',
          'Multiply by 3.14: 3.14 × 9 = 28.26.',
          'The area is 28.26 square cm.',
        ],
        hint: 'Area of a circle is pi times radius squared.',
      ),
      wordProblem(
        id: 'wxb225',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Area of circles',
        question:
            'A circular skating rink has a diameter of 18 m. Using 3.14 for pi, what is the area of the ice, in square m?',
        answerValue: 254.34,
        steps: [
          'The radius is half the diameter: 18 ÷ 2 = 9 m.',
          'Square the radius and multiply by 3.14: 3.14 × 81 = 254.34.',
          'The area is 254.34 square m.',
        ],
        hint: 'Find the radius from the diameter first.',
      ),
      // Equation from a table, grade 8, 9 new items.
      wordProblem(
        id: 'wxb226',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A gym charges a \$30 joining fee plus \$8 per month. How much does 7 months of membership cost, in dollars?',
        answerValue: 86,
        answerText: '\$86',
        steps: [
          'The monthly part costs 8 × 7 = \$56.',
          'Add the joining fee: 56 + 30 = 86.',
          'The membership costs \$86.',
        ],
        hint: 'The cost is a starting amount plus a rate times months.',
      ),
      wordProblem(
        id: 'wxb227',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A phone plan costs \$15 per month plus \$3 per gigabyte of data. How much is the bill for a month with 9 gigabytes, in dollars?',
        answerValue: 42,
        answerText: '\$42',
        steps: [
          'The data costs 3 × 9 = \$27.',
          'Add the monthly fee: 27 + 15 = 42.',
          'The bill is \$42.',
        ],
        hint: 'The cost is a starting amount plus a rate times data.',
      ),
      wordProblem(
        id: 'wxb228',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A plumber charges a \$50 call out fee plus \$25 per hour. How much does a 4 hour job cost, in dollars?',
        answerValue: 150,
        answerText: '\$150',
        steps: [
          'The labour costs 25 × 4 = \$100.',
          'Add the call out fee: 100 + 50 = 150.',
          'The job costs \$150.',
        ],
        hint: 'The cost is a starting amount plus a rate times hours.',
      ),
      wordProblem(
        id: 'wxb229',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A bike rental costs \$20 plus \$6 per hour. How much does an 8 hour rental cost, in dollars?',
        answerValue: 68,
        answerText: '\$68',
        steps: [
          'The hourly part costs 6 × 8 = \$48.',
          'Add the base cost: 48 + 20 = 68.',
          'The rental costs \$68.',
        ],
        hint: 'The cost is a starting amount plus a rate times hours.',
      ),
      wordProblem(
        id: 'wxb230',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'Ana starts with \$45 in savings and adds \$12 every week. How much does she have after 10 weeks, in dollars?',
        answerValue: 165,
        answerText: '\$165',
        steps: [
          'She adds 12 × 10 = \$120.',
          'Add the starting amount: 120 + 45 = 165.',
          'She has \$165 after 10 weeks.',
        ],
        hint: 'The total is a starting amount plus a rate times weeks.',
      ),
      wordProblem(
        id: 'wxb231',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A banner costs \$12 plus \$4 for each letter. How much does a banner with 9 letters cost, in dollars?',
        answerValue: 48,
        answerText: '\$48',
        steps: [
          'The letters cost 4 × 9 = \$36.',
          'Add the base cost: 36 + 12 = 48.',
          'The banner costs \$48.',
        ],
        hint: 'The cost is a starting amount plus a rate times letters.',
      ),
      wordProblem(
        id: 'wxb232',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'The temperature starts at 2°C and drops 3 degrees every hour. What is the temperature after 6 hours, in degrees?',
        answerValue: -16,
        answerText: '${minus}16°C',
        steps: [
          'The drop is 3 × 6 = 18 degrees.',
          'Subtract from the start: 2 $minus 18 = ${minus}16.',
          'The temperature is ${minus}16°C.',
        ],
        hint: 'The value is a starting amount plus a rate times hours, and the rate is negative.',
      ),
      wordProblem(
        id: 'wxb233',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A tank holds 500 litres of water and drains 40 litres every minute. How many litres are left after 9 minutes?',
        answerValue: 140,
        steps: [
          'The drained amount is 40 × 9 = 360 litres.',
          'Subtract from the start: 500 $minus 360 = 140.',
          'There are 140 litres left.',
        ],
        hint: 'The amount is a starting amount plus a rate times minutes, and the rate is negative.',
      ),
      wordProblem(
        id: 'wxb234',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Equation from a table',
        question:
            'A salesperson earns a \$100 base pay plus \$15 for each sale. How much does she earn with 12 sales, in dollars?',
        answerValue: 280,
        answerText: '\$280',
        steps: [
          'The sales pay is 15 × 12 = \$180.',
          'Add the base pay: 180 + 100 = 280.',
          'She earns \$280.',
        ],
        hint: 'The pay is a starting amount plus a rate times sales.',
      ),
      // Mean median and mode, grade 8, 9 new items.
      wordProblem(
        id: 'wxb235',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Ben collected 12, 18, 15, and 11 cans on four days. What is the mean number of cans per day?',
        answerValue: 14,
        steps: [
          'Add the values: 12 + 18 + 15 + 11 = 56.',
          'Divide by 4 days: 56 ÷ 4 = 14.',
          'The mean is 14 cans per day.',
        ],
        hint: 'Add all the values, then divide by how many there are.',
      ),
      wordProblem(
        id: 'wxb236',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'The ages of five cousins are 7, 3, 9, 5, and 11. What is the median age?',
        answerValue: 7,
        steps: [
          'Put the ages in order: 3, 5, 7, 9, 11.',
          'The middle value is the third one.',
          'The median age is 7.',
        ],
        hint: 'Order the values and take the middle one.',
      ),
      wordProblem(
        id: 'wxb237',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Cara rolls a die and records 4, 6, 4, 8, 4, and 9 across six games as bonus scores. What is the mode of her scores?',
        answerValue: 4,
        steps: [
          'Count how often each score appears.',
          'The score 4 appears 3 times, more than any other.',
          'The mode is 4.',
        ],
        hint: 'The mode is the value that appears most often.',
      ),
      wordProblem(
        id: 'wxb238',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Four friends spend 20, 25, 30, and 35 minutes on homework. What is the mean time in minutes?',
        answerValue: 27.5,
        steps: [
          'Add the values: 20 + 25 + 30 + 35 = 110.',
          'Divide by 4 friends: 110 ÷ 4 = 27.5.',
          'The mean time is 27.5 minutes.',
        ],
        hint: 'Add all the values, then divide by how many there are.',
      ),
      wordProblem(
        id: 'wxb239',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'The daily high temperatures for four days are 10, 14, 18, and 22 degrees. What is the median temperature?',
        answerValue: 16,
        steps: [
          'The values are already in order: 10, 14, 18, 22.',
          'With an even count, average the two middle values: (14 + 18) ÷ 2 = 16.',
          'The median temperature is 16 degrees.',
        ],
        hint: 'With an even count, average the two middle values.',
      ),
      wordProblem(
        id: 'wxb240',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Five students have heights of 140, 150, 145, 155, and 160 cm. What is the mean height in centimetres?',
        answerValue: 150,
        steps: [
          'Add the heights: 140 + 150 + 145 + 155 + 160 = 750.',
          'Divide by 5 students: 750 ÷ 5 = 150.',
          'The mean height is 150 cm.',
        ],
        hint: 'Add all the values, then divide by how many there are.',
      ),
      wordProblem(
        id: 'wxb241',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Dan scores 2, 3, 2, 5, 3, and 2 goals across six games. What is the mode of his goals per game?',
        answerValue: 2,
        steps: [
          'Count how often each value appears.',
          'The value 2 appears 3 times, more than any other.',
          'The mode is 2 goals.',
        ],
        hint: 'The mode is the value that appears most often.',
      ),
      wordProblem(
        id: 'wxb242',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Six quiz scores are 21, 15, 18, 24, 12, and 30. What is the median score?',
        answerValue: 19.5,
        steps: [
          'Put the scores in order: 12, 15, 18, 21, 24, 30.',
          'With an even count, average the two middle values: (18 + 21) ÷ 2 = 19.5.',
          'The median score is 19.5.',
        ],
        hint: 'Order the values, then average the two middle ones.',
      ),
      wordProblem(
        id: 'wxb243',
        grade: GradeLevel.eight,
        strand: Strand.data,
        topic: 'Mean median and mode',
        question:
            'Emma saves 8, 12, 10, 14, 16, and 12 dollars over six weeks. What is the mean weekly saving in dollars?',
        answerValue: 12,
        steps: [
          'Add the values: 8 + 12 + 10 + 14 + 16 + 12 = 72.',
          'Divide by 6 weeks: 72 ÷ 6 = 12.',
          'The mean weekly saving is \$12.',
        ],
        hint: 'Add all the values, then divide by how many there are.',
      ),
      // Multiplying and dividing integers, grade 8, 9 new items.
      wordProblem(
        id: 'wxb244',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'The temperature is 3°C and falls 4 degrees a day for 6 days. What is the temperature after 6 days, in degrees?',
        answerValue: -21,
        answerText: '${minus}21°C',
        steps: [
          'The total fall is 4 × 6 = 24 degrees.',
          'Subtract from the start: 3 $minus 24 = ${minus}21.',
          'The temperature is ${minus}21°C.',
        ],
        hint: 'Work out the total change, then apply it to the start.',
      ),
      wordProblem(
        id: 'wxb245',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'In a card game, a penalty card costs a player 8 points. Ethan draws the penalty card 5 times. What is his total score change?',
        answerValue: -40,
        answerText: '${minus}40',
        steps: [
          'Each draw is ${minus}8 points.',
          'Multiply: ${minus}8 × 5 = ${minus}40.',
          'His total score change is ${minus}40 points.',
        ],
        hint: 'Multiply the signed value by the number of draws.',
      ),
      wordProblem(
        id: 'wxb246',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'A balance of $minus\$96 is split into 8 equal monthly payments that bring it to zero. What is the signed monthly change to the balance, in dollars?',
        answerValue: 12,
        answerText: '\$12',
        steps: [
          'The balance must rise \$96 in total.',
          'Divide by 8 months: 96 ÷ 8 = 12.',
          'The balance changes by +\$12 each month.',
        ],
        hint: 'Divide the total change by the number of payments.',
      ),
      wordProblem(
        id: 'wxb247',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'A submarine at ${minus}20 m descends 15 m per minute for 7 minutes. What is its depth after 7 minutes, in metres?',
        answerValue: -125,
        answerText: '${minus}125',
        steps: [
          'The descent is 15 × 7 = 105 m.',
          'Add it to the start as a negative change: ${minus}20 $minus 105 = ${minus}125.',
          'Its depth is ${minus}125 m.',
        ],
        hint: 'Work out the total change, then apply it to the start.',
      ),
      wordProblem(
        id: 'wxb248',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'A referee removes a 3 point penalty from a team score 6 times. Each removal undoes a ${minus}3. What is the total change to the score?',
        answerValue: 18,
        steps: [
          'Removing a penalty of ${minus}3 is the same as adding 3, six times.',
          'This is ${minus}3 × ${minus}6 = 18 in signed terms.',
          'The total change is +18 points.',
        ],
        hint: 'Removing a negative change gives a positive change.',
      ),
      wordProblem(
        id: 'wxb249',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'Over 7 hours, the temperature changed by ${minus}84 degrees in total, changing by the same amount each hour. What was the change each hour, in degrees?',
        answerValue: -12,
        answerText: '${minus}12',
        steps: [
          'Divide the total change by the hours.',
          '${minus}84 ÷ 7 = ${minus}12.',
          'The change each hour was ${minus}12 degrees.',
        ],
        hint: 'Divide the signed total by the number of hours.',
      ),
      wordProblem(
        id: 'wxb250',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'A freezer temperature changes by ${minus}5 degrees every hour. What is the total change after 9 hours, in degrees?',
        answerValue: -45,
        answerText: '${minus}45',
        steps: [
          'Multiply the hourly change by the hours.',
          '${minus}5 × 9 = ${minus}45.',
          'The total change is ${minus}45 degrees.',
        ],
        hint: 'Multiply the signed hourly change by the hours.',
      ),
      wordProblem(
        id: 'wxb251',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'Finn loses 11 points in each round of a game. He plays 4 rounds. What is his total score change?',
        answerValue: -44,
        answerText: '${minus}44',
        steps: [
          'Each round is ${minus}11 points.',
          'Multiply: ${minus}11 × 4 = ${minus}44.',
          'His total score change is ${minus}44 points.',
        ],
        hint: 'Multiply the signed value by the number of rounds.',
      ),
      wordProblem(
        id: 'wxb252',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Multiplying and dividing integers',
        question:
            'A trail drops a total of 45 m over 9 equal sections, dropping the same amount in each section. What is the signed elevation change per section, in metres?',
        answerValue: -5,
        answerText: '${minus}5',
        steps: [
          'Divide the total change by the sections.',
          '${minus}45 ÷ 9 = ${minus}5.',
          'The change per section is ${minus}5 m.',
        ],
        hint: 'Divide the signed total by the number of sections.',
      ),
      // Percent and percent change, grade 8, 9 new items.
      wordProblem(
        id: 'wxb253',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A class had 80 students last year and 60 this year. What is the percent decrease?',
        answerValue: 25,
        answerText: '25%',
        steps: [
          'The drop is 80 $minus 60 = 20.',
          'Divide by the starting value: 20 ÷ 80 = 0.25.',
          'Multiply by 100: the percent decrease is 25%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      wordProblem(
        id: 'wxb254',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A plant grew from 50 cm to 65 cm. What is the percent increase in its height?',
        answerValue: 30,
        answerText: '30%',
        steps: [
          'The growth is 65 $minus 50 = 15 cm.',
          'Divide by the starting height: 15 ÷ 50 = 0.3.',
          'Multiply by 100: the percent increase is 30%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      wordProblem(
        id: 'wxb255',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A phone was priced at \$200 and is now \$170. What is the percent decrease?',
        answerValue: 15,
        answerText: '15%',
        steps: [
          'The price dropped by 200 $minus 170 = \$30.',
          'Divide by the starting price: 30 ÷ 200 = 0.15.',
          'Multiply by 100: the percent decrease is 15%.',
        ],
        hint: 'Compare the drop to the original price.',
      ),
      wordProblem(
        id: 'wxb256',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A team scored 40 points in its first game and 44 in its second. What is the percent increase?',
        answerValue: 10,
        answerText: '10%',
        steps: [
          'The increase is 44 $minus 40 = 4 points.',
          'Divide by the starting score: 4 ÷ 40 = 0.1.',
          'Multiply by 100: the percent increase is 10%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      wordProblem(
        id: 'wxb257',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A town had 120 stores and now has 150 stores. What is the percent increase?',
        answerValue: 25,
        answerText: '25%',
        steps: [
          'The increase is 150 $minus 120 = 30 stores.',
          'Divide by the starting number: 30 ÷ 120 = 0.25.',
          'Multiply by 100: the percent increase is 25%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      wordProblem(
        id: 'wxb258',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A jacket was \$90 and is now \$72. What is the percent decrease?',
        answerValue: 20,
        answerText: '20%',
        steps: [
          'The price dropped by 90 $minus 72 = \$18.',
          'Divide by the starting price: 18 ÷ 90 = 0.2.',
          'Multiply by 100: the percent decrease is 20%.',
        ],
        hint: 'Compare the drop to the original price.',
      ),
      wordProblem(
        id: 'wxb259',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A library had 250 members and now has 200 members. What is the percent decrease?',
        answerValue: 20,
        answerText: '20%',
        steps: [
          'The drop is 250 $minus 200 = 50 members.',
          'Divide by the starting number: 50 ÷ 250 = 0.2.',
          'Multiply by 100: the percent decrease is 20%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      wordProblem(
        id: 'wxb260',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A bag of feed weighed 60 kg when full and 51 kg after some was used. What is the percent decrease in its weight?',
        answerValue: 15,
        answerText: '15%',
        steps: [
          'The drop is 60 $minus 51 = 9 kg.',
          'Divide by the starting weight: 9 ÷ 60 = 0.15.',
          'Multiply by 100: the percent decrease is 15%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      wordProblem(
        id: 'wxb261',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Percent and percent change',
        question:
            'A runner improved her score from 75 points to 90 points. What is the percent increase?',
        answerValue: 20,
        answerText: '20%',
        steps: [
          'The increase is 90 $minus 75 = 15 points.',
          'Divide by the starting score: 15 ÷ 75 = 0.2.',
          'Multiply by 100: the percent increase is 20%.',
        ],
        hint: 'Compare the change to the original value.',
      ),
      // Pythagorean theorem, grade 8, 9 new items.
      wordProblem(
        id: 'wxb262',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A tent rope runs from the top of a pole to a stake in the ground. The pole is 8 m tall and the stake is 6 m from the base of the pole. How long is the rope, in m?',
        answerValue: 10,
        steps: [
          'The rope is the hypotenuse: square the legs, 8 squared is 64 and 6 squared is 36.',
          'Add: 64 + 36 = 100.',
          'Take the square root: the rope is 10 m long.',
        ],
        hint: 'The rope, the ground, and the pole form a right triangle.',
      ),
      wordProblem(
        id: 'wxb263',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A rectangular garden is 9 m long and 12 m wide. How long is a path that cuts straight across the diagonal, in m?',
        answerValue: 15,
        steps: [
          'The diagonal is the hypotenuse: 9 squared is 81 and 12 squared is 144.',
          'Add: 81 + 144 = 225.',
          'Take the square root: the path is 15 m long.',
        ],
        hint: 'The diagonal splits the rectangle into two right triangles.',
      ),
      wordProblem(
        id: 'wxb264',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A slide is 25 m long and reaches a platform 7 m above the ground. How far is the foot of the slide from the platform base, in m?',
        answerValue: 24,
        steps: [
          'The slide is the hypotenuse, so subtract the squares: 25 squared is 625 and 7 squared is 49.',
          'Subtract: 625 $minus 49 = 576.',
          'Take the square root: the foot is 24 m from the base.',
        ],
        hint: 'For a missing leg, subtract the squares, then take the square root.',
      ),
      wordProblem(
        id: 'wxb265',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A rectangular field is 8 m wide and 15 m long. A player runs straight from one corner to the opposite corner. How far does she run, in m?',
        answerValue: 17,
        steps: [
          'The run is the hypotenuse: 8 squared is 64 and 15 squared is 225.',
          'Add: 64 + 225 = 289.',
          'Take the square root: she runs 17 m.',
        ],
        hint: 'The corner to corner run is the hypotenuse.',
      ),
      wordProblem(
        id: 'wxb266',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A shortcut path crosses a park. One leg of the right triangle is 20 m and the other is 21 m. How long is the shortcut, in m?',
        answerValue: 29,
        steps: [
          'The shortcut is the hypotenuse: 20 squared is 400 and 21 squared is 441.',
          'Add: 400 + 441 = 841.',
          'Take the square root: the shortcut is 29 m long.',
        ],
        hint: 'Square both legs, add, then take the square root.',
      ),
      wordProblem(
        id: 'wxb267',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A ramp is 13 m long and its far end sits 12 m along the ground from the base of a wall. How high up the wall does the ramp reach, in m?',
        answerValue: 5,
        steps: [
          'The ramp is the hypotenuse, so subtract the squares: 13 squared is 169 and 12 squared is 144.',
          'Subtract: 169 $minus 144 = 25.',
          'Take the square root: the ramp reaches 5 m up the wall.',
        ],
        hint: 'For a missing leg, subtract the squares, then take the square root.',
      ),
      wordProblem(
        id: 'wxb268',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A rectangular court is 12 m by 16 m. How long is the diagonal line across the court, in m?',
        answerValue: 20,
        steps: [
          'The diagonal is the hypotenuse: 12 squared is 144 and 16 squared is 256.',
          'Add: 144 + 256 = 400.',
          'Take the square root: the diagonal is 20 m long.',
        ],
        hint: 'The diagonal splits the rectangle into two right triangles.',
      ),
      wordProblem(
        id: 'wxb269',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A support wire runs from the top of a pole to a stake in the ground. The pole is 9 m tall and the stake is 40 m from the pole base. How long is the wire, in m?',
        answerValue: 41,
        steps: [
          'The wire is the hypotenuse: 9 squared is 81 and 40 squared is 1600.',
          'Add: 81 + 1600 = 1681.',
          'Take the square root: the wire is 41 m long.',
        ],
        hint: 'The wire, the pole, and the ground form a right triangle.',
      ),
      wordProblem(
        id: 'wxb270',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Pythagorean theorem',
        question:
            'A ladder is 17 m long. It reaches 15 m up a wall. How far is the foot of the ladder from the wall, in m?',
        answerValue: 8,
        steps: [
          'The ladder is the hypotenuse, so subtract the squares: 17 squared is 289 and 15 squared is 225.',
          'Subtract: 289 $minus 225 = 64.',
          'Take the square root: the foot is 8 m from the wall.',
        ],
        hint: 'For a missing leg, subtract the squares, then take the square root.',
      ),
      // Scientific notation, grade 8, 9 new items.
      wordProblem(
        id: 'wxb271',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A stadium holds 3.2 × 10^6 litres of water in its pools. Write this as a standard number of litres.',
        answerValue: 3200000,
        steps: [
          '10^6 is 1000000.',
          'Multiply: 3.2 × 1000000 = 3200000.',
          'The standard number is 3200000 litres.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb272',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A concert crowd is reported as 4.5 × 10^4 people. Write this as a standard number of people.',
        answerValue: 45000,
        steps: [
          '10^4 is 10000.',
          'Multiply: 4.5 × 10000 = 45000.',
          'The standard number is 45000 people.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb273',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'The number of grains of sand on a beach is estimated at 7 × 10^9. Write this as a standard number.',
        answerValue: 7000000000,
        steps: [
          '10^9 is 1000000000.',
          'Multiply: 7 × 1000000000 = 7000000000.',
          'The standard number is 7000000000.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb274',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A city uses 2.6 × 10^5 litres of water in an hour. Write this as a standard number of litres.',
        answerValue: 260000,
        steps: [
          '10^5 is 100000.',
          'Multiply: 2.6 × 100000 = 260000.',
          'The standard number is 260000 litres.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb275',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A book has about 9.1 × 10^3 words in its first chapter. Write this as a standard number of words.',
        answerValue: 9100,
        steps: [
          '10^3 is 1000.',
          'Multiply: 9.1 × 1000 = 9100.',
          'The standard number is 9100 words.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb276',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A video was viewed 1.08 × 10^7 times. Write this as a standard number of views.',
        answerValue: 10800000,
        steps: [
          '10^7 is 10000000.',
          'Multiply: 1.08 × 10000000 = 10800000.',
          'The standard number is 10800000 views.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb277',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A small ant colony has 5.4 × 10^2 ants. Write this as a standard number of ants.',
        answerValue: 540,
        steps: [
          '10^2 is 100.',
          'Multiply: 5.4 × 100 = 540.',
          'The standard number is 540 ants.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb278',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'A river carries 6.75 × 10^6 litres of water past a bridge each day. Write this as a standard number of litres.',
        answerValue: 6750000,
        steps: [
          '10^6 is 1000000.',
          'Multiply: 6.75 × 1000000 = 6750000.',
          'The standard number is 6750000 litres.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      wordProblem(
        id: 'wxb279',
        grade: GradeLevel.eight,
        strand: Strand.number,
        topic: 'Scientific notation',
        question:
            'The distance to a nearby star is about 8.3 × 10^8 km by one rough estimate used in class. Write this as a standard number of km.',
        answerValue: 830000000,
        steps: [
          '10^8 is 100000000.',
          'Multiply: 8.3 × 100000000 = 830000000.',
          'The standard number is 830000000 km.',
        ],
        hint: 'Multiply the coefficient by the power of ten.',
      ),
      // Simple interest, grade 8, 9 new items.
      wordProblem(
        id: 'wxb280',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Ana saves \$500 in an account paying 4% simple interest per year. How much interest will she earn in 2 years, in dollars?',
        answerValue: 40,
        answerText: '\$40',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 500 × 0.04 × 2 = 40.',
          'She earns \$40 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb281',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Ben invests \$1200 at 3% simple interest per year. How much interest will he earn in 4 years, in dollars?',
        answerValue: 144,
        answerText: '\$144',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 1200 × 0.03 × 4 = 144.',
          'He earns \$144 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb282',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Cara deposits \$250 at 6% simple interest per year. How much interest will she earn in 2 years, in dollars?',
        answerValue: 30,
        answerText: '\$30',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 250 × 0.06 × 2 = 30.',
          'She earns \$30 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb283',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Dan puts \$900 into an account paying 5% simple interest per year. How much interest will he earn in 3 years, in dollars?',
        answerValue: 135,
        answerText: '\$135',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 900 × 0.05 × 3 = 135.',
          'He earns \$135 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb284',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Emma invests \$1500 at 2% simple interest per year. How much interest will she earn in 5 years, in dollars?',
        answerValue: 150,
        answerText: '\$150',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 1500 × 0.02 × 5 = 150.',
          'She earns \$150 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb285',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Finn saves \$640 at 5% simple interest per year. How much interest will he earn in 2 years, in dollars?',
        answerValue: 64,
        answerText: '\$64',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 640 × 0.05 × 2 = 64.',
          'He earns \$64 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb286',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Gia borrows \$2000 at 4.5% simple interest per year. How much interest will she pay in 2 years, in dollars?',
        answerValue: 180,
        answerText: '\$180',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 2000 × 0.045 × 2 = 180.',
          'She pays \$180 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb287',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Hal deposits \$450 at 8% simple interest per year. How much interest will he earn in 3 years, in dollars?',
        answerValue: 108,
        answerText: '\$108',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 450 × 0.08 × 3 = 108.',
          'He earns \$108 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      wordProblem(
        id: 'wxb288',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Simple interest',
        question:
            'Ivy invests \$1100 at 3% simple interest per year. How much interest will she earn in 3 years, in dollars?',
        answerValue: 99,
        answerText: '\$99',
        steps: [
          'Use I = P × r × t with the rate as a decimal.',
          'I = 1100 × 0.03 × 3 = 99.',
          'She earns \$99 in interest.',
        ],
        hint: 'Multiply principal, rate, and time.',
      ),
      // Solving multi step equations, grade 8, 9 new items.
      wordProblem(
        id: 'wxb289',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'Jay bought 3 shirts at the same price and a \$7 cap. The total was \$31. If x is the price of one shirt in dollars, then 3x + 7 = 31. What is x?',
        answerValue: 8,
        steps: [
          'Subtract 7 from both sides: 3x = 24.',
          'Divide both sides by 3: x = 8.',
          'x = 8, so one shirt costs \$8.',
        ],
        hint: 'Undo the addition first, then the multiplication.',
      ),
      wordProblem(
        id: 'wxb290',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'A number multiplied by 5 and then reduced by 9 gives 41, so 5x $minus 9 = 41. What is x?',
        answerValue: 10,
        steps: [
          'Add 9 to both sides: 5x = 50.',
          'Divide both sides by 5: x = 10.',
          'x = 10.',
        ],
        hint: 'Undo the subtraction first, then the multiplication.',
      ),
      wordProblem(
        id: 'wxb291',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'Kim and Lou together score 45 points. Kim scores 2x points and Lou scores 3x points, so 2x + 3x = 45. What is x?',
        answerValue: 9,
        steps: [
          'Combine like terms: 2x + 3x = 5x, so 5x = 45.',
          'Divide both sides by 5: x = 9.',
          'x = 9.',
        ],
        hint: 'Combine the x terms first.',
      ),
      wordProblem(
        id: 'wxb292',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'A class makes 4 gift bags. Each bag holds 2 fewer items than a full set of x items, and the bags hold 24 items in all, so 4(x $minus 2) = 24. What is x?',
        answerValue: 8,
        steps: [
          'Divide both sides by 4: x $minus 2 = 6.',
          'Add 2 to both sides: x = 8.',
          'x = 8 chocolates in a full row.',
        ],
        hint: 'Undo the multiplication outside the brackets first.',
      ),
      wordProblem(
        id: 'wxb293',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'Two savings jars are compared. One follows 6x + 5 and the other follows 2x + 29, and the amounts are equal. Solve 6x + 5 = 2x + 29. What is x?',
        answerValue: 6,
        steps: [
          'Subtract 2x from both sides: 4x + 5 = 29.',
          'Subtract 5 from both sides: 4x = 24.',
          'Divide both sides by 4: x = 6.',
        ],
        hint: 'Get all the x terms on one side first.',
      ),
      wordProblem(
        id: 'wxb294',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'Half of a number plus 7 equals 15, so x ÷ 2 + 7 = 15. What is x?',
        answerValue: 16,
        steps: [
          'Subtract 7 from both sides: x ÷ 2 = 8.',
          'Multiply both sides by 2: x = 16.',
          'x = 16.',
        ],
        hint: 'Undo the addition first, then the division.',
      ),
      wordProblem(
        id: 'wxb295',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'Two garden hoses fill a tank. Their levels match when 7x $minus 4 = 3x + 24, where x is minutes. What is x?',
        answerValue: 7,
        steps: [
          'Subtract 3x from both sides: 4x $minus 4 = 24.',
          'Add 4 to both sides: 4x = 28.',
          'Divide both sides by 4: x = 7.',
        ],
        hint: 'Get all the x terms on one side first.',
      ),
      wordProblem(
        id: 'wxb296',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'A baker packs muffins onto 3 trays. Each tray holds 4 more than x muffins, and there are 39 muffins in all, so 3(x + 4) = 39. What is x?',
        answerValue: 9,
        steps: [
          'Divide both sides by 3: x + 4 = 13.',
          'Subtract 4 from both sides: x = 9.',
          'x = 9.',
        ],
        hint: 'Undo the multiplication outside the brackets first.',
      ),
      wordProblem(
        id: 'wxb297',
        grade: GradeLevel.eight,
        strand: Strand.algebra,
        topic: 'Solving multi step equations',
        question:
            'A number multiplied by 8 and then increased by 6 gives 46, so 8x + 6 = 46. What is x?',
        answerValue: 5,
        steps: [
          'Subtract 6 from both sides: 8x = 40.',
          'Divide both sides by 8: x = 5.',
          'x = 5.',
        ],
        hint: 'Undo the addition first, then the multiplication.',
      ),
      // Surface area and volume of cylinders and prisms, grade 8, 9 new items.
      wordProblem(
        id: 'wxb298',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A cylindrical can has radius 3 cm and height 8 cm. Using 3.14 for pi, what is its volume, in cubic cm?',
        answerValue: 226.08,
        steps: [
          'Base area: 3.14 × 9 = 28.26.',
          'Multiply by the height: 28.26 × 8 = 226.08.',
          'The volume is 226.08 cubic cm.',
        ],
        hint: 'Volume is base area times height.',
      ),
      wordProblem(
        id: 'wxb299',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A closed cylindrical jar has radius 2 cm and height 5 cm. Using 3.14 for pi, what is its total surface area, in square cm?',
        answerValue: 87.92,
        steps: [
          'The two ends: 2 × 3.14 × 4 = 25.12.',
          'The curved side: 2 × 3.14 × 2 × 5 = 62.8.',
          'Add them: 25.12 + 62.8 = 87.92, so the surface area is 87.92 square cm.',
        ],
        hint: 'Add the two circular ends to the curved side.',
      ),
      wordProblem(
        id: 'wxb300',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A rectangular prism box is 9 cm long, 4 cm wide, and 6 cm high. What is its volume, in cubic cm?',
        answerValue: 216,
        steps: [
          'Volume is length times width times height.',
          '9 × 4 × 6 = 216.',
          'The volume is 216 cubic cm.',
        ],
        hint: 'Multiply all three sides together.',
      ),
      wordProblem(
        id: 'wxb301',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A rectangular prism is 5 cm long, 3 cm wide, and 4 cm high. What is its surface area, in square cm?',
        answerValue: 94,
        steps: [
          'The three face pairs are 5 × 3 = 15, 5 × 4 = 20, and 3 × 4 = 12.',
          'Add them: 15 + 20 + 12 = 47.',
          'Double it: 2 × 47 = 94, so the surface area is 94 square cm.',
        ],
        hint: 'Find the three different faces, add them, then double.',
      ),
      wordProblem(
        id: 'wxb302',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A cylindrical tank has radius 7 m and height 3 m. Using 3.14 for pi, what is its volume, in cubic m?',
        answerValue: 461.58,
        steps: [
          'Base area: 3.14 × 49 = 153.86.',
          'Multiply by the height: 153.86 × 3 = 461.58.',
          'The volume is 461.58 cubic m.',
        ],
        hint: 'Volume is base area times height.',
      ),
      wordProblem(
        id: 'wxb303',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A closed cylinder has radius 5 cm and height 4 cm. Using 3.14 for pi, what is its total surface area, in square cm?',
        answerValue: 282.6,
        steps: [
          'The two ends: 2 × 3.14 × 25 = 157.',
          'The curved side: 2 × 3.14 × 5 × 4 = 125.6.',
          'Add them: 157 + 125.6 = 282.6, so the surface area is 282.6 square cm.',
        ],
        hint: 'Add the two circular ends to the curved side.',
      ),
      wordProblem(
        id: 'wxb304',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A triangular prism has a triangle end with base 8 cm and height 6 cm, and the prism is 7 cm long. What is its volume, in cubic cm?',
        answerValue: 168,
        steps: [
          'The triangle end has area 8 × 6 ÷ 2 = 24 square cm.',
          'Multiply by the length: 24 × 7 = 168.',
          'The volume is 168 cubic cm.',
        ],
        hint: 'Find the area of the triangle end first, then multiply by the length.',
      ),
      wordProblem(
        id: 'wxb305',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A cube shaped box has sides of 5 cm. What is its volume, in cubic cm?',
        answerValue: 125,
        steps: [
          'A cube multiplies the same side three times.',
          '5 × 5 × 5 = 125.',
          'The volume is 125 cubic cm.',
        ],
        hint: 'Multiply the side by itself three times.',
      ),
      wordProblem(
        id: 'wxb306',
        grade: GradeLevel.eight,
        strand: Strand.spatial,
        topic: 'Surface area and volume of cylinders and prisms',
        question:
            'A cylindrical drum has radius 4 m and height 10 m. Using 3.14 for pi, what is its volume, in cubic m?',
        answerValue: 502.4,
        steps: [
          'Base area: 3.14 × 16 = 50.24.',
          'Multiply by the height: 50.24 × 10 = 502.4.',
          'The volume is 502.4 cubic m.',
        ],
        hint: 'Volume is base area times height.',
      ),
      // Unit pricing and tax, grade 8, 8 new items.
      wordProblem(
        id: 'wxb307',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'A game costs \$60 before tax. With 13% HST, what is the total cost, in dollars?',
        answerValue: 67.8,
        answerText: '\$67.80',
        steps: [
          'Tax: 0.13 × 60 = 7.8.',
          'Add it on: 60 + 7.8 = 67.8.',
          'The total cost is \$67.80.',
        ],
        hint: 'Find the tax, then add it to the price.',
      ),
      wordProblem(
        id: 'wxb308',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'A 6 pack of juice boxes costs \$4.50. What is the price per juice box, in dollars?',
        answerValue: 0.75,
        answerText: '\$0.75',
        steps: [
          'Divide the pack price by the number of boxes.',
          '4.50 ÷ 6 = 0.75.',
          'The price per juice box is \$0.75.',
        ],
        hint: 'Divide the total price by the count.',
      ),
      wordProblem(
        id: 'wxb309',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'A bike costs \$150 before tax. How much is the 13% HST on the bike, in dollars?',
        answerValue: 19.5,
        answerText: '\$19.50',
        steps: [
          'Tax is 13% of the price.',
          '0.13 × 150 = 19.5.',
          'The HST is \$19.50.',
        ],
        hint: 'Multiply the price by 0.13.',
      ),
      wordProblem(
        id: 'wxb310',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'Rice costs \$9 for 3 kg at one store and \$14 for 5 kg at another. How much cheaper per kilogram is the second store, in dollars?',
        answerValue: 0.2,
        answerText: '\$0.20',
        steps: [
          'Unit price at the first store: 9 ÷ 3 = 3 dollars per kg.',
          'Unit price at the second store: 14 ÷ 5 = 2.8 dollars per kg.',
          'Subtract: 3 $minus 2.8 = 0.2, so the second store is \$0.20 cheaper per kg.',
        ],
        hint: 'Find both unit prices, then compare.',
      ),
      wordProblem(
        id: 'wxb311',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'Shoes cost \$80 before tax. With 13% HST, what is the total cost, in dollars?',
        answerValue: 90.4,
        answerText: '\$90.40',
        steps: [
          'Tax: 0.13 × 80 = 10.4.',
          'Add it on: 80 + 10.4 = 90.4.',
          'The total cost is \$90.40.',
        ],
        hint: 'Find the tax, then add it to the price.',
      ),
      wordProblem(
        id: 'wxb312',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'A pack of 12 granola bars costs \$7.20. What is the price per bar, in dollars?',
        answerValue: 0.6,
        answerText: '\$0.60',
        steps: [
          'Divide the pack price by the number of bars.',
          '7.20 ÷ 12 = 0.6.',
          'The price per bar is \$0.60.',
        ],
        hint: 'Divide the total price by the count.',
      ),
      wordProblem(
        id: 'wxb313',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'A jacket costs \$240 before tax. Only 5% GST applies. What is the total cost, in dollars?',
        answerValue: 252,
        answerText: '\$252',
        steps: [
          'Tax: 0.05 × 240 = 12.',
          'Add it on: 240 + 12 = 252.',
          'The total cost is \$252.',
        ],
        hint: 'Find the tax, then add it to the price.',
      ),
      wordProblem(
        id: 'wxb314',
        grade: GradeLevel.eight,
        strand: Strand.financial,
        topic: 'Unit pricing and tax',
        question:
            'A 4 litre jug of milk costs \$5.60. What is the price per litre, in dollars?',
        answerValue: 1.4,
        answerText: '\$1.40',
        steps: [
          'Divide the jug price by the number of litres.',
          '5.60 ÷ 4 = 1.4.',
          'The price per litre is \$1.40.',
        ],
        hint: 'Divide the total price by the count.',
      ),
    ];
