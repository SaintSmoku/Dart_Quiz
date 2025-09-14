import 'package:flutter/material.dart';
import './question.dart';

var questions = [
  "Tanii durtai ungu yu ve ?",
  "Tanii durtai amitan yu ve ? ",
  "Ta heden nastai ve ?",
];

void main() {
  runApp(MyApp());
}

// ignore: must_be_immutable
class MyApp extends StatefulWidget {
  // String data = "Hello Dart !!!";

  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var _questionIndex = 0;

  void _questionAnswer() {
    // print("Answered");
    setState(() {
      _questionIndex = _questionIndex + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Quiz App"),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white70,
        ),
        body: Column(
          children: [
            Questions(questions.elementAt(_questionIndex)),

            // Buttons
            ElevatedButton(
              onPressed: _questionAnswer,
              child: Questions("Hariult-1"),
            ),
            ElevatedButton(
              onPressed: () => {
                // Widget Text("hg")
              },
              child: Questions("Hariult 2"),
            ),
            ElevatedButton(
              onPressed: () => print("Hariult-3"),
              child: Questions("Hariult 3"),
            ),
          ],
        ),
      ),
    );
  }
}
