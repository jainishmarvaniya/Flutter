import 'package:flutter/material.dart';

class Showdetails extends StatefulWidget {

  const Showdetails({super.key});

  @override
  State<Showdetails> createState() => _ShowdetailsState();
}

class _ShowdetailsState extends State<Showdetails> {
  @override
  Widget build(BuildContext context) {
    final message= ModalRoute.of(context)!.settings.arguments as List<dynamic>;
    return Scaffold(
      appBar: AppBar(title: Text("Student Details"),backgroundColor: Colors.red,),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount:message.length,
              itemBuilder:(context, index) {
                return ListTile(
                  title: Text(message[index],style: TextStyle(color: Colors.red),),
                  leading: Icon(Icons.person),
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
