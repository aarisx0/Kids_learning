import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(AnimalGameApp());
}

class AnimalGameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animal Learning',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AnimalGameScreen(),
    );
  }
}

class AnimalGameScreen extends StatefulWidget {
  @override
  _AnimalGameScreenState createState() => _AnimalGameScreenState();
}

class _AnimalGameScreenState extends State<AnimalGameScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final stt.SpeechToText speechToText = stt.SpeechToText();
  final AudioPlayer audioPlayer = AudioPlayer();

  // List of animals with names, images, and sounds
  final List<Map<String, String>> animals = [
    {"name": "Dog", "image": "images/dog.jpeg", "sound": "dog.mp3"},
    {"name": "Cat", "image": "images/cat.jpeg", "sound": "cat.mp3"},
    {"name": "Lion", "image": "images/lion.jpeg", "sound": "lion.mp3"},
    {"name": "Elephant", "image": "images/elephant.jpeg", "sound": "elephant.mp3"},
    {"name": "Tiger", "image": "images/tiger.jpeg", "sound": "tiger.mp3"},
    {"name": "Monkey", "image": "images/monkey.jpeg", "sound": "monkey.mp3"},
    {"name": "Giraffe", "image": "images/giraffe.jpeg", "sound": "giraffe.mp3"},
    {"name": "Zebra", "image": "images/zebra.jpeg", "sound": "zebra.mp3"},
    {"name": "Panda", "image": "images/panda.jpeg", "sound": "panda.mp3"},
    {"name": "Kangaroo", "image": "images/kangaroo.jpeg", "sound": "kangaroo.mp3"},
  ];

  int currentIndex = 0;
  bool isVoiceRecognized = false;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
    WidgetsBinding.instance.addPostFrameCallback((_) => speakAnimal());
  }

  void _initializeSpeech() async {
    bool available = await speechToText.initialize();
    if (!available) {
      print("Speech recognition not available");
    }
  }

  Future<void> speakAnimal() async {
    await flutterTts.speak(animals[currentIndex]["name"]!);
  }

  Future<void> playAnimalSound() async {
    await audioPlayer.play(AssetSource("sounds/${animals[currentIndex]["sound"]}"));
  }

  void startListening() async {
    setState(() {
      isVoiceRecognized = false;
    });

    await speechToText.listen(onResult: (result) {
      if (result.recognizedWords.isNotEmpty) {
        setState(() {
          isVoiceRecognized = true;
        });
      }
    });
  }

  void nextAnimal() {
    setState(() {
      currentIndex = (currentIndex + 1) % animals.length;
      isVoiceRecognized = false;
    });
    speakAnimal();
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: Stack(
      children: [
        // Background Image
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/Animals_BG.jpeg"), // Add the background image
              fit: BoxFit.cover, // Cover the entire screen
            ),
          ),
        ),
        // Foreground Content
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                animals[currentIndex]["image"]!,
                height: 250,
                width: 250,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 20),
              Text(
                animals[currentIndex]["name"]!,
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              SizedBox(height: 20),
              Text(
                isVoiceRecognized ? "Voice recognized! Tap next to continue." : "Say the animal name!",
                style: TextStyle(fontSize: 20, color: isVoiceRecognized ? Colors.green : Colors.black),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: speakAnimal,
                child: Text("🔊 Speak Animal", style: TextStyle(fontSize: 20)),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.lightGreenAccent),
                onPressed: playAnimalSound,
                child: Text("▶️ Play Animal Sound", style: TextStyle(fontSize: 20)),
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
                  onPressed: nextAnimal,
                  child: Text("Next Animal →", style: TextStyle(fontSize: 20)),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

}
