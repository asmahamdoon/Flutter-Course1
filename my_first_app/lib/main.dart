import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(length: 3, initialIndex: 1,
      child: Scaffold(
        appBar: AppBar(title: Text('Title'), backgroundColor: Colors.blue,
        bottom: TabBar(
          indicatorColor: const Color.fromARGB(255, 2, 19, 179),
          indicatorWeight: 10,
          labelColor: Colors.red,
          labelStyle: TextStyle(fontSize: 20),
          unselectedLabelColor: const Color.fromARGB(255, 43, 42, 42),
          unselectedLabelStyle: TextStyle(fontSize: 10),
          tabs: [
          Tab(
            icon: Icon(Icons.laptop),
            text: "Laptop",
            iconMargin: EdgeInsets.all(5),
          ),
          Tab(
            icon: Icon(Icons.mobile_friendly),
            text: "Mobile",
            iconMargin: EdgeInsets.all(5),
          ),
          Tab(
            icon: Icon(Icons.desktop_mac_rounded),
            text: "Pc",
            iconMargin: EdgeInsets.all(5),
          ),
        ],),
        ),
        body: Container(
          padding: EdgeInsets.all(10),
            child: TabBarView(
              children: [
                Text("Labtop Page"),
                Text("Mobile Page"),
                Text("Pc Page"),
              ],            
          ),
        ),
      ),)
    );
  }}