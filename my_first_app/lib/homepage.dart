import 'package:flutter/material.dart';
import 'package:my_first_app/aboutus.dart';

class Homepage extends StatelessWidget{
  const Homepage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("Home"),
      backgroundColor: Colors.blue,),
      body: ListView(children: [
        Center(child: Text("Home page",
        style: TextStyle(fontSize: 30),
        textAlign: TextAlign.center,),),

      Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        // margin: EdgeInsets.all(20),
        child: MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => AboutUs()));
          },
          child: Text("Go to page About with push"),
        ),
      ),


      Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        // margin: EdgeInsets.all(20),
        child: MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: (){
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => AboutUs()));
          },
          child: Text("Go to page About with pushReplacement"),
        ),
      )
      ],),
    );
  }
}