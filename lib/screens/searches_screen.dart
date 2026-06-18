import 'package:flutter/material.dart';

class SearchesScreen extends StatefulWidget {
  const SearchesScreen({super.key});

  @override
  State<SearchesScreen> createState() => _SearchesScreenState();
}


class _SearchesScreenState extends State<SearchesScreen> {
  
  final Map<String, dynamic> lists = {
    "rishi" : {
      "repo" : 23,
      "name" : "rishi"
    }
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SearchesScreen"),),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: lists.length,
          itemBuilder: (context, index){
            return ListTile(
              leading: CircleAvatar(
                child: Icon(Icons.person),
              ),
              tileColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
              ),
              title: Text("Username : ${lists.keys.toList()[index]}"),
              subtitle: Text("Name : ${lists[lists.keys.toList()[index]]["name"]}"),
        
            );
        }),
      ),
    );
  }
}