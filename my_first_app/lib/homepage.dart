import 'package:flutter/material.dart';

class Homepage extends StatefulWidget{
   const Homepage({super.key});

   @override
   State<Homepage> createState() => _HomepageState();
  }

class _HomepageState extends State<Homepage> {

 @override
 Widget build(BuildContext context){
  return Scaffold(
        appBar: AppBar(title: Text('Title',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,

        actions: [
          PopupMenuButton(
            onSelected: (val){
              print(val);
            },
            onOpened: (){
              print("open");
            },
            onCanceled: (){
              print("cancel");
            },
            itemBuilder: (context) =>[
            PopupMenuItem(child: Text("one"), value: 'value one',
            onTap: (){print("one");},),
            PopupMenuItem(child: Text("two"), value: 'value two',
            onTap: (){print("two");}),
          ])
        ],
        ),
        body: ListView(children: [],)
    ); 
 }}
