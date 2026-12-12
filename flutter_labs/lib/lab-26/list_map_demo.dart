import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:flutter_labs/lab-26/models/Student.dart';

class ListMapDemo extends StatefulWidget {
  const ListMapDemo({super.key});

  @override
  State<ListMapDemo> createState() => _ListMapDemoState();
}

class _ListMapDemoState extends State<ListMapDemo> {
  @override
  Widget build(BuildContext context) {
    String jsonString= '''
     [
         {
           "id":1,
           "name":"Jainish",
           "age":20
         },
          {
           "id":2,
           "name":"Yash",
           "age":16
          },
          {
           "id":3,
           "name":"Aryan",
           "age":20
          },
          {
           "id":4,
           "name":"Dax",
           "age":18
          },
          {
           "id":5,
           "name":"Jeel",
           "age":19
          }
     ]
     ''';

    //json string->list
     List<dynamic> jsonlist= jsonDecode(jsonString);

     //list->list<student>
     List<Student> students= jsonlist.map((json)=> Student.fromJson(json)).toList();
    return Scaffold(
      appBar: AppBar(title: Text("List of Map Demo"),backgroundColor: Colors.red,centerTitle: true,),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
          child: ListView.builder(
              itemCount: students.length,
              itemBuilder:(context, index) {
                 Student stu= students[index];
                  return ListTile(
                     title: Text("Name: ${stu.name}"),
                     subtitle: Text("Age: ${stu.age}"),
                     leading: CircleAvatar(child:Text("${stu.id}")),
                  );
              }, ),
        ),
      ]
      )

    );
  }
}
