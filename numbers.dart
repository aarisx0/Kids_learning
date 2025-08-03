// ignore_for_file: unused_import

import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:http/http.dart' as http;

void main() {
  runApp(NumberGameApp());
}

class NumberGameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Learning',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: NumberGameScreen(),
    );
  }
}

class NumberGameScreen extends StatefulWidget {
  @override
  _NumberGameScreenState createState() => _NumberGameScreenState();
}

class _NumberGameScreenState extends State<NumberGameScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final stt.SpeechToText speechToText = stt.SpeechToText();
  final Random random = Random();

  String currentNumber = "0";
  bool isVoiceRecognized = false;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
    WidgetsBinding.instance.addPostFrameCallback((_) => speakNumber());
  }

  void _initializeSpeech() async {
    bool available = await speechToText.initialize();
    if (!available) {
      print("Speech recognition not available");
    }
  }

  Future<void> speakNumber() async {
    await flutterTts.speak(currentNumber);
  }

  void startListening() async {
    setState(() {
      isVoiceRecognized = false;
    });

    await speechToText.listen(onResult: (result) {
      String spokenText = result.recognizedWords;
      if (spokenText.isNotEmpty) {
        setState(() {
          isVoiceRecognized = true;
        });
      }
    });
  }

  void nextNumber() {
    int randomNum = random.nextInt(10); // Generates number between 0-9
    setState(() {
      currentNumber = randomNum.toString();
      isVoiceRecognized = false;
    });
    speakNumber();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/Numbers_BG.jpeg"),
            fit: BoxFit.cover, // Adjusts the image to cover the full screen
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                currentNumber,
                style: TextStyle(
                  fontSize: 150,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              SizedBox(height: 20),
              isVoiceRecognized
                  ? Text("Voice recognized! Tap next to continue.",
                      style: TextStyle(fontSize: 30, color: Colors.green))
                  : Text("Say the number!", style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: speakNumber,
                child: Text("🔊 Speak Number", style: TextStyle(fontSize: 20)),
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
                  onPressed: nextNumber,
                  child: Text("Next Number →", style: TextStyle(fontSize: 20)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
