 import 'package:flutter/material.dart';

class SingleChild extends StatefulWidget {
   const SingleChild({super.key});

   @override
   State<SingleChild> createState() => _SingleChildState();
 }

 class _SingleChildState extends State<SingleChild> {
   @override
   Widget build(BuildContext context) {
     return Scaffold(
         appBar: AppBar(title: Text("SingleChildScrollview Demo",style: TextStyle(color: Colors.white),),backgroundColor: Colors.black,),
         body: ListView.builder(
            itemCount: 100,
             itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsetsGeometry.all(10.0),
                  child: TextFormField(
                     decoration: InputDecoration(
                        hintText: "Enter the Name",
                        labelText: "Name",
                        border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10),
                        ),
                     ),
                  ),
                );
             },
         ),
     );
   }
 }
