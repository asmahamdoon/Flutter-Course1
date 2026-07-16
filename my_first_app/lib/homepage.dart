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
            scaffoldkey.currentState!.showBottomSheet((context) => Container(
              padding: EdgeInsets.all(10),
              height: 100,
              width: 1000,
              color: Colors.blue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("Choose Image", style: TextStyle(fontSize: 20),),
                SizedBox(height: 5),
                Text("from Gallery", style: TextStyle(fontSize: 16, color: Colors.white)),
                Text("from Camera", style: TextStyle(fontSize: 16, color: Colors.white),),
              ],),
             ));
          },
          child: Text("show"),
        ),)
        ],)
    ); 
 }}



//  ListView(children: [
//           Center(child: MaterialButton(
//           color: Colors.red,
//           textColor: Colors.white,
//           onPressed: (){
//             scaffoldkey.currentState!.showBottomSheet((context) => Container(
//               height: 100,
//               width: 1000,
//               color: Colors.red,));
//           },
//           child: Text("show"),
//         ),)
//         ],)