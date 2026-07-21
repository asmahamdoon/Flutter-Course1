import 'package:flutter/material.dart';

class CustomSearch extends SearchDelegate{

 List username = [
  "asma", "safa", "fatema", "muna",
 ];

List? filterList;

  @override
  List<Widget>? buildActions(BuildContext context) {
     return [
      IconButton(onPressed: (){
        query = "";
      }, icon: Icon(Icons.close))
     ];
  }
 
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(onPressed: (){
      close(context, null);
    }, icon: Icon(Icons.arrow_back));
  }
 
  @override
  Widget buildResults(BuildContext context) {
    return Text("$query");
  }
 
  @override
  Widget buildSuggestions(BuildContext context) {
    if (query == ""){
      return ListView.builder(
      itemCount: username.length,
      itemBuilder: (context, i) {
        return InkWell(
          onTap: (){
            showResults(context);
          },
          child: Card(child: Padding(padding: EdgeInsets.all(18),
        child: Text("${username[i]}", style: TextStyle(fontSize: 16),),),),
        );
      },
    );
    }else{
      filterList = username.where((element) => element.startsWith(query)).toList();
      return ListView.builder(
      itemCount: filterList!.length,
      itemBuilder: (context, i) {
        return InkWell(
          onTap: (){
            showResults(context);
          },
          child: Card(child: Padding(padding: EdgeInsets.all(18),
        child: Text("${filterList![i]}", style: TextStyle(fontSize: 16),),),),
        );
      },
    );
    }
  }
 }