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
              CustomListTile(name: "asma", email: "asma@gmail.com", date: "2023-8-6"),
              CustomListTile(name: "safa", email: "safa@gmail.com", date: "2023-8-6"),
            ],
          ),
        ),
      ),
    ); 
 }}

 class CustomListTile extends StatelessWidget{
  final String name;
  final String email;
  final String date;

  const CustomListTile({super.key, required this.name, required this.email, required this.date});
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text("$name"),
        subtitle: Text("$email"),
        trailing: Text("$date"),
      ),
    );
  }
 }