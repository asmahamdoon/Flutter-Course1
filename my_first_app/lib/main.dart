import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Text('Hello, World!', style: TextStyle(
          color: Colors.blue, 
          fontSize: 20.2,
          fontWeight: FontWeight.bold,
          backgroundColor: Color.fromARGB(255, 158, 224, 161)
        ))
      ),
    );
  }}