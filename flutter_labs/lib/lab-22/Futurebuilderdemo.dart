import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Futurebuilderdemo extends StatefulWidget {
  const Futurebuilderdemo({super.key});

  @override
  State<Futurebuilderdemo> createState() => _FuturebuilderdemoState();
}

class _FuturebuilderdemoState extends State<Futurebuilderdemo> {
  @override

  void initState(){
    super.initState();
    Printdetails();
  }

  Future<String> Printdetails() async{
    await Future.delayed(Duration(seconds: 3));
    throw "Error Occured due to reason";
    return "Name:Jainish\nRoll:603";
  }


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Future Builder Demo"),backgroundColor: Colors.green,),
      body: Center(
         child: FutureBuilder(
             future: Printdetails(),
             builder:(context, snapshot) {
                 if(snapshot.connectionState== ConnectionState.waiting){
                     return Row(mainAxisAlignment:MainAxisAlignment.center,children: [Text("Loading Please Wait"),SizedBox(width: 5,),CircularProgressIndicator()],);
                 }
                 if(snapshot.hasError){
                    return Text("Error:${snapshot.error}",style: TextStyle(color:Colors.red),);
                 }
                 return Text(snapshot.data!,style: TextStyle(fontWeight: FontWeight.bold),);
             },),
      ),
    );
  }
}
