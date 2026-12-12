import 'package:crud_db/crud-localdb/database/Student_helper.dart';
import 'package:flutter/material.dart';
import '../models/Studentmodel.dart';

class Addform extends StatefulWidget{
  const Addform({super.key});

  @override
  State<Addform> createState() => _AddformState();
}

class _AddformState extends State<Addform> {
  var nameController = TextEditingController();
  var ageController = TextEditingController();

 DatabaseHelper databaseHelper = DatabaseHelper();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("Add Student"),backgroundColor: Colors.red,centerTitle: true,),
       body: Padding(
         padding: EdgeInsets.all(10.0),
         child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  hintText: "Enter the Name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: ageController,
                decoration: InputDecoration(
                  labelText: "Age",
                  hintText: "Enter the Age",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: () async {
                 Student stu= Student(
                     name:nameController.text,
                     age: int.parse(ageController.text),
                 );
                 await databaseHelper.addStudent(stu);
         
                 Navigator.pop(context,true);
              }, child:Text("Add Student"))
            ],
         ),
       )
    );
  }
}
