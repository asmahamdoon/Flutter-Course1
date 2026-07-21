import 'package:flutter/material.dart';

class Homepage extends StatefulWidget{
   const Homepage({super.key});

   @override
   State<Homepage> createState() => _HomepageState();
  }

class _HomepageState extends State<Homepage> {
   late ScrollController scrollController;

@override
  void initState(){
    scrollController = ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

 @override
 Widget build(BuildContext context){
  return Scaffold(
        appBar: AppBar(title: Text('Title',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
        ),
        body: ListView(
          controller: scrollController,
          children: [
            MaterialButton(onPressed: (){
              scrollController.animateTo(9433, 
              duration: Duration(seconds: 5), curve: Curves.ease);
            },
            child: Text("jumb to bottom"),),
          // --------------  
          ...List.generate(100, 
          (index) => Container(
            alignment: Alignment.center,
            height: 100,
            child: Text("${index}", style: TextStyle(fontSize: 25),),
            color: index.isEven ? Colors.red : Colors.green),
          ),
          //----------------
          MaterialButton(onPressed: (){
              scrollController.animateTo(0, 
              duration: Duration(seconds: 5), curve: Curves.ease);
            },
            child: Text("jumb to top"),),
        ],)
    ); 
 }}
 