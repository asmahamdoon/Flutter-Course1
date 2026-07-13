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
  bool status1 = false;
  bool status2 = true;
 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              Switch(
                activeColor: Colors.blue,
                value: status1, onChanged: (val){
                setState(() {
                  status1 = val;
                });
              }),
              SizedBox(height: 10),
              SwitchListTile(
                title: Text("status"),
                value: status2, onChanged: (val){
                setState(() {
                  status2 = val;
                });
              })                      
            ],
          ),
        ),
      ),
    ); 
 }
} 