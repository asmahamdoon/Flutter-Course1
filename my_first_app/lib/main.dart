import 'package:flutter/material.dart';
import 'package:my_first_app/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // قمنا بفصل الشاشة الرئيسية هنا
      home: Homepage(), 
    );
  }
}









// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }
// class MyApp extends StatefulWidget{
//    const MyApp({super.key});
//    @override
//    State<MyApp> createState() => _MyAppState();
//   }

// class _MyAppState extends State<MyApp> {

//  @override
//  Widget build(BuildContext context){
//   return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text('Title',
//           style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.pink,

//         ),
//         body: ListView(children: [
//           Center(child: MaterialButton(
//             textColor: Colors.white,
//             color: Colors.red,
//             child: Text("show Alert"),
//             onPressed: (){

//               showDialog(context: context, builder: (context){
//                 return AlertDialog(
//                   backgroundColor: Colors.grey,
//                   icon: Icon(Icons.warning),
//                   title: Text("..!warning"),
//                   content: Text("Are you sure ?"),
//                   actions: [
//                     TextButton(onPressed: (){ print("Ok");}, child: Text("OK")),
//                     TextButton(onPressed: (){ Navigator.of(context).pop();}, child: Text("Cancel")),
//                   ],
//                 );
//               });

//             }),
//           )
//         ],
//         ),
//       ),
//     ); 
//  }}