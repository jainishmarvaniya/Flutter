import 'package:flutter/material.dart';

class Changecolor extends StatefulWidget {
  const Changecolor({super.key});
  @override
  State<Changecolor> createState() => _ChangecolorState();
}

class _ChangecolorState extends State<Changecolor> {

  bool istrue= true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: istrue?Colors.red:Colors.green,
      appBar: AppBar(title: Text("Change Color"),backgroundColor: Colors.yellow,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed:(){
              setState(() {
                istrue= !istrue;
              });
            }, child: Text("change bgcolor"),)
          ],
        ),
      ),
    );
  }
}
