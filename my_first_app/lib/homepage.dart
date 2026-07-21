import 'package:flutter/material.dart';
import 'package:my_first_app/customsearch.dart';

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
          IconButton(onPressed: (){
            showSearch(context: context, delegate: CustomSearch());
          }, icon: Icon(Icons.search))
        ],
        ),
        body: ListView(children: [],)
    ); 
 }}

 