import 'package:flutter/material.dart';

class Asyncdemo extends StatefulWidget{
  const Asyncdemo({super.key});

  @override
  State<Asyncdemo> createState() => _AsyncdemoState();
}

class _AsyncdemoState extends State<Asyncdemo> {
  String name= "Name is Loading";
  @override
  void initState(){
     super.initState();
     Completetask().then((value) {
        name=value;
        setState(() {
        });
     },);
  }

  Future<String> Completetask() async{
      return await Future.delayed(Duration(seconds: 3),()=>"Jainish");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("Async Demo"),backgroundColor: Colors.red,),
       body: Center(child: Text(name,style: TextStyle(color: Colors.red),)),
    );
  }
}
