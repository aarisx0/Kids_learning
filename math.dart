import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(Math());
}

class Math extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      home: IntroPage(),
    );
  }
}

// Intro Page Widget
class IntroPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome To Maths Game',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => AdditionPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(20),
                ),
                child: Icon(
                  Icons.play_arrow,
                  size: 50,
                  color: Colors.blueAccent,
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// Addition Game Page
class AdditionPage extends StatefulWidget {
  @override
  _AdditionPageState createState() => _AdditionPageState();
}

class _AdditionPageState extends State<AdditionPage> {
  late int num1;
  late int num2;
  late int correctAnswer;
  late List<int> options;
  late String fruit;
  late String fruitImage;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    _generateNewQuestion();
  }

  void _generateNewQuestion() {
    num1 = random.nextInt(5) + 1;
    num2 = random.nextInt(5) + 1;
    correctAnswer = num1 + num2;

    List<String> fruits = ['Apple', 'Orange', 'Watermelon', 'Mango'];
    fruit = fruits[random.nextInt(fruits.length)];

    switch (fruit) {
      case 'Apple':
        fruitImage = 'images/Apple2.jpeg';
        break;
      case 'Orange':
        fruitImage = 'images/tangerine.jpeg';
        break;
      case 'Watermelon':
        fruitImage = 'images/Watermelon2.jpeg';
        break;
      case 'Mango':
        fruitImage = 'images/Mango2.jpeg';
        break;
      default:
        fruitImage = 'images/Apple2.jpeg';
    }

    Set<int> uniqueOptions = {correctAnswer};

    while (uniqueOptions.length < 4) {
      uniqueOptions.add(random.nextInt(9) + 1);
    }

    options = uniqueOptions.toList();
    options.shuffle();
  }

  void checkAnswer(BuildContext context, int answer) {
    if (answer == correctAnswer) {
      showFeedback(context, true);
    } else {
      showFeedback(context, false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'How many $fruit(s)?',
                style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(num1, (index) => Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Image.asset(
                    fruitImage,
                    height: 60,
                    width: 60,
                  ),
                )),
              ),
              Text(
                '+',
                style: TextStyle(color: Colors.blueAccent, fontSize: 40),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(num2, (index) => Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Image.asset(
                    fruitImage,
                    height: 60,
                    width: 60,
                  ),
                )),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOptionButton(context, options[0]),
                  SizedBox(width: 10),
                  _buildOptionButton(context, options[1]),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOptionButton(context, options[2]),
                  SizedBox(width: 10),
                  _buildOptionButton(context, options[3]),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton(BuildContext context, int answer) {
    return ElevatedButton(
      onPressed: () => checkAnswer(context, answer),
      style: ButtonStyle(
        shape: MaterialStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0))),
        padding: MaterialStateProperty.all(EdgeInsets.symmetric(
            vertical: 30.0, horizontal: 40.0)),
        backgroundColor: MaterialStateProperty.all(Colors.orangeAccent),
      ),
      child: Text(
        '$answer',
        style: TextStyle(fontSize: 40, color: Colors.white),
      ),
    );
  }

  void showFeedback(BuildContext context, bool isCorrect) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isCorrect ? Colors.green : Colors.red,
        title: Center(
          child: Text(
            isCorrect ? 'Correct!' : 'Try Again',
            style: TextStyle(fontSize: 30, color: Colors.white),
          ),
        ),
        content: Icon(
          isCorrect ? Icons.check_circle : Icons.cancel,
          size: 80,
          color: Colors.white,
        ),
      ),
    );

    if (isCorrect) {
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SubtractionPage()),
        );
      });
    } else {
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pop(context);
        setState(() {
          _generateNewQuestion();
        });
      });
    }
  }
}

class SubtractionPage extends StatefulWidget {
  @override
  _SubtractionPageState createState() => _SubtractionPageState();
}

class _SubtractionPageState extends State<SubtractionPage> {
  late int num1;
  late int num2;
  late int correctAnswer;
  late List<int> options;
  late String fruit;
  late String fruitImage;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    _generateNewQuestion();
  }

  void _generateNewQuestion() {
    num1 = random.nextInt(5) + 1;
    num2 = random.nextInt(num1) + 1;
    correctAnswer = num1 - num2;

    List<String> fruits = ['Apple', 'Orange', 'Watermelon', 'Mango'];
    fruit = fruits[random.nextInt(fruits.length)];

    switch (fruit) {
      case 'Apple':
        fruitImage = 'images/Apple2.jpeg';
        break;
      case 'Orange':
        fruitImage = 'images/tangerine.jpeg';
        break;
      case 'Watermelon':
        fruitImage = 'images/Watermelon2.jpeg';
        break;
      case 'Mango':
        fruitImage = 'images/Mango2.jpeg';
        break;
      default:
        fruitImage = 'images/Apple2.jpeg';
    }

    Set<int> uniqueOptions = {correctAnswer};

    while (uniqueOptions.length < 4) {
      uniqueOptions.add(random.nextInt(9) + 1);
    }

    options = uniqueOptions.toList();
    options.shuffle();
  }

  void checkAnswer(BuildContext context, int answer) {
    if (answer == correctAnswer) {
      showFeedback(context, true);
    } else {
      showFeedback(context, false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'How many $fruit(s) left?',
                style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(num1, (index) => Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Image.asset(
                    fruitImage,
                    height: 60,
                    width: 60,
                  ),
                )),
              ),
              Text(
                '-',
                style: TextStyle(color: Colors.blueAccent, fontSize: 40),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(num2, (index) => Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Image.asset(
                    fruitImage,
                    height: 60,
                    width: 60,
                  ),
                )),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOptionButton(context, options[0]),
                  SizedBox(width: 10),
                  _buildOptionButton(context, options[1]),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildOptionButton(context, options[2]),
                  SizedBox(width: 10),
                  _buildOptionButton(context, options[3]),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton(BuildContext context, int answer) {
    return ElevatedButton(
      onPressed: () => checkAnswer(context, answer),
      style: ButtonStyle(
        shape: MaterialStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0))),
        padding: MaterialStateProperty.all(EdgeInsets.symmetric(
            vertical: 30.0, horizontal: 40.0)),
        backgroundColor: MaterialStateProperty.all(Colors.orangeAccent),
      ),
      child: Text(
        '$answer',
        style: TextStyle(fontSize: 40, color: Colors.white),
      ),
    );
  }

  void showFeedback(BuildContext context, bool isCorrect) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isCorrect ? Colors.green : Colors.red,
        title: Center(
          child: Text(
            isCorrect ? 'Correct!' : 'Try Again',
            style: TextStyle(fontSize: 30, color: Colors.white),
          ),
        ),
        content: Icon(
          isCorrect ? Icons.check_circle : Icons.cancel,
          size: 80,
          color: Colors.white,
        ),
      ),
    );

    if (isCorrect) {
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => EndPage()),
        );
      });
    } else {
      Future.delayed(Duration(seconds: 1), () {
        Navigator.pop(context);
        setState(() {
          _generateNewQuestion();
        });
      });
    }
  }
}



class EndPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Congratulations!',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => IntroPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                      vertical: 15.0, horizontal: 40.0),
                ),
                child: Text(
                  'Replay Game',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}