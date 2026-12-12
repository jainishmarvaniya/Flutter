import 'package:flutter/material.dart';

class Addform extends StatefulWidget{
  const Addform({super.key});

  @override
  State<Addform> createState() => _AddformState();
}

class _AddformState extends State<Addform> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("Add Student"),backgroundColor: Colors.red,centerTitle: true,),
       body: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                labelText: "Name",
                hintText: "Enter the Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10,),
          ],
       )
    );
  }
}
