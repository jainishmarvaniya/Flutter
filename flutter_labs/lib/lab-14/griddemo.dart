import 'package:flutter/material.dart';

class Gridview1 extends StatefulWidget {
  const Gridview1({super.key});

  @override
  State<Gridview1> createState() => _Gridview1State();
}

class _Gridview1State extends State<Gridview1> {
  List<Color> colorsList=[Colors.black,Colors.red,Colors.green,Colors.blue,Colors.yellow,Colors.orange];

  List<Image> img1= [
    Image.asset("assets/images/dice 1.png"),
    Image.asset("assets/images/dice 2.jpg"),
    Image.asset("assets/images/dice 3.png"),
    Image.asset("assets/images/dice 4.png"),
    Image.asset("assets/images/dice 5.png"),
    Image.asset("assets/images/dice 6.png"),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Grid View Demo",),backgroundColor: Colors.black,foregroundColor: Colors.white,),
      body: Column(
         children: [
             Text("Colors List using Listview"),
             SizedBox(height: 10,),
             Expanded(
               child:GridView(
                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                       crossAxisCount: 3,
                       crossAxisSpacing: 20,
                       mainAxisSpacing:20,
                       childAspectRatio: 1
                   ),
                   children: [
                     Card(child: Container(color: colorsList[0],),),
                     Card(child: Container(color: colorsList[1],),),
                     Card(child: Container(color: colorsList[2],),),
                     Card(child: Container(color: colorsList[3],),),
                     Card(child: Container(color: colorsList[4],),),
                     Card(child: Container(color: colorsList[5],),),
                   ]
               ),
             ),
             SizedBox(height: 10,),
             Text("Colors List using Listview.builder"),
            Expanded(
              child: GridView.builder(
                  itemCount:colorsList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 20,
                      mainAxisSpacing:20,
                      childAspectRatio: 1,
                      crossAxisCount:3
                  ),
                  itemBuilder:(context, index) {
                      return img1[index];
                  },),
            )
         ],
      ),
    );
  }
}
