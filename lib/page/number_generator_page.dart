import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random random = Random();

  int firstNumber = 0;
  int secondNumber = 0;

  int correct = 0;
  int incorrect = 0;
  int attempts = 0;

  bool gameOver = false;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate random numbers
  void generateNumbers() {
    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;

    while (firstNumber == secondNumber) {
      secondNumber = random.nextInt(100) + 1;
    }
  }

  // Check selected number
  void checkAnswer(bool isFirst) {
    if (gameOver) return;

    setState(() {
      int selectedNumber = isFirst ? firstNumber : secondNumber;

      int greaterNumber = max(firstNumber, secondNumber);

      if (selectedNumber == greaterNumber) {
        correct++;
      } else {
        incorrect++;
      }

      attempts++;

      if (attempts == 10) {
        gameOver = true;
      } else {
        generateNumbers();
      }
    });
  }

  // Reset game
  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      attempts = 0;
      gameOver = false;

      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],

      appBar: AppBar(
        title: const Text(
          'Number Generator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Attempt counter
              Text(
                'Attempt: $attempts / 10',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // Number buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  numberButton(firstNumber, true),

                  numberButton(secondNumber, false),
                ],
              ),

              const SizedBox(height: 40),

              // Show result only after 10 attempts
              if (gameOver) ...[
                const Text(
                  'Result',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                // Correct answers
                Text(
                  'Correct : $correct',
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Incorrect answers
                Text(
                  'Incorrect : $incorrect',
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                // Final result
                Text(
                  correct >= 5 ? 'You Won!' : 'You Lose!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: correct >= 5 ? Colors.green : Colors.red,
                  ),
                ),
              ] else ...[
                const Text(
                  'Choose the greater number!',
                  style: TextStyle(fontSize: 16),
                ),
              ],

              const SizedBox(height: 25),

              // Reset button
              ElevatedButton(
                onPressed: resetGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 15,
                  ),
                ),
                child: const Text('Reset', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable number button
  Widget numberButton(int number, bool isFirst) {
    return SizedBox(
      width: 110,
      height: 110,

      child: ElevatedButton(
        onPressed: gameOver ? null : () => checkAnswer(isFirst),

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 5,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: const BorderSide(color: Colors.amber, width: 2),
          ),
        ),

        child: Text(
          '$number',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
