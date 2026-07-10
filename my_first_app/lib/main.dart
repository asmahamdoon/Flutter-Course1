import 'package:flutter/material.dart';
void main() {
  runApp( MyApp());
}
class MyApp extends StatelessWidget {
   MyApp({super.key});
  List employeee = [
    'Employee 1',
    'Employee 2',
    'Employee 3',
    'Employee 4',
    'Employee 5',
    'Employee 6',
    'Employee 7',
    'Employee 8',
    'Employee 9',
    'Employee 10'
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          height: 300,
          child: ListView.builder(
            itemCount: employeee.length,
            itemBuilder: (context, i) {
              return Container(
                height: 100,
                color: const Color.fromARGB(255, 247, 204, 15),
                  child: Text(employeee[i],
                  textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
              );
            }
              
            
          ),
        ),
      ),
    );
  }}
