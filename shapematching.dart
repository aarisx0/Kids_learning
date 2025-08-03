import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(ShapeMatchingApp());
}

class ShapeMatchingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shape Matching Game',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ShapeMatchingScreen(),
    );
  }
}

class ShapeMatchingScreen extends StatefulWidget {
  @override
  _ShapeMatchingScreenState createState() => _ShapeMatchingScreenState();
}

class _ShapeMatchingScreenState extends State<ShapeMatchingScreen> {
  // Tracks if shapes are matched
  Map<String, bool> matchedShapes = {};

  // Text-to-Speech instance
  final FlutterTts flutterTts = FlutterTts();

  // Define shapes and their targets
  final List<Map<String, dynamic>> shapes = [
    {'shape': Icons.circle, 'color': Colors.red, 'key': 'circle'},
    {'shape': Icons.square, 'color': Colors.blue, 'key': 'square'},
    {'shape': Icons.star, 'color': Colors.green, 'key': 'star'},
  ];

  // List of background colors
  final List<Color> backgroundColors = [
    Colors.lightBlue.shade100,
    Colors.pink.shade100,
    Colors.yellow.shade100,
    Colors.purple.shade100,
    Colors.orange.shade100,
  ];
  int currentColorIndex = 0;

  // Announce the shape name
  Future<void> announceShape(String shapeName) async {
    await flutterTts.speak("Great job! You matched the $shapeName!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shape Matching Game'),
      ),
      body: AnimatedContainer(
        duration: Duration(seconds: 3),
        color: backgroundColors[currentColorIndex],
        child: Column(
          children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                children: shapes.map((item) {
                  return DragTarget<String>(
                    onAccept: (data) {
                      if (data == item['key']) {
                        setState(() {
                          matchedShapes[item['key']] = true;
                          currentColorIndex = (currentColorIndex + 1) %
                              backgroundColors.length; // Change background color
                        });
                        announceShape(item['key']); // Announce shape name
                      }
                    },
                    builder: (context, candidateData, rejectedData) {
                      return Container(
                        margin: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: matchedShapes[item['key']] == true
                              ? item['color']
                              : Colors.grey[300],
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          item['shape'],
                          color: matchedShapes[item['key']] == true
                              ? Colors.white
                              : Colors.black,
                          size: 50,
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                children: shapes.map((item) {
                  return Draggable<String>(
                    data: item['key'],
                    feedback: Icon(
                      item['shape'],
                      color: item['color'],
                      size: 50,
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.5,
                      child: Icon(
                        item['shape'],
                        color: item['color'],
                        size: 50,
                      ),
                    ),
                    child: Icon(
                      item['shape'],
                      color: item['color'],
                      size: 50,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}