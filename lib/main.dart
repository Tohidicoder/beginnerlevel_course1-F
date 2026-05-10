import 'package:flutter/material.dart';
import 'package:beginnerlevel_course1/firstclass.dart';
import 'package:beginnerlevel_course1/secondclass.dart';
import 'package:beginnerlevel_course1/thirdclass.dart';
import 'package:beginnerlevel_course1/fourthclass.dart';
import 'package:beginnerlevel_course1/fifthclass.dart';
import 'package:beginnerlevel_course1/sixthclass.dart';
import 'package:beginnerlevel_course1/seventhclass.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Beginner Level Course',
      home: FirstFile(),
    ),
  );
}

class FirstFile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Beginner Level Course')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔵 Button 1
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => FirstClass()),
                );
              },
              child: Text('First Example on Flutter'),
            ),

            SizedBox(height: 20),

            // 🟢 Button 2
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TestEx1()),
                );
              },
              child: Text('Text Example in Flutter'),
            ),

            SizedBox(height: 20),

            // 🟡 FutureBuilder Example
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LFutureBuilder()),
                );
              },
              child: Text('Future Builder Example'),
            ),

            SizedBox(height: 20),

            // 🔴 Buttons Demo Page
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ButtonPageEx1()),
                );
              },
              child: Text('Button Example'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TilePageEx1()),
                );
              },
              child: Text('Tile Page Example'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => InputScreenPageEx1()),
                );
              },
              child: Text('Input Screen Example'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LDraggable()),
                );
              },
              child: Text('Draggable Example'),
            ),
          ],
        ),
      ),
    );
  }
}
