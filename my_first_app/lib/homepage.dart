
import 'package:flutter/material.dart';


class Homepage extends StatefulWidget{
   const Homepage({super.key});

   @override
   State<Homepage> createState() => _HomepageState();
  }

class _HomepageState extends State<Homepage> {
   GlobalKey<ScaffoldState> scaffoldkey = GlobalKey();

 @override
 Widget build(BuildContext context){
  return Scaffold( key: scaffoldkey,
        appBar: AppBar(title: Text('Title',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
        ),
        body: ListView(children: [
          Center(child: MaterialButton(
          color: Colors.red,
          textColor: Colors.white,
          onPressed: (){
            ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(
              // action: SnackBarAction(label: "OK", onPressed: (){}),
              duration: Duration(seconds: 3),
              content: Text('تم النسخ بنجاح')));
                 },
          child: Text("copy"),
        ),)
        ],)
    ); 
 }}