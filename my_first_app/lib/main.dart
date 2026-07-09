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
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          child: Column(
            children: [
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAz1B1t0RtmTlKJC5fSlOkFrX0MquVzeYJWEjLOMHfAg&s=10',
              fit: BoxFit.fill,),
              Image.asset('image/reesha.PNG',
              fit: BoxFit.cover,
              width: 200,
              height: 500,
              ),
            ],
          ),
        ),
      ),
    );
  }}