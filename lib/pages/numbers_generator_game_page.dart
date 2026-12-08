
import 'dart:math';
import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState
    extends State<NumberGeneratorPage> {

  int number1 = 10;
  int number2 = 3;

  int correct = 0;
  int incorrect = 0;
  int round = 0;

  String message = 'Are the numbers equal?';

  void checkAnswer(bool answer) {
    if (round >= 10) return;

    setState(() {
      if ((number1 == number2) == answer) {
        correct++;
        message = 'Correct!';
      } else {
        incorrect++;
        message = 'Incorrect!';
      }

      round++;

      if (round < 10) {
        number1 = Random().nextInt(10) + 1;
        number2 = Random().nextInt(10) + 1;
      } else {
        message = 'Game Completed!';
      }
    });
  }

  void restartGame() {
    setState(() {
      number1 = 10;
      number2 = 3;
      correct = 0;
      incorrect = 0;
      round = 0;
      message = 'Are the numbers equal?';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              Container(
                height: 150,
                width: 150,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$number1',
                  style: const TextStyle(fontSize: 50),
                ),
              ),

              Container(
                height: 150,
                width: 150,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$number2',
                  style: const TextStyle(fontSize: 50),
                ),
              ),

            ],
          ),

          const SizedBox(height: 30),

          const Text(
            'Result',
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            'Correct: $correct',
            style: const TextStyle(fontSize: 25),
          ),

          Text(
            'Incorrect: $incorrect',
            style: const TextStyle(fontSize: 25),
          ),

          const SizedBox(height: 25),

          Text(
            message,
            style: const TextStyle(fontSize: 20),
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              ElevatedButton(
                onPressed: round < 10
                    ? () => checkAnswer(true)
                    : null,
                child: const Text('Same'),
              ),

              const SizedBox(width: 20),

              ElevatedButton(
                onPressed: round < 10
                    ? () => checkAnswer(false)
                    : null,
                child: const Text('Different'),
              ),

            ],
          ),

          const SizedBox(height: 40),

          Text('Round: $round / 10'),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: restartGame,
            child: const Text('Restart Game'),
          ),

        ],
      ),
    );
  }
}
