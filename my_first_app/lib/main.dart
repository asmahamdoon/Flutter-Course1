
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
   int selectedindex = 0;

   List<Widget> listwidget = [
    Text("Page Home", style: TextStyle(fontSize: 30),),
    Text("Page Settings", style: TextStyle(fontSize: 30),)
   ];
 @override
 Widget build(BuildContext context){
  return MaterialApp(
      home: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          onTap: (val){
            setState(() {
              selectedindex = val;
            });
          },
          currentIndex: selectedindex,
          backgroundColor: Colors.red,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 20,
          unselectedFontSize: 14,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "settings")
          ],
          ),
        appBar: AppBar(title: Text('Title',
         style: TextStyle(color: Colors.white),),    
         backgroundColor: Colors.blue,      
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          child: listwidget.elementAt(selectedindex),
        ),
      ),
    ); 
 }}