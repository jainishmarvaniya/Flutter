import 'package:flutter/material.dart';

class Like extends StatefulWidget {
  const Like({super.key});

  @override
  State<Like> createState() => _LikeState();
}

class _LikeState extends State<Like> {
  bool ischange= true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Like/unlike Button"),backgroundColor: Colors.greenAccent,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             IconButton(onPressed:() {
               setState(() {
                 ischange=!ischange;
               });
             }, icon: Icon(ischange?Icons.favorite:Icons.favorite_border,color: Colors.red,),iconSize: 50,)
          ],
        ),
      )
    );
  }
}

