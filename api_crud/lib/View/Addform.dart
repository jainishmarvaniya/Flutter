import 'package:flutter/material.dart';
import 'package:api_crud/models/stumodel.dart';
class Addform extends StatefulWidget {
  const Addform({super.key});

  @override
  State<Addform> createState() => _AddformState();
}

class _AddformState extends State<Addform> {
   var namecontroller= TextEditingController();
   var agecontroller= TextEditingController();
   var emailcontroller= TextEditingController();
   var imgcontroller= TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Student"),backgroundColor:Colors.red,),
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
              TextFormField(
                controller: emailcontroller,
                decoration: InputDecoration(
                  labelText: "Email",
                  hintText: "Enter the Email",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: imgcontroller,
                decoration: InputDecoration(
                  labelText: "Image",
                  hintText: "Enter the Imageurl",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: () async {
                Student stu= Student(
                   name: namecontroller.text,
                   age: int.parse(agecontroller.text),
                   email: emailcontroller.text,
                   img: imgcontroller.text
                );

                Navigator.pop(context,true);
              }, child:Text("Add Student"))
            ],
          ),
        )
    );
  }
}
