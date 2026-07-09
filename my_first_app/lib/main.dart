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
        body: SingleChildScrollView( //Wrap
        scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Container(color: Colors.blue,
              width: 100, height: 100,),
              Container(color: Colors.red,
              width: 100, height: 100,),
              Container(color: Colors.yellow,
              width: 100 , height: 100,),
              Container(color: Colors.green,
              width: 100, height: 100,),
              Container(color: Colors.blue,
              width: 100, height: 100,),
              Container(color: Colors.red,
              width: 100, height: 100,),
              Container(color: Colors.yellow,
              width: 100 , height: 100,),
              Container(color: Colors.green,
              width: 100, height: 100,)
            ],
          ),
        ),
      ),
    );
  }}
