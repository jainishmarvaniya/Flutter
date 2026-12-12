import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
            title: Text("Hello World", style: TextStyle(color: Colors.white)),
            centerTitle: true,
            backgroundColor: Colors.red,
        ),
        body:Container(
          height:132,
          width:400,
          decoration: BoxDecoration(
             color: Colors.white,
             border: Border.all(
                color: Colors.blue,
             )
          ),
          child: Column(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              Text(
                "Name:Marvaniya Jainish",
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
              Text(
                "Enrollment No:24010101169",
                style: TextStyle(color: Colors.green, fontSize: 20),
              ),
              Text(
                "Branch:CSE",
                style: TextStyle(color: Colors.grey, fontSize: 35),
              ),
            ],
          ),
        ),
    );
  }
}
