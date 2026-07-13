import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());}


class MyApp extends StatefulWidget{
   const MyApp({super.key});

   @override
   State<MyApp> createState() => _MyAppState();
  }
 class _MyAppState extends State<MyApp> {
  String? country;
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
              Text("choose Your Country", style: TextStyle(fontSize: 20),),

              RadioListTile(
                activeColor: Colors.blue,
                title: Text("yemen"),
                value: "yemen", 
                groupValue: country, 
                onChanged: (val){
                  setState(() {
                    country = val;
                  });
                }),
              RadioListTile(
                title: Text("syria"),
                value: "syria", 
                groupValue: country, 
                onChanged: (val){
                  setState(() {
                    country = val;
                  });
                }), 
              RadioListTile(
                title: Text("Egypt"),
                value: "Egypt", 
                groupValue: country, 
                onChanged: (val){
                  setState(() {
                    country = val;
                  });
                }),                                   
            ],
          ),
        ),
      ),
    ); 
 }
} 
