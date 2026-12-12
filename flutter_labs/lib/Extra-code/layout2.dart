import 'package:flutter/material.dart';

class Layout2 extends StatelessWidget {
  const Layout2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Expanded(
          child: Column(
              children: [
                    Expanded(
                      child: Row(
                         children: [
                              Expanded(child: Container(color: Colors.yellow,)),
                              Expanded(
                                child: Row(
                                   children: [
                                      Expanded(
                                        child: Column(
                                           children: [
                                             Expanded(child: Container(color: Colors.lightBlue,)),
                                             Expanded(child: Container(color: Colors.purpleAccent,)),
                                           ],
                                        ),
                                      ),
                                     Expanded(
                                       child: Column(
                                         children: [
                                           Expanded(child: Container(color: Colors.blue,)),
                                           Expanded(child: Container(color: Colors.red,)),
                                         ],
                                       ),
                                     ),
                                   ],
                                ),
                              )
                         ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                            Expanded(child: Container(color: Colors.white70,)),
                             Expanded(
                               child: Row(
                                   children: [
                                        Expanded(
                                        child: Column(
                                            children: [
                                              Expanded(child: Container(color: Colors.lightBlue,)),
                                              Expanded(child: Container(color: Colors.blueGrey,),flex: 2,),
                                              Expanded(child: Container(color: Colors.red,)),
                                            ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                         children: [
                                           Expanded(child: Container(color: Colors.blue,)),
                                           Expanded(child: Container(color: Colors.purpleAccent,)),
                                           Expanded(child: Container(color: Colors.brown,)),

                                         ],
                                                   ),
                                      ),
                                     Expanded(
                                       child: Column(
                                         children: [
                                           Expanded(child: Container(color: Colors.lightBlueAccent,),flex: 2,),
                                           Expanded(child: Container(color: Colors.lightGreen,)),
                                           Expanded(child: Container(color: Colors.blue,),flex: 2,),

                                         ],
                                       ),
                                     ),

                                   ],
                                ),
                             ),
                              Expanded(child: Container(color: Colors.yellow,)),
                          ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                         children: [
                           Expanded(child: Container(color: Colors.red,)),
                           Expanded(child: Container(color: Colors.green,)),
                           Expanded(child: Container(color: Colors.pink,)),
                         ],
                      ),
                    )
              ],
          ),
        ),
    );
  }
}
