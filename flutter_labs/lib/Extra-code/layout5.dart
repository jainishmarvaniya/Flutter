import 'package:flutter/material.dart';

class Layout5 extends StatelessWidget {
  const Layout5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         body: Expanded(
           flex: 2,
           child: Column(
              children: [
                Expanded(child: Container(color: Colors.lightBlue,)),
                Expanded(
                  flex: 3,
                  child: Row(
                    children: [
                      Expanded(child: Container(color: Colors.green,),flex: 2,),
                      Expanded(

                        child: Column(
                           children: [
                             Expanded(child: Container(color: Colors.purpleAccent,)),
                             Expanded(child: Container(color: Colors.yellow,)),
                           ],
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: Container(color: Colors.orange,)),
                      Expanded(child: Container(color: Colors.blue,)),
                      Expanded(child: Container(color: Colors.red,)),
                    ],
                  ),
                )
              ],
           ),
         ),
    );
  }
}
