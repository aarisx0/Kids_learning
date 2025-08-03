import 'package:autism/goodbad.dart';
import 'package:autism/math.dart';
import 'package:flutter/material.dart';
import 'nextscreen.dart';
import 'shapematching.dart';
import 'fruits.dart';
import 'animals.dart';
import 'alphabets.dart';
import 'numbers.dart';
import 'paint.dart'; 
import 'askthings.dart';

class MainScreen extends StatelessWidget {
  final List<String> imagePaths = [
    'images/Math_Icon.jpeg', // Placeholder for index 0
    'images/Shape_Matching.jpeg',
    'images/Numbers_Icon.jpeg',
    'images/Fruits_Icon.jpeg',
    'images/Animals_Icon.jpeg',
    'images/Alphabets_Icon.jpeg',
    'images/Paint_Icon.jpeg',
    'images/GB_Icon.jpeg', // Placeholder for extra screens
    'images/Ask_Icon.png',
    'images/Game_Icon.jpeg',
    'images/Game_Icon.jpeg',
    'images/Game_Icon.jpeg',
  ];

  final List<String> titles = [
    'Math Game',
    'Shape Matching',
    'Numbers Game',
    'Fruits Game',
    'Animals Game',
    'Alphabets Game',
    'Paint',
    'Good Touch Bad Touch',
    'Game 9',
    'Game 10',
    'Game 11',
    'Game 12',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Main Screen")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.2,
          ),
          itemCount: imagePaths.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (index == 1) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ShapeMatchingApp()));
                } else if (index == 2) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NumberGameApp()));
                } 
                else if (index == 0) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Math()));}
                else if (index == 3) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => FruitGameApp()));
                } else if (index == 4) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AnimalGameApp()));
                } else if (index == 5) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AlphabetGameApp()));
                } else if (index == 6) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PaintApp())); // Navigate to Paint
                }
                else if (index == 7) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => GoodBadTouchApp())); // Navigate to Paint
                }
                else if (index == 8) { 
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AskThingsApp())); // Navigate to Paint
                }
                else {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NextScreen(screenNumber: index + 1)));
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white, // Background color
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5,
                      spreadRadius: 1,
                      offset: const Offset(2, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Image.asset(
                          imagePaths[index],
                          fit: BoxFit.contain, // Ensure it fits inside the container
                        ),
                      ),
                    ),
                    Text(
                      titles[index],
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8), // Space below text
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
