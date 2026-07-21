import 'package:flutter/material.dart';


class PageTwo extends StatefulWidget{
   const PageTwo({super.key});

   @override
   State<PageTwo> createState() => _PageTwoState();
  }

class _PageTwoState extends State<PageTwo> {

@override
  void initState() {
    print("Page Two initState");
    super.initState();
  } 


@override
  void dispose() {
    print("Page Two dispose");
    super.dispose();
  }
 

 @override
 Widget build(BuildContext context){
  return Scaffold(
        appBar: AppBar(title: Text('Page Two',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
        ),
        body: ListView(children: [
          MaterialButton(onPressed: (){
            Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
          }, child: Text("Go to Page home"),),

          MaterialButton(onPressed: (){
            Navigator.of(context).pushNamed("pageone");
          }, child: Text("Go to Page One"),),
        ],)
    ); 
 }}
