import 'package:crud_db/crud-localdb/database/Student_helper.dart';
import 'package:crud_db/crud-localdb/view/Addform.dart';
import 'package:crud_db/crud-localdb/view/Editform.dart';
import 'package:flutter/material.dart';
import 'package:crud_db/crud-localdb/models/Studentmodel.dart';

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
           IconButton(onPressed:()async  {
                var isadded = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) {
                     return Addform();
                },),
                );
                if(isadded==true){
                   getStudents();
                }
           },icon: Icon(Icons.add),)
        ],
      ),
      body: students.isEmpty?Center(child: Text("No Student Found",style: TextStyle(color: Colors.red),)):
          ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                 Student stu= students[index];
                 return Card(
                    child: ListTile(
                       leading: Icon(Icons.account_circle_outlined),
                       title: Text(
                         "Name: ${stu.name}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                       ),
                      subtitle:Text(
                        "Age: ${stu.age.toString()}",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                         children: [
                           IconButton(onPressed:() async {
                             showDialog(context: context, builder:(context) {
                                return AlertDialog(
                                   title: Text("Delete Student"),
                                   content: Text("Are you sure want to delete Student"),
                                   actions: [
                                     ElevatedButton(
                                       onPressed: () async {
                                         await databaseHelper.deleteStudent(stu);
                                         getStudents();
                                         Navigator.pop(context);
                                       },
                                       style: ElevatedButton.styleFrom(
                                         backgroundColor: Colors.red,
                                       ),
                                       child: Text(
                                         "Delete",
                                         style: TextStyle(color: Colors.white),
                                       ),
                                     ),
                                     TextButton(
                                       onPressed: () {
                                         Navigator.pop(context);
                                       },
                                       child: Text("No"),
                                     ),
                                   ],
                                );
                             },);
                           },icon: Icon(Icons.delete),),
                           IconButton(
                               onPressed: () async {
                             var updated= await  Navigator.push(
                                context,MaterialPageRoute(builder: (context) {
                                     return Editform(student:stu,);
                                },)
                              );

                             if(updated== true){
                                 getStudents();
                             }
                           }, icon:Icon(Icons.edit))
                         ],
                      ),
                    ),
                 );
              },
          )

    );
  }
}
