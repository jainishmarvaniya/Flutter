import 'package:flutter/material.dart';

class Stuaddform extends StatefulWidget {
  const Stuaddform({super.key});

  @override
  State<Stuaddform> createState() => _StuaddformState();
}

class _StuaddformState extends State<Stuaddform> {
  List<String> dept=["IT","MECH","CIVIL","CSE"];
  String? selectedept;
  String selectedGender="Male";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Regestration",style: TextStyle(color: Colors.white),),backgroundColor: Colors.black,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text("Student Name"),
               TextFormField(
                   decoration: InputDecoration(
                      hintText: "Enter a Name",
                      labelText: "Student Name",
                      border: OutlineInputBorder(),
                   ),
                ),
               SizedBox(height: 10),
               Text("Department"),
               DropdownButton(
                   value:selectedept,
                   hint: Text("Select Department"),
                   isExpanded: true,
                   items:dept.map((dept){
                      return DropdownMenuItem(value: dept, child: Text(dept));
                   }).toList(),
                   onChanged: (value) {
                     setState(() {
                         selectedept=value!;
                     });
                   },),
                   SizedBox(height: 10,),
                   Text("Gender"),
                   RadioGroup(
                     groupValue: selectedGender,
                       onChanged:(value) {
                         setState(() {
                             selectedGender= value!;
                         });
                       },
                       child:Column(
                       children: [
                          RadioListTile(value: "Male",title: Text("Male"),),
                          RadioListTile(value: "Female",title: Text("Female"),),
                       ],
                   ))
             ],
          ),
        ),
      ),
    );
  }
}
