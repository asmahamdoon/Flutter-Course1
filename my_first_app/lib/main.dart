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
        body: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.all(Radius.circular(400)),
            border: Border.all(color: Colors.black, width: 10),
            boxShadow: [
              BoxShadow(
              color: Colors.blue,
              blurRadius: 20,
              offset: Offset(10, 10),
              spreadRadius: 10
            ),
            BoxShadow(
              color: Colors.green,
              blurRadius: 20,
              offset: Offset(10, -10),
              spreadRadius: 10
            )]
          ),
          width: 300,
          height: 300,
          alignment: Alignment.center,
          // color: Colors.red,
          margin: EdgeInsets.all(10),
          padding: EdgeInsets.all(20),

          child: Text('Hello, World!', style: TextStyle(
          color: Colors.white, 
          fontSize: 20.2,
          fontWeight: FontWeight.bold,
          // backgroundColor: Color.fromARGB(255, 158, 224, 161)
        )))
      ),
    );
  }}