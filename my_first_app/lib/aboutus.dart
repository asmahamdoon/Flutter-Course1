import 'package:flutter/material.dart';
import 'package:my_first_app/homepage.dart';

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
        textAlign: TextAlign.center,),),


        Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        // margin: EdgeInsets.all(20),
        child: MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: (){
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => Homepage()));
          },
          child: Text("Go to page About"),
        ),
      ),

      Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        // margin: EdgeInsets.all(20),
        child: MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: (){
            Navigator.of(context).pop();
          },
          child: Text("back"),
        ),
      )
      ],),
    );
  }
}