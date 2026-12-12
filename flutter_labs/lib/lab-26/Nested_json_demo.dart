import 'dart:convert';

import 'package:flutter/material.dart';

class NestedJsonDemo extends StatefulWidget {
  const NestedJsonDemo({super.key});

  @override
  State<NestedJsonDemo> createState() => _NestedJsonDemoState();
}

class _NestedJsonDemoState extends State<NestedJsonDemo> {
  @override
  Widget build(BuildContext context) {
    String jsonstring= '''
     {
         "id":101,
         "name":"Jainish",
         "age":"20",
         "rollno":603,
         "address":{
             "city":"Morbi",
             "state":"Gujarat"
          }
     }
    ''';

    Map<String,dynamic> student= jsonDecode(jsonstring);
    return Scaffold(
       appBar: AppBar(title: Text("Nested Json Demo"),backgroundColor:Colors.red,centerTitle: true,),
       body: Padding(
         padding: EdgeInsets.all(10.0),
         child: Column(
              children: [
                  Text("Student Details",style: TextStyle(
                    fontWeight: FontWeight.bold,color: Colors.red
                  ),),
                  Text("Id: ,${student["id"]}"),
                  Text("Name: ,${student["name"]}"),
                  Text("Age: ,${student["age"]}"),
                  Text("RollNo: ,${student["rollno"]}"),
                  Text("City: ,${student["address"]["city"]}"),
                  Text("State: ,${student["address"]["state"]}"),
              ],
         ),
       ),
    );
  }
}
