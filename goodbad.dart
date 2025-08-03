import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(GoodBadTouchApp());
}

class GoodBadTouchApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Good Touch & Bad Touch',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: GoodTouchScreen(),
    );
  }
}

class GoodTouchScreen extends StatefulWidget {
  @override
  _GoodTouchScreenState createState() => _GoodTouchScreenState();
}

class _GoodTouchScreenState extends State<GoodTouchScreen> {
  final AudioPlayer audioPlayer = AudioPlayer();
  String selectedLanguage = "English";

  final Map<String, Map<String, String>> content = {
    "English": {
      "title": "Good Touch",
      "description": "A hug from a parent or holding hands with a friend.",
      "audio": "sounds/good_touch.mp3"
    },
    "Tamil": {
      "title": "நல்ல தொடுதல்",
      "description": "அம்மா அரவணைப்பது, நண்பனுடன் கைபிடிப்பது நல்ல தொடுதல்.",
      "audio": "sounds/good_touch_tamil.mp3"
    }
  };

  void playAudio() async {
    await audioPlayer.play(AssetSource(content[selectedLanguage]!["audio"]!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(title: Text(content[selectedLanguage]!["title"]!)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<String>(
              value: selectedLanguage,
              items: ["English", "Tamil"].map((String language) {
                return DropdownMenuItem<String>(
                  value: language,
                  child: Text(language),
                );
              }).toList(),
              onChanged: (String? newLanguage) {
                setState(() {
                  selectedLanguage = newLanguage!;
                });
              },
            ),
            SizedBox(height: 20),
            Image.asset("images/good_touch.jpeg", height: 250),
            SizedBox(height: 20),
            Text(
              content[selectedLanguage]!["description"]!,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: playAudio,
              icon: Icon(Icons.volume_up),
              label: Text("Play Audio"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BadTouchScreen(selectedLanguage)),
                );
              },
              child: Text("Next → Bad Touch"),
            ),
          ],
        ),
      ),
    );
  }
}

class BadTouchScreen extends StatelessWidget {
  final String selectedLanguage;
  BadTouchScreen(this.selectedLanguage);

  final AudioPlayer audioPlayer = AudioPlayer();

  final Map<String, Map<String, String>> content = {
    "English": {
      "title": "Bad Touch",
      "description": "Unwanted or uncomfortable physical contact.",
      "audio": "sounds/bad_touch.mp3"
    },
    "Tamil": {
      "title": "கெட்ட தொடுதல்",
      "description": "விருப்பமில்லாமல் யாராவது தொடுவது கெட்ட தொடுதல்.",
      "audio": "sounds/bad_touch_tamil.mp3"
    }
  };

  void playAudio() async {
    await audioPlayer.play(AssetSource(content[selectedLanguage]!["audio"]!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      appBar: AppBar(title: Text(content[selectedLanguage]!["title"]!)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/bad_touch.jpeg", height: 250),
            SizedBox(height: 20),
            Text(
              content[selectedLanguage]!["description"]!,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: playAudio,
              icon: Icon(Icons.volume_up),
              label: Text("Play Audio"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("← Back to Good Touch"),
            ),
          ],
        ),
      ),
    );
  }
}