import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(AskThingsApp());
}

class AskThingsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ask for Things',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AskThingsScreen(),
    );
  }
}

class AskThingsScreen extends StatefulWidget {
  @override
  _AskThingsScreenState createState() => _AskThingsScreenState();
}

class _AskThingsScreenState extends State<AskThingsScreen> {
  final FlutterTts flutterTts = FlutterTts();
  int currentIndex = 0;

  List<Map<String, String>> items = [
    {
      "name": "Water Bottle",
      "itemImage": "images/waterbottle.jpeg",
      "actionImage": "images/wateract.jpeg"
    },
    {
      "name": "Food",
      "itemImage": "images/food.jpeg",
      "actionImage": "images/foodact.jpeg"
    },
  ];

  void speakRequest() async {
    String request = "I want ${items[currentIndex]['name']}";
    await flutterTts.speak(request);
  }

  void nextItem() {
    setState(() {
      currentIndex = (currentIndex + 1) % items.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ask for Things')),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              "images/AskThings_BG.jpeg", // Background image
              fit: BoxFit.cover,
            ),
          ),

          // Main Content
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center, // Reduced spacing
                  children: [
                    // Left Box: Item Image
                    Container(
                      width: 200,
                      height: 250,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue, width: 3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(
                        items[currentIndex]['itemImage']!,
                        fit: BoxFit.contain,
                      ),
                    ),

                    SizedBox(width: 30), // Reduced space between images

                    // Right Box: Action Image
                    Container(
                      width: 200,
                      height: 250,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green, width: 3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Image.asset(
                        items[currentIndex]['actionImage']!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Item Name
                Text(
                  items[currentIndex]['name']!,
                  style: TextStyle(
                    fontSize: 30, // Slightly increased font size
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    shadows: [
                      Shadow(
                        //blurRadius: 3.0,
                        color: Colors.black,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),

                // Buttons
                ElevatedButton(
                  onPressed: speakRequest,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    textStyle: TextStyle(fontSize: 20),
                  ),
                  child: Text("🔊 Ask"),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: nextItem,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    textStyle: TextStyle(fontSize: 20),
                  ),
                  child: Text("Next ➝"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}