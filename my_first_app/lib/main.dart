import 'package:flutter/material.dart';
import 'package:my_first_app/aboutus.dart';
import 'package:my_first_app/contact.dart';
import 'package:my_first_app/homepage.dart';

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
      home: Homepage(),
      routes: {
        "home" : (context) => Homepage(),
        "about" : (context) => AboutUs(),
        "contact" : (context) => Contact(),
        // "home" : (context) => Homepage(),
      },
    ); 
 }}