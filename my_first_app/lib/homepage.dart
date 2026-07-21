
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
        ),
        body: ListView(children: [
          MaterialButton(onPressed: (){
            Navigator.of(context).pushNamed("pageone");
          }, child: Text("Go to Page One"),),

          MaterialButton(onPressed: (){
            Navigator.of(context).pushNamed("pagetwo");
          }, child: Text("Go to Page Tow"),),
        ],)
    ); 
 }}