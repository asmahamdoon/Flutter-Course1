import 'package:flutter/material.dart';

class AboutUs extends StatelessWidget{
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("About"),
      backgroundColor: Colors.blue,),
      body: ListView(children: [
        Center(child: Text("About Us page",
        style: TextStyle(fontSize: 30),
        textAlign: TextAlign.center,),)
      ],),
    );
  }
}