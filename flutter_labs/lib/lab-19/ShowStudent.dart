import 'package:flutter/material.dart';

class Showstudent extends StatefulWidget {
  final List<dynamic> message;

  const Showstudent({super.key,required this.message});

  @override
  State<Showstudent> createState() => _ShowstudentState();
}

class _ShowstudentState extends State<Showstudent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("Student Detail",style: TextStyle(color: Colors.white),),backgroundColor: Colors.blue),
       body: Column(
         children: [
           Expanded(
           child: ListView.builder(
               itemCount: widget.message.length,
               itemBuilder:(context, index) {
                   return ListTile(
                      title: Text(widget.message[index],style: TextStyle(color: Colors.red),),
                   );
               },),
         ),
           ElevatedButton(onPressed:()async {
              Navigator.pop(context,"Student added");
           }, child:Text("Go to first page"))
    ],
       ),

    );
  }
}
