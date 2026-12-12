import 'package:flutter/material.dart';

class Extra extends StatelessWidget {
  const Extra({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Extra Row-col-Lab"),),
      body: Expanded(
        child: Row(
           children: [
               Expanded(child: Container(color: Colors.red,),),
               Expanded(
                 flex: 2,
                 child: Column(
                    children: [
                      Expanded(child: Container(color: Colors.lightBlueAccent,)),
                      Expanded(
                        flex: 2,
                        child: Row(
                          children: [
                            Expanded(child: Container(color: Colors.yellow,),),
                            Expanded(child: Container(color: Colors.green,),),
                          ],
                        ),
                      ),
                      Expanded(child: Container(color: Colors.lightBlueAccent,),flex: 2,),
                    ],
                 ),
               ),
              Expanded(child: Container(color: Colors.blue,),),
           ],
        
            ),
      )
    );
  }
}

