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

  GlobalKey<FormState> formstate = GlobalKey();

 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('validator'),
          backgroundColor: Colors.blue,
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          child: Form( key: formstate,
          child: Column(
            children: [
              TextFormField(
                validator: (value){
                  if(value!.isEmpty){
                    return "الحقل فارغ";
                  }
                  if(value.length > 9){
                    return "لا يمكن ان يكون الرقم اكبر من 9";
                  }
                },
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.blue,
                textColor: Colors.white,
                onPressed: (){
                  if(formstate.currentState!.validate()){
                    print("valid");
                  }else{
                    print("not valid");
                  }
                },
              child: Text("vaild"),)
            ],
          ),
          )
        ),
      ),
    ); 
 }}

//===========================================

// class MyApp extends StatefulWidget{
//    const MyApp({super.key});

//    @override
//    State<MyApp> createState() => _MyAppState();
//   }
//  class _MyAppState extends State<MyApp> {

//   GlobalKey<FormState> formstate = GlobalKey();
//   String? username;

//  @override
//  Widget build(BuildContext context){
//   return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text('autovalidate'),
//           backgroundColor: Colors.blue,
//         ),
//         body: Container(padding: EdgeInsets.all(10.0),
//           child: Form( key: formstate,
//            autovalidateMode: AutovalidateMode.always,
//           child: Column(
//             children: [
//               TextFormField(
//                 decoration: InputDecoration(labelText: "username"),
//                 textAlign: TextAlign.center,
//                 onSaved: (val){
//                       username = val;
//                 },
//                 validator: (value){
//                   if(value!.isEmpty){
//                     return "الحقل فارغ";
//                   }
//                   if(value.length > 9){
//                     return "لا يمكن ان يكون الرقم اكبر من 9";
//                   }
//                 },
//               ),
//               SizedBox(height: 10,),
//               TextFormField(
//                 obscureText: true,
//                 decoration: InputDecoration(labelText: "password"),
                
//                 validator: (value){
//                   if(value!.isEmpty){
//                     return "الحقل فارغ";
//                   }
//                   if(value.length > 9){
//                     return "لا يمكن ان يكون الرقم اكبر من 9";
//                   }
//                 },
//               ),
//               SizedBox(height: 10,),
//             ],
//           ),
//           )
//         ),
//       ),
//     ); 
//  }}

 //=================================

//  class _MyAppState extends State<MyApp> {

//   GlobalKey<FormState> formstate = GlobalKey();
//   String? username;

//  @override
//  Widget build(BuildContext context){
//   return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text('onSaved'),
//           backgroundColor: Colors.blue,
//         ),
//         body: Container(padding: EdgeInsets.all(10.0),
//           child: Form( key: formstate,
//           child: Column(
//             children: [
//               TextFormField(
//                 decoration: InputDecoration(labelText: "username"),
//                 onSaved: (val){
//                       username = val;
//                 },
//                 validator: (value){
//                   if(value!.isEmpty){
//                     return "الحقل فارغ";
//                   }
//                   if(value.length > 9){
//                     return "لا يمكن ان يكون الرقم اكبر من 9";
//                   }
//                 },
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.blue,
//                 textColor: Colors.white,
//                 onPressed: (){
//                   if(formstate.currentState!.validate()){
//                     formstate.currentState!.save();
//                     print("valid");
//                     print(username);
//                   }else{
//                     print("not valid");
//                   }
//                 },
//               child: Text("vaild"),),     
//             ],
//           ),
//           )
//         ),
//       ),
//     ); 
//  }}

 //==================================

