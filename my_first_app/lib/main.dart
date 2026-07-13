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
   bool football = false;
   bool basketball = false;
   bool tennis = false;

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
              Text("choose Your favorite hoppies", style: TextStyle(fontSize: 20),),

              CheckboxListTile(
                activeColor: Colors.blue,
                title: Text("Football"),
                value: football, 
                onChanged: (val){
                  setState(() {
                    football = val!;
                  });
                }),

                CheckboxListTile(
                title: Text("Basketball"),
                value: basketball, 
                onChanged: (val){
                  setState(() {
                    basketball = val!;
                  });
                }),

                CheckboxListTile(
                title: Text("Tennis"),
                value: tennis, 
                onChanged: (val){
                  setState(() {
                    tennis = val!;
                  });
                })
                                                 
            ],
          ),
        ),
      ),
    ); 
 }
} 
