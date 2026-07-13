import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget{
   const MyApp({super.key});

   @override
   State<MyApp> createState() => _MyAppState();
  }
 class _MyAppState extends State<MyApp> {
   
 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Container(width: 300, height: 300, color: Colors.red,),
              Container(width: 200, height: 200, color: Colors.green,),
              Container(width: 100, height: 100, color: Colors.blue,),
              Positioned(
                right: 0,  top: 0,
                child: Text("hello word!")),
              Positioned(
                bottom: 0, left: 20, right: 20,
                child: Container(width: 50, height: 50, color: Colors.yellow,))
                  
            ],
          ),
        ),
      ),
    ); 
 }
} 
