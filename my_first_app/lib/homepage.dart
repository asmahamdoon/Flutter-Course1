import 'package:flutter/material.dart';


class Homepage extends StatefulWidget{
   const Homepage({super.key});

   @override
   State<Homepage> createState() => _HomepageState();
  }

class _HomepageState extends State<Homepage> {
  List username = [
    {"name": "asma", "age": 22},
    {"name": "safa", "age": 23},
    {"name": "fatema", "age": 32},
    {"name": "muna", "age": 19},
  ];
 @override
 Widget build(BuildContext context){
  return Scaffold(
        appBar: AppBar(title: Text('Title',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
        ),
        body: ListView(children: [
          
          ...List.generate(username.length, (index) => Text(username[index]["name"]+"  "+"${username[index]["age"]}")),

          ...List.generate(100, (i) => Text("${i}", style: TextStyle(fontSize: 20),))
        ],)
    ); 
 }}