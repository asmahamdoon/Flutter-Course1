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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(color:  Colors.red,
            width: 1000, height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(color:  Colors.blue,
                width: 50, height: 50,),
                Container(color:   Colors.blueGrey,
                width: 50, height: 50,),
                Container(color:  Colors.blue,
                width: 50, height: 50,),
                Container(color:   Colors.blueGrey,
                width: 50, height: 50,)
              ],
            ),),

            Container(color: Colors.amberAccent,
            width: 1000, height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(color:  Colors.blue,
                width: 50, height: 50,),
                Container(color:   Colors.blueGrey,
                width: 50, height: 50,),
                Container(color:  Colors.blue,
                width: 50, height: 50,),
                Container(color:   Colors.blueGrey,
                width: 50, height: 50,)
              ],
            ),),
          ],
        ),
      ),
    );
  }}

  /*
Text('Hello, World!', style: TextStyle(
          color: Colors.blue, 
          fontSize: 20.2,
          fontWeight: FontWeight.bold,
          backgroundColor: Color.fromARGB(255, 158, 224, 161)
        ))
  */