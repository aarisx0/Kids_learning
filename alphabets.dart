import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

void main() {
  runApp(AlphabetGameApp());
}

class AlphabetGameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alphabet Learning',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: AlphabetGameScreen(),
    );
  }
}

class AlphabetGameScreen extends StatefulWidget {
  @override
  _AlphabetGameScreenState createState() => _AlphabetGameScreenState();
}

class _AlphabetGameScreenState extends State<AlphabetGameScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final stt.SpeechToText speechToText = stt.SpeechToText();

  String currentLetter = "B";
  int currentIndex = 0;
  bool isVoiceRecognized = false;

  List<String> alphabet = [
    "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L",
    "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"
  ];

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
    WidgetsBinding.instance.addPostFrameCallback((_) => speakLetter());
  }

  void _initializeSpeech() async {
    bool available = await speechToText.initialize();
    if (!available) {
      print("Speech recognition not available");
    }
  }

  Future<void> speakLetter() async {
    await flutterTts.speak(currentLetter);
  }

  void startListening() async {
    setState(() {
      isVoiceRecognized = false;
    });

    await speechToText.listen(onResult: (result) {
      String spokenText = result.recognizedWords.toUpperCase();
      if (spokenText.isNotEmpty) {
        setState(() {
          isVoiceRecognized = true;
        });
      }
    });
  }

  void nextLetter() {
    setState(() {
      if (currentIndex < alphabet.length - 1) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }
      currentLetter = alphabet[currentIndex];
      isVoiceRecognized = false;
    });
    speakLetter();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Alphabet Learning'),
        backgroundColor: Colors.purple,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/Alphabets_BG.jpeg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                currentLetter,
                style: TextStyle(
                  fontSize: 150,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Adjust based on the background
                  shadows: [
                    Shadow(blurRadius: 5, color: Colors.black, offset: Offset(3, 3))
                  ],
                ),
              ),
              SizedBox(height: 20),
              isVoiceRecognized
                  ? Text("Voice recognized! Tap next to continue.",
                      style: TextStyle(fontSize: 30, color: Colors.green, fontWeight: FontWeight.bold))
                  : Text("Say the letter!", style: TextStyle(fontSize: 20, color: Colors.black)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: speakLetter,
                child: Text("🔊 Speak Letter", style: TextStyle(fontSize: 20)),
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
                  onPressed: nextLetter,
                  child: Text("Next Letter →", style: TextStyle(fontSize: 20)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
