import 'package:flutter/material.dart';

class Layout4 extends StatelessWidget {
  const Layout4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Layout_4", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Expanded(

            child: Row(
              children: [
                Expanded(flex: 3, child: Container(color: Colors.brown)),
                Expanded(flex: 1, child: Container(color: Colors.cyan)),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(child: Container(color: Colors.yellow),flex: 2,),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: Container(color: Colors.cyan)),
                      Expanded(child: Container(color: Colors.purple)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(child: Container(color: Colors.indigo)),
                      Expanded(child: Container(color: Colors.pink)),
                    ],
                  ),
                ),
                Expanded(child: Container(color: Colors.blue),flex: 2,),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(child: Container(color: Colors.black)),
                Expanded(child: Container(color: Colors.white)),
                Expanded(child: Container(color: Colors.black)),
                Expanded(child: Container(color: Colors.white)),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(child: Container(color: Colors.blue)),
                            Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(child: Container(color: Colors.yellow)),
                                        Expanded(child: Container(color: Colors.purple)),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(child: Container(color: Colors.green)),
                                        Expanded(child: Container(color: Colors.grey)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(child: Container(color: Colors.pink)),
                            Expanded(child: Container(color: Colors.orange)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(child: Container(color: Colors.greenAccent)),
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(child: Container(color: Colors.blue)),
                            Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(child: Container(color: Colors.yellow)),
                                        Expanded(child: Container(color: Colors.purple)),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(child: Container(color: Colors.green)),
                                        Expanded(child: Container(color: Colors.grey)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(child: Container(color: Colors.pink)),
                            Expanded(child: Container(color: Colors.orange)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
