import 'package:flutter/material.dart';

class Contact extends StatelessWidget{
  const Contact({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Contact"),
      backgroundColor: Colors.blue,),
      body: ListView(children: [
        Center(child: Text("Contact page",
        style: TextStyle(fontSize: 30),
        textAlign: TextAlign.center,),),


        Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        // margin: EdgeInsets.all(20),
        child: MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: (){
            Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
          },
          child: Text("Go to page home"),
        ),
      ),

      ],),
    );
  }
}