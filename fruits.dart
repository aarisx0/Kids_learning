  import 'package:flutter/material.dart';
  import 'package:flutter_tts/flutter_tts.dart';
  import 'package:speech_to_text/speech_to_text.dart' as stt;

  void main() {
    runApp(FruitGameApp());
  }

  class FruitGameApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fruit Learning',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: FruitGameScreen(),
      );
    }
  }

  class FruitGameScreen extends StatefulWidget {
    @override
    _FruitGameScreenState createState() => _FruitGameScreenState();
  }

  class _FruitGameScreenState extends State<FruitGameScreen> {
    final FlutterTts flutterTts = FlutterTts();
    final stt.SpeechToText speechToText = stt.SpeechToText();

    final List<Map<String, String>> fruits = [
      {"name": "Apple", "image": "images/apple.jpeg"},
      {"name": "Banana", "image": "images/banana.jpeg"},
      {"name": "Grapes", "image": "images/grapes.jpeg"},
      {"name": "Mango", "image": "images/mango.jpeg"},
      {"name": "Orange", "image": "images/orange.jpeg"},
      {"name": "Pineapple", "image": "images/pineapple.jpeg"},
      {"name": "Strawberry", "image": "images/strawberry.jpeg"},
      {"name": "Watermelon", "image": "images/watermelon.jpeg"},
      {"name": "Cherry", "image": "images/cherry.jpeg"},
      {"name": "Pear", "image": "images/pear.jpeg"},
    ];

    int currentIndex = 0;
    bool isVoiceRecognized = false;

    @override
    void initState() {
      super.initState();
      _initializeSpeech();
      WidgetsBinding.instance.addPostFrameCallback((_) => speakFruit());
    }

    void _initializeSpeech() async {
      bool available = await speechToText.initialize();
      if (!available) {
        print("Speech recognition not available");
      }
    }

    Future<void> speakFruit() async {
      await flutterTts.speak(fruits[currentIndex]["name"]!);
    }

    void startListening() async {
      setState(() => isVoiceRecognized = false);

      await speechToText.listen(onResult: (result) {
        if (result.recognizedWords.isNotEmpty) {
          setState(() => isVoiceRecognized = true);
          speechToText.stop(); // Stop listening once recognized
        }
      });
    }

    void nextFruit() {
      setState(() {
        currentIndex = (currentIndex + 1) % fruits.length;
        isVoiceRecognized = false;
      });
      speakFruit();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.purple[50],
        appBar: AppBar(
          title: Text('Fruit Learning'),
          backgroundColor: Colors.purple,
        ),
        body: Stack(
          children:[
            Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/Fruits_BG.jpeg"), // Add the background image
              fit: BoxFit.cover, // Cover the entire screen
            ),
          ),
        ),
             Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Image.asset(
                  fruits[currentIndex]["image"]!,
                  height: 250,
                  width: 250,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 20),
                Text(
                  fruits[currentIndex]["name"]!,
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 20),
                isVoiceRecognized
                    ? Text(
                        "Voice recognized! Tap next to continue.",
                        style: TextStyle(fontSize: 20, color: Colors.green),
                      )
                    : Text(
                        "Say the fruit name!",
                        style: TextStyle(fontSize: 20),
                      ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: speakFruit,
                  child: Text("🔊 Speak Fruit", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  onPressed: startListening,
                  child: Text("🎤 Listen to Voice", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(height: 20),
                if (isVoiceRecognized)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: nextFruit,
                    child: Text("Next Fruit →", style: TextStyle(fontSize: 20)),
                  ),
              ],
            ),
          ),]
        ),
      );
    }
  }
