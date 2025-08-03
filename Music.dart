import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  runApp(RelaxingMusicApp());
}

class RelaxingMusicApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Relaxing Music',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RelaxingMusicScreen(),
    );
  }
}

class RelaxingMusicScreen extends StatefulWidget {
  @override
  _RelaxingMusicScreenState createState() => _RelaxingMusicScreenState();
}

class _RelaxingMusicScreenState extends State<RelaxingMusicScreen> {
  final AudioPlayer audioPlayer = AudioPlayer();
  bool isPlaying = false;

  void playMusic() async {
    await audioPlayer.play(AssetSource("sounds/therapy.mp3"));
    setState(() {
      isPlaying = true;
    });
  }

  void stopMusic() async {
    await audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              "images/Rain_Background.jpeg", // Make sure this image is in your assets folder
              fit: BoxFit.cover,
            ),
          ),

          // Background Rain Animation
          Positioned.fill(
            child: Stack(
              children: List.generate(
                50,
                    (index) => Positioned(
                  left: (index * 10) % MediaQuery.of(context).size.width,
                  top: (index * 20) % MediaQuery.of(context).size.height,
                  child: Container(
                    width: 2,
                    height: 15,
                    color: Colors.white.withOpacity(0.6),
                  ).animate(onComplete: (c) => c.repeat()).moveY(
                      begin: -20,
                      end: MediaQuery.of(context).size.height,
                      duration: 1000.ms,
                      curve: Curves.linear),
                ),
              ),
            ),
          ),

          // Music Player UI
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.music_note, size: 100, color: Colors.white),
                SizedBox(height: 20),
                Text(
                  "Listen to Relaxing Music",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                SizedBox(height: 20),
                isPlaying
                    ? ElevatedButton.icon(
                  onPressed: stopMusic,
                  icon: Icon(Icons.stop),
                  label: Text("Stop Music"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                )
                    : ElevatedButton.icon(
                  onPressed: playMusic,
                  icon: Icon(Icons.play_arrow),
                  label: Text("Play Music"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}