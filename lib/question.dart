import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Questions extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final questionText;

  const Questions(this.questionText, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(questionText);
  }
}
