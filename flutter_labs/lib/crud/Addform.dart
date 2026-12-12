import 'package:flutter/material.dart';

class Addform extends StatefulWidget {
  const Addform({super.key});

  @override
  State<Addform> createState() => _AddformState();
}

class _AddformState extends State<Addform> {
  final  namecontroller= TextEditingController();
  final  rollnocontroller= TextEditingController();
  final  deptcontroller= TextEditingController();
  final  formkey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(title: Text("Add Student",style: TextStyle(color: Colors.black),),backgroundColor:Colors.lightBlue,),
          body: Padding(
             padding: EdgeInsets.all(10.0),
            child: Form(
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
                      controller: rollnocontroller,
                     decoration: InputDecoration(
                       labelText: "Roll",
                       hintText: "Enter the Roll",
                       border: OutlineInputBorder(),
                     ),
                   ),
                   SizedBox(height: 10,),
                   TextFormField(
                     controller: deptcontroller,
                     decoration: InputDecoration(
                       labelText: "Dept",
                       hintText: "Enter the Dept",
                       border: OutlineInputBorder(),
                     ),
                   ),
                   SizedBox(height: 10,),
                   ElevatedButton(
                       onPressed:() {
                          Map<String,dynamic> stu={
                             "name":namecontroller.text,
                             "rollno":rollnocontroller.text,
                             "dept":deptcontroller.text,
                          };
                          Navigator.pop(context,stu);
                       },
                       child:Text("Add"))
                 ],
              ),
            ),
          ),
    );
  }
}
