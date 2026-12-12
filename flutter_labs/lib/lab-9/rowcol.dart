import 'package:flutter/material.dart';

class Rowcol extends StatelessWidget {
  const Rowcol({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Lab-9",style: TextStyle(color: Colors.white),),backgroundColor: Colors.black,),
        // body:Row(
        //    children: [
        //        Expanded(child: Container(color: Colors.red,)),
        //        Expanded(child: Container(color: Colors.orange,)),
        //        Expanded(child: Container(color: Colors.green,)),
        //    ],
        // ),
      //   body:Column(
      //   children: [
      //     Expanded(child: Container(color: Colors.teal,)),
      //     Expanded(child: Container(color: Colors.grey,)),
      //     Expanded(child: Container(color: Colors.amber,)),
      //   ],
      // ),
      // body: Row(
      //    children: [
      //         Expanded(
      //         child: Column(
      //             children: [
      //               Expanded(child: Container(color: Colors.red,)),
      //               Expanded(child: Container(color: Colors.orange,)),
      //               Expanded(child: Container(color: Colors.green,)),
      //             ],
      //         ),
      //       ),
      //       Expanded(
      //         child: Column(
      //          children: [
      //            Expanded(child: Container(color: Colors.orange,)),
      //            Expanded(child: Container(color: Colors.green,)),
      //            Expanded(child: Container(color: Colors.red,)),
      //
      //          ],
      //                    ),
      //       ),
      //      Expanded(
      //        child: Column(
      //          children: [
      //            Expanded(child: Container(color: Colors.green,)),
      //            Expanded(child: Container(color: Colors.red,)),
      //            Expanded(child: Container(color: Colors.orange,)),
      //
      //          ],
      //        ),
      //      ),
      //
      //    ],
      // ),
      // body: Row(
      //   children: [
      //     Expanded(
      //       child: Column(
      //         children: [
      //           Expanded(child: Container(color: Colors.red,)),
      //           Expanded(child: Container(color: Colors.orange,)),
      //           Expanded(child: Container(color: Colors.green,)),
      //         ],
      //       ),
      //     ),
      //     Expanded(
      //       child: Column(
      //         children: [
      //           Expanded(child: Container(color: Colors.orange,),flex: 2,),
      //           Expanded(child: Container(color: Colors.green,),flex: 2,),
      //           Expanded(child: Container(color: Colors.red,)),
      //         ],
      //       ),
      //     ),
      //     Expanded(
      //       child: Column(
      //         children: [
      //           Expanded(child: Container(color: Colors.green,)),
      //           Expanded(child: Container(color: Colors.red,),flex: 3,),
      //           Expanded(child: Container(color: Colors.orange,),flex: 2,),
      //         ],
      //       ),
      //     ),
      //
      //   ],
      // ),
      body: Center(
        child: Row(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [
               Container(color: Colors.red,width:100,height: 100,),
               Container(color: Colors.green,width:100,height: 100,),
               Container(color: Colors.amber,width:100,height: 100,),
           ],
        ),
      ),
    );
  }
}
