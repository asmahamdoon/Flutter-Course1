import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget{
   const MyApp({super.key});

   @override
   State<MyApp> createState() => _MyAppState();
  }

class _MyAppState extends State<MyApp> {
   List titlename = [
    "Page 1",
    "Page 2",
    "Page 3",
    "Page 4",
    "Page 5",
   ];

 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,

        ),
        body: Container(padding: EdgeInsets.all(10.0),
        child: Column(
          children: [
            Container(height: 300,
            child: PageView.builder(
              itemCount: titlename.length,
              itemBuilder: (context, i){
                return Text(titlename[i]);
              },
            ),)
          ],
        ),
          
        ),
      ),
    ); 
 }}



// class _MyAppState extends State<MyApp> {

//  @override
//  Widget build(BuildContext context){
//   return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text('Title',
//           style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.pink,

//         ),
//         body: Container(padding: EdgeInsets.all(10.0),
//         child: Column(
//           children: [
//             Container(height: 300,
//             child: PageView(
//               children: [
//                 Text("page 1"),
//                 Text("page 2"),
//                 Text("page 3"),
//                 Text("page 4"),

//               ],
//             ),)
//           ],
//         ),
          
//         ),
//       ),
//     ); 
//  }}