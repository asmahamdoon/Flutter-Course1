import 'package:flutter/material.dart';
void main() {
  runApp( const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Title'),
          backgroundColor: Colors.blue,
        ),
        body: Container(
          // height: 300,
          child: ListView(
            children: [
              Card( color: Colors.blue,
                child: ListTile( 
                  // hoverColor: Colors.red,
                isThreeLine: true,
                leading: Icon(Icons.account_circle),
                title: Text('Title 1'),
                subtitle: Text('Subtitle 1'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),),
               Card(child: ListTile(
                onTap: () {
                  print('Tapped on ListTile 1');
                },
                leading: Icon(Icons.account_circle),
                title: Text('Title 1'),
                subtitle: Text('Subtitle 1'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),),
            ]
           
              )
        ),
      ),
    );
  }}
