import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_labs/lab-19/ShowStudent.dart';

class Navigationdemo extends StatefulWidget {
  const Navigationdemo({super.key});

  @override
  State<Navigationdemo> createState() => _NavigationdemoState();
}

class _NavigationdemoState extends State<Navigationdemo> {
  final formkey= GlobalKey<FormState>();
  var namecontroller= TextEditingController();
  var agecontroller= TextEditingController();
  var mobilecontroller= TextEditingController();
   String? result;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Navigation Demo"),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Container(
          height: 500,
          width: 500,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 5),
          ),
          child: Form(
            key: formkey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                Text(
                  "Student Regestration Form",
                  style: TextStyle(color: Colors.blue, fontSize: 20),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    controller: namecontroller,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z ]+")),
                    ],
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Name";
                      }
                      if (value.length < 5) {
                        return "Minimum 5 char Required";
                      }
                      if (value.length > 30) {
                        return "Maximum 30 char Required";
                      }
                      if (RegExp(r"[0-9~!@#$%^&*?><]").hasMatch(value)) {
                        return "Digit and Special Character not allowed";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      hintText: "Enter Full Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    controller: agecontroller,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(2),
                    ],
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Age";
                      }
                      if (int.parse(value) < 18 || int.parse(value) > 60) {
                        return "Age should be between 18 to 60";
                      }

                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Age",
                      hintText: "Enter Age",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    controller: mobilecontroller,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Mobile No";
                      }
                      if (!RegExp(r"^[6-9]").hasMatch(value)) {
                        return "Must start with 6, 7, 8 or 9";
                      }
                      return null;
                    },
                    decoration: InputDecoration(

                      labelText: "Mobile No",
                      hintText: "Enter Mobile No",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: ()async {
                    if (formkey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Form Submitted"),
                          duration: Duration(seconds: 3),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                    List<dynamic> data= [namecontroller.text,agecontroller.text,mobilecontroller.text];
                    final popmessage=await Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder:(context) {
                             return Showstudent(message:data);
                          },)
                    );
                    setState(() {
                       result= popmessage;
                    });
                  },
                  child: Text("Submit"),
                ),
                result!=null?Text(result!):SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
