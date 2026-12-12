import 'package:flutter/material.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});
  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {

  int count=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CounterApp"),backgroundColor: Colors.red,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text("$count",style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold,color: Colors.greenAccent),),
             ElevatedButton(onPressed:(){
               setState(() {
                  count++;
               });
             }, child: Text("Increment"),)
          ],
        ),
      ),
    );
  }
}
