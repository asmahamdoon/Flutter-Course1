import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            Container(
          // height: 300,
          child: Icon(
            Icons.star_border,
            size: 100,
            color: Colors.blue,
          ),
        ),

        Container(
          // height: 300,
          child: IconButton(
            icon: Icon(
              Icons.home,
              size: 100,
              color: Colors.blue,
            ),
            onPressed: () {
              print('Icon button pressed');
            },
          ),
        ),
         ],
        ),
      ),
    );
  }}