import 'package:crud_db/crud-localdb/database/Student_helper.dart';
import 'package:flutter/material.dart';

import '../models/Studentmodel.dart';

class Editform extends StatefulWidget {
  final Student student;
  const Editform({super.key,required this.student});

  @override
  State<Editform> createState() => _EditformState();
}

class _EditformState extends State<Editform> {
  var namecontroller= TextEditingController();
  var agecontroller= TextEditingController();
  DatabaseHelper databaseHelper= DatabaseHelper();

  @override
  void initState(){
     super.initState();
     agecontroller.text= widget.student.age.toString();
     namecontroller.text= widget.student.name;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Student"),backgroundColor: Colors.red,centerTitle: true,),
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextFormField(
              controller: namecontroller,
              decoration: InputDecoration(
                labelText: "Name",
                hintText: "Enter the Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: agecontroller,
              decoration: InputDecoration(
                labelText: "Age",
                hintText: "Enter the Age",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: () async {
              Student stu= Student(
                id: widget.student.id,
                age: int.parse(agecontroller.text),
                name:namecontroller.text,
              );
              await databaseHelper.updateStudent(stu);

              Navigator.pop(context,true);
            }, child:Text("Update Student"))
          ],
        ),
      ),
    );
  }
}
