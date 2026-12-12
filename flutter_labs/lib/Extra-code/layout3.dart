import 'package:flutter/material.dart';

class Layout3 extends StatelessWidget {
  const Layout3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         body: Expanded(
           child: Row(
                 children: [
                   Expanded(
                     child: Column(
                        children: [
                           Expanded(
                             child: Column(
                                 children: [
                                     Expanded(child: Container(color: Colors.red,)),
                                     Expanded(child: Container(color: Colors.white,)),
                                     Expanded(child: Container(color: Colors.lightBlue,)),
                                 ],
                             ),
                           ),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(child: Container(color: Colors.lightGreenAccent,)),
                                Expanded(child: Container(color: Colors.purpleAccent,)),
                                Expanded(child: Container(color: Colors.brown,)),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Expanded(child: Container(color: Colors.yellow,),flex: 2,),
                                Expanded(child: Container(color: Colors.black,)),
                                Expanded(child: Container(color: Colors.orange,)),
                              ],
                            ),
                          ),
                        ],
                     ),
                   ),
                   Expanded(
                     child: Column(
                         children: [
                            Expanded(
                              child: Row(
                                 children: [
                                   Expanded(child: Container(color: Colors.blue,),flex: 2,),
                                   Expanded(child: Container(color: Colors.lightBlue,)),
                                   Expanded(child: Container(color: Colors.yellow,),flex: 2,),
                                 ],
                              ),
                            ),
                           Expanded(
                             child: Row(
                               children: [
                                 Expanded(child: Container(color: Colors.orange,),flex: 2,),
                                 Expanded(child: Container(color: Colors.lightGreenAccent,),flex: 2,),
                                 Expanded(child: Container(color: Colors.deepPurpleAccent,),flex: 3,),
                                 Expanded(child: Container(color: Colors.orange,),),
                                 Expanded(child: Container(color: Colors.blue,)),
                               ],
                             ),
                           ),
                           Expanded(
                             child: Column(
                                children: [
                                  Expanded(child: Container(color: Colors.white70,)),
                                  Expanded(child: Container(color: Colors.lightBlueAccent,)),
                                  Expanded(child: Container(color: Colors.purpleAccent,),flex: 2,),
                                ],
                             ),
                           ),
                           Expanded(
                             child: Row(
                               children: [
                                 Expanded(child: Container(color: Colors.lightGreenAccent,),flex: 2,),
                                 Expanded(child: Container(color: Colors.lightBlue,)),
                                 Expanded(child: Container(color: Colors.lightGreenAccent,)),
                               ],
                             ),
                           ),
                           Expanded(
                             child: Row(
                               children: [
                                 Expanded(child: Container(color: Colors.pink,)),
                                 Expanded(child: Container(color: Colors.lightGreenAccent,)),
                                 Expanded(child: Container(color: Colors.blue,)),
                               ],
                             ),
                           ),
                         ],
                     ),
                   )
               ],
           ),
         ),
    );
  }
}

