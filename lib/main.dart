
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
  final TextEditingController controller = TextEditingController();

  int randomNumber = Random().nextInt(100) + 1;
  int correct = 0;
  int incorrect = 0;

  String result = 'Enter a number and check!';
  String status = '';

  void checkNumber() {
    int? userNumber = int.tryParse(controller.text);

    if (userNumber == null || userNumber < 1 || userNumber > 100) {
      setState(() {
        result = 'Enter a number between 1 and 100';
        status = '';
      });
      return;
    }

    setState(() {
      if (userNumber == randomNumber) {
        correct++;
        status = 'You Win!';
      } else {
        incorrect++;
        status = 'You Lose!';
      }

      result = 'Your number: $userNumber | Random: $randomNumber';

      randomNumber = Random().nextInt(100) + 1;
      controller.clear();
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      randomNumber = Random().nextInt(100) + 1;
      controller.clear();
      result = 'Enter a number and check!';
      status = '';
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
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

            // Number boxes
            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      labelText: 'Your Number',
                      border: OutlineInputBorder(),
                      hintText: '1-100',
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: Container(
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      '$randomNumber',
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 25),

            // Check button
            ElevatedButton(
              onPressed: checkNumber,
              child: const Text('Check Result'),
            ),

            const SizedBox(height: 25),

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
                fontSize: 18,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Incorrect: $incorrect',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              status,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              result,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: resetGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Reset'),
            ),

          ],
        ),
      ),
    );
  }
}
