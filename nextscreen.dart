import 'package:flutter/material.dart';

class NextScreen extends StatelessWidget {
  final int screenNumber;
  const NextScreen({super.key, required this.screenNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Screen $screenNumber")),
      body: Center(
        child: screenNumber == 1
            ? Image.asset(
                "images/Game_Icon.jpeg", // Image for Screen 1
                width: 200, 
                height: 200, 
                fit: BoxFit.cover,
              )
            : Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(3, 5),
                    ),
                  ],
                ),
                child: Text(
                  "Welcome to Screen $screenNumber!",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
      ),
    );
  }
}
