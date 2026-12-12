import 'package:flutter/material.dart';

class Streambuilderdemo extends StatefulWidget {
  const Streambuilderdemo({super.key});

  @override
  State<Streambuilderdemo> createState() => _StreambuilderdemoState();
}

class _StreambuilderdemoState extends State<Streambuilderdemo> {
  @override
  Stream<int> Printnum () async*{
    for(int i=1;i<=10;i++){
      await Future.delayed(Duration(seconds: 1));
      yield i;
    }
  }
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("Stream Builder Demo"),backgroundColor: Colors.red,),
       body: Center(
          child: StreamBuilder(
              stream:Printnum(),
              builder:(context, snapshot) {
                if(snapshot.connectionState== ConnectionState.waiting){
                  return Row(mainAxisAlignment:MainAxisAlignment.center,children: [Text("Loading Please Wait"),SizedBox(width: 5,),CircularProgressIndicator()],);
                }
                if(snapshot.hasError){
                  return Text("Error:${snapshot.error}",style: TextStyle(color:Colors.red),);
                }
                if(snapshot.hasData){
                  return Text("${snapshot.data}",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50),);
                }
                return Text("No Data",style: TextStyle(fontWeight: FontWeight.bold),);
              },),
       ),
    );
  }
}
