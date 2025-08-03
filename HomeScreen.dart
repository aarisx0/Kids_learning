import 'package:autism/Music.dart';
import 'package:autism/alphabets.dart';
import 'package:autism/animals.dart';
import 'package:autism/askthings.dart';
import 'package:autism/fruits.dart';
import 'package:autism/goodbad.dart';
import 'package:autism/math.dart';
import 'package:autism/numbers.dart';
import 'package:autism/paint.dart';
import 'package:autism/shapematching.dart';
import 'package:autism/story.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(ShineWay());
}

class ShineWay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home_Screen(),
    );
  }
}

class Home_Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen'), backgroundColor: Colors.red.shade100),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            buildHomeButton(context, 'images/Learning_Icon.jpeg', 'Learning', ScreenOne()),
            SizedBox(height: 20),
            buildHomeButton(context, 'images/Therapy_Icon.jpeg', 'Therapy', ScreenTwo()),
            SizedBox(height: 20),
            buildHomeButton(context, 'images/Game_Icon.jpeg', 'Games', ScreenThree()),
          ],
        ),
      ),
    );
  }

  Widget buildHomeButton(BuildContext context, String imagePath, String title, Widget nextPage) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => nextPage),
      );
    },
    child: Container(
      width: 300, // Set a fixed width
      height: 300, // Set a fixed height for better proportions
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blue.shade100,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 5,
            offset: Offset(2, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Image.asset(imagePath, width: 250, height: 250, fit: BoxFit.contain),
          ),
          SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    ),
  );
  }}


class ScreenOne extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Learning'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // First Row - 3 Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildGridImage(context, 'images/good_touch.jpeg', 'Good Touch and\n    Bad Touch', GoodBadTouchApp()),
                SizedBox(width: 20),
                buildGridImage(context, 'images/Alphabets_Icon.jpeg', 'Alphabets', AlphabetGameApp()),
                SizedBox(width: 20),
                buildGridImage(context, 'images/Fruits_Icon.jpeg', 'Fruits', FruitGameApp()),
              ],
            ),
            SizedBox(height: 20), // Space between rows
            // Second Row - 2 Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildGridImage(context, 'images/Numbers_Icon.jpeg', 'Numbers', NumberGameApp()),
                SizedBox(width: 20),
                buildGridImage(context, 'images/Ask_Icon.png', 'Ask Things', AskThingsApp()),
              ],
            ),
            SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: Size(150, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGridImage(BuildContext context, String imagePath, String label, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Column(
        children: [
          Container(
            width: 230,
            height: 230,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5)],
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}


class ScreenThree extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Games'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 400, // ✅ Increased height to fit larger buttons
              width: 1200,  // ✅ Increased width to allow more spacing
              child: GridView.count(
                crossAxisCount: 3, // ✅ 3 buttons in one row
                crossAxisSpacing: 100, // ✅ Added more space between buttons
                mainAxisSpacing: 20,
                childAspectRatio: 1, // ✅ Keeps square proportion
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  buildGridImage(context, 'images/Math_Icon.jpeg', 'Fun Math', Math()),
                  buildGridImage(context, 'images/Paint_Icon.jpeg', 'Paint', PaintApp()),
                  buildGridImage(context, 'images/Shape_Matching.jpeg', 'Shape Matching', ShapeMatchingApp()),
                ],
              ),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: Size(150, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGridImage(BuildContext context, String imagePath, String title, Widget nextPage) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => nextPage),
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(imagePath, fit: BoxFit.fill,),
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}


class ScreenTwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Therapy'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 400, // ✅ Increased height to fit larger buttons
              width: 1200,  // ✅ Increased width to allow more spacing
              child: GridView.count(
                crossAxisCount: 3, // ✅ 3 buttons in one row
                crossAxisSpacing: 100, // ✅ Added more space between buttons
                mainAxisSpacing: 20,
                childAspectRatio: 1, // ✅ Keeps square proportion
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  buildGridImage(context, 'images/Animals_Icon.jpeg', 'Animals Name', AnimalGameApp()),
                  buildGridImage(context, 'images/Story_Icon.png', 'Story', VideoApp()),
                  buildGridImage(context, 'images/Music_Therapy.jpeg', 'Music Therapy', RelaxingMusicApp()),
                ],
              ),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: Size(150, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGridImage(BuildContext context, String imagePath, String title, Widget nextPage) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => nextPage),
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(imagePath, fit: BoxFit.cover,),
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
