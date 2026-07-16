import 'package:flutter/material.dart';

class Homepage extends StatelessWidget{
  const Homepage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Title',
          style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pink,
        ),
      body: ListView(children: [
          Center(child: MaterialButton(
            textColor: Colors.white,
            color: Colors.red,
            child: Text("show Alert"),
            onPressed: (){

              showDialog( barrierDismissible: false,
                context: context, builder: (context){
                return AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40)
                  ),
                  backgroundColor: const Color.fromARGB(255, 223, 220, 220),
                  icon: Icon(Icons.warning),
                  iconColor: Colors.red,
                  title: Text("warning!.."),
                  content: Text("Are you sure ?"),
                  actions: [
                    TextButton(onPressed: (){ print("Ok");}, child: Text("OK")),
                    TextButton(onPressed: (){ Navigator.of(context).pop();}, child: Text("Cancel")),
                  ],
                );
              });

            }),
          )
        ],
        ),
    );
  }
}