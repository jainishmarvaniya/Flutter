import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_labs/crud/Addform.dart';

class Studentlist extends StatefulWidget {
  const Studentlist({super.key});

  @override
  State<Studentlist> createState() => _StudentlistState();
}

class _StudentlistState extends State<Studentlist> {
  List<Map<String, dynamic>> students = [
    {"name":"Yash","rollno":"101","dept":"CSE"},
    {"name":"Aryan","rollno":"102","dept":"CIVIL"},
    {"name":"Jainish","rollno":"103","dept":"CSE"},
    {"name":"Jeel","rollno":"104","dept":"MECHANICAL"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Padding(padding:EdgeInsetsGeometry.all(5.0),child: Text("Student List",style:TextStyle(color: Colors.black),)),backgroundColor:Colors.lightBlue,
        actions: [
           IconButton(
               onPressed:() async{
                   dynamic data= await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) {
                          return Addform();
                      },
                      ),
                   );
                   if(data!=null){
                     setState(() {
                       students.add(data);
                     });
                   };
               },
               icon: Icon(Icons.add))
        ],
      ),
      body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
               return ListTile(
                  title: Text(students[index]["name"]),
                  subtitle:Row(children: [
                    Text(students[index]["rollno"]),
                    SizedBox(width: 10,),
                    Text(students[index]["dept"])
                  ],),
                  leading:Icon(Icons.person,size: 50,),shape: RoundedRectangleBorder(),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                       IconButton(onPressed:() {
                       } ,icon: Icon(Icons.edit),
                       ),
                      IconButton(onPressed:() {
                        showDialog(
                            context: context,
                            builder:(context) =>
                                AlertDialog(
                                  title: Text("Delete Student"),
                                  content: Text("Are you sure you want to delete this student?"),
                                  actions: [
                                     TextButton(onPressed:() {
                                       Navigator.pop(context);
                                     }, child:Text("No")),
                                     ElevatedButton(onPressed:() {
                                       setState(() {
                                          students.removeAt(index);
                                          Navigator.pop(context);
                                       });
                                     }, child: Text("Yes"))
                                  ],
                               ),);
                      } ,icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
               );
          },)
    );
  }
}
