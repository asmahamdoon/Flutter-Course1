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
  TextEditingController username = TextEditingController();
   String? notes;
 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              TextField(
                controller: username,

                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  hintText: "username",
                  suffixIcon: Icon(Icons.person) 
                ),
              ),
              SizedBox(height: 10,),

              TextField(
                decoration: InputDecoration(
                  label: Icon(Icons.person),
                  fillColor: Colors.grey,
                  filled: true,
                ),
              ),
              SizedBox(height: 10,),

              TextField(
                maxLength: 9,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  icon: Icon(Icons.phone),

                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(40)
                  )
                ),
              ),
              SizedBox(height: 10,),

              TextField(
                minLines: 1, maxLines: 3,
                decoration: InputDecoration(
                  labelText: "notes"
                ),
                onChanged: (val){
                  setState(() {
                    notes = val;
                  });
                },
              ),
              SizedBox(height: 10,),
              Text("$notes")
              
            ],
          )
        ),
      ),
    ); 
 }}