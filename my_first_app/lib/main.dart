import 'dart:ffi';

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
        appBar: AppBar(title: Text('Title', style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.pink,
        ),
        drawer: Drawer(
          child: Container(
            padding: EdgeInsets.all(15.0),
            child: ListView(
              children: [
                Container( color: const Color.fromARGB(255, 140, 202, 252),
                  child: Row(
                  children:[
                  Container( width: 60, height: 60,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.network('https://plus.unsplash.com/premium_photo-1664474619075-644dd191935f?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aW1hZ2V8ZW58MHx8MHx8fDA%3D',
                    fit: BoxFit.cover,)
                  )),
                  Expanded(
                    child: ListTile(
                    title: Text('User Name'),
                    subtitle: Text('user@example.com'),
                  ))
                ])),

                ListTile(
                  title: Text('Home'),
                  leading: Icon(Icons.home), 
                  onTap: (){}),

                  ListTile(
                  title: Text('Settings'),
                  leading: Icon(Icons.settings), 
                  onTap: (){}),

                  ListTile(
                  title: Text('account'),
                  leading: Icon(Icons.account_balance_rounded), 
                  onTap: (){}),

                  ListTile(
                  title: Text('order'),
                  leading: Icon(Icons.check_box), 
                  onTap: (){}),

                  ListTile(
                  title: Text('about Us'),
                  leading: Icon(Icons.help), 
                  onTap: (){}),

                  ListTile(
                  title: Text('contact Us'),
                  leading: Icon(Icons.phone_android_outlined), 
                  onTap: (){}),

                  ListTile(
                  title: Text('Sign Out'),
                  leading: Icon(Icons.exit_to_app), 
                  onTap: (){}),
              ] 
            )
          ),
        ),
        body: Container(padding: EdgeInsets.all(10.0),
          
        ),
      ),
    ); 
 }}

 /*
drawer: Drawer(
          child: ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text('User Name'),
                accountEmail: Text('user@example.com'),
              ),
            ],
          ),
        ),
 */