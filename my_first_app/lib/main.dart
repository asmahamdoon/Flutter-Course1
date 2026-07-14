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

  GlobalKey<FormState> formstate = GlobalKey();

 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title', style: TextStyle(color: Colors.white),),
          // centerTitle: true,
          backgroundColor: Colors.pink,
          leading: Icon(Icons.home, color: Colors.white,),
          elevation: 20,
          shadowColor: Colors.pink,
          actions: [
            IconButton(onPressed: (){}, icon: Icon(Icons.menu)),
            IconButton(onPressed: (){}, icon: Icon(Icons.phone)),
            IconButton(onPressed: (){}, icon: Icon(Icons.percent)),
            IconButton(onPressed: (){}, icon: Icon(Icons.person)),
          ],
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          
        ),
      ),
    ); 
 }}