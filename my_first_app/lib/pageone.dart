import 'package:flutter/material.dart';


class PageOne extends StatefulWidget{
   const PageOne({super.key});

   @override
   State<PageOne> createState() => _PageOneState();
  }

class _PageOneState extends State<PageOne> {
  
@override
  void initState() {
    print("Page One initState");
    super.initState();
  } 

@override
  void dispose() {
    print("Page One dispose");
    super.dispose();
  }

 @override
 Widget build(BuildContext context){
  return Scaffold(
        appBar: AppBar(title: Text('Page One',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
        ),
        body: ListView(children: [
          MaterialButton(onPressed: (){
            Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
          }, child: Text("Go to Page home"),),

          MaterialButton(onPressed: (){
            Navigator.of(context).pushNamed("pagetwo");
          }, child: Text("Go to Page Two"),),
        ],)
    ); 
 }}