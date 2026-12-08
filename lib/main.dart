
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGenerator(),
    );
  }
}

class NumberGenerator extends StatefulWidget {
  const NumberGenerator({super.key});

  @override
  State<NumberGenerator> createState() =>
      _NumberGeneratorState();
}

class _NumberGeneratorState extends State<NumberGenerator> {

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int chances = 0;

  String result = 'Choose the bigger number!';
  String status = '';

  bool gameOver = false;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate two random numbers
  void generateNumbers() {
    number1 = Random().nextInt(100) + 1;

    do {
      number2 = Random().nextInt(100) + 1;
    } while (number1 == number2);
  }

  // Check the selected number
  void checkAnswer(int selectedNumber) {

    if (gameOver) return;

    setState(() {

      chances++;

      int biggerNumber = max(number1, number2);

      if (selectedNumber == biggerNumber) {
        correct++;
        result = 'Correct Answer!';
      } else {
        incorrect++;
        result = 'Incorrect Answer!';
      }

      // Check after 10 chances
      if (chances >= 10) {

        gameOver = true;

        if (correct > incorrect) {
          status = 'YOU WIN!';
        } else if (incorrect > correct) {
          status = 'YOU LOSE!';
        } else {
          status = 'IT IS A DRAW!';
        }

      } else {
        generateNumbers();
      }

    });
  }

  // Reset the game
  void resetGame() {

    setState(() {

      correct = 0;
      incorrect = 0;
      chances = 0;

      result = 'Choose the bigger number!';
      status = '';

      gameOver = false;

      generateNumbers();

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Number Generator'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Text(
              'Choose the Bigger Number',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Two number boxes
            Row(

              children: [

                Expanded(

                  child: InkWell(

                    onTap: gameOver
                        ? null
                        : () => checkAnswer(number1),

                    child: Container(

                      height: 100,

                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.blue,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        '$number1',
                        style: const TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ),

                  ),

                ),

                const SizedBox(width: 20),

                Expanded(

                  child: InkWell(

                    onTap: gameOver
                        ? null
                        : () => checkAnswer(number2),

                    child: Container(

                      height: 100,

                      alignment: Alignment.center,

                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.blue,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        '$number2',
                        style: const TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ),

                  ),

                ),

              ],

            ),

            const SizedBox(height: 30),

            Text(
              'Chances: $chances / 10',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            const Text(
              'Result',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Correct: $correct',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Incorrect: $incorrect',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              gameOver ? status : result,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: gameOver
                    ? Colors.blue
                    : Colors.black,
              ),
            ),

            const SizedBox(height: 25),

            if (gameOver)

              ElevatedButton(

                onPressed: resetGame,

                child: const Text('Play Again'),

              ),

          ],

        ),

      ),

    );

  }
}
