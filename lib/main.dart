import 'package:flutter/material.dart';
import 'easy_learn_academy.dart';

void main() {
  runApp(const Task6());
}

class Task6 extends StatelessWidget {
  const Task6({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        extendBodyBehindAppBar: false,
        body: EasyLearnAcademy(),
      ),
    );
  }
}

     