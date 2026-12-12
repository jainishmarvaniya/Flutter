import 'package:flutter/material.dart';
import 'package:flutter_labs/crud-localdb/database/Student_helper.dart';
import 'package:flutter_labs/crud-localdb/models/Studentmodel.dart';

class Studentlist extends StatefulWidget{
  const Studentlist({super.key});

  @override
  State<Studentlist> createState() => _StudentlistState();
}

class _StudentlistState extends State<Studentlist> {
  final DatabaseHelper databaseHelper= DatabaseHelper();
  List<Student> students=[];
  @override

  void initState(){
     super.initState();
     getStudents();
  }

  //region get all student
  Future<void> getStudents() async{
     final data=  await databaseHelper.getStudents();

     setState(() {
        students= data;
     });
  }
  //endregion

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student List"),backgroundColor: Colors.red,centerTitle: true,
        actions: [
           IconButton(onPressed:() {

           },icon: Icon(Icons.add),)
        ],
      ),
      body: students.isEmpty?Text("No Student Found",style: TextStyle(color: Colors.red),):
          ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                 Student stu= students[index];
                 return Card(
                    child: ListTile(
                       leading: CircleAvatar(child: Text(stu.id.toString()),),
                       title: Text(
                          stu.name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                       ),
                      subtitle:Text(
                        stu.age.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                 );
              },
          )

    );
  }
}
