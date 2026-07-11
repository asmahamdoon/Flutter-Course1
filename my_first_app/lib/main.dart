import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("Floating Action Button Pressed");
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add),
              Text('Add'),
            ],
          ),
        ),
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              MaterialButton(
                color: Colors.red,
                textColor: Colors.white,
                minWidth: 200,
                height: 50,
                onLongPress: (){
                  print('Long press');
                },
                onPressed: (){
                  print("on press");
                },
                child: Text('MaterialButton'),
              ),
              SizedBox(height: 10),
              IconButton(onPressed: (){
                print("hello word !");
              }, icon: Icon(Icons.person)),
            ],
          ),
        ),
      ),
    );
  }}