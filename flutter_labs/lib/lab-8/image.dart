import 'package:flutter/material.dart';

class image extends StatelessWidget {
  const image({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lab8"),backgroundColor: Colors.green  ,),
      body: Center(
        child:Row(
          children: [
            Column(
              children: [
                Text("Local Image"),
                Image.asset("assets/images/car image.jpg",height:200,),
              ],
            ),
            Column(
              children: [
                Text("Newtwork Image"),
                Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIAC1kBFD8UgsOayMBHWl9pktJkSO1BuY7ZpdVGmLUMg&s=10",height: 200,),
              ],
            ),
            Column(
              children: [
                Text("Elevated Button"),
                ElevatedButton(onPressed:() {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Elevated Button Clicked"),duration: Duration(seconds: 3),backgroundColor: Colors.amber,));
                }, child: Text("Click Me")),

                Text("Outlined Button"),
                OutlinedButton(onPressed:() {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Outlined Button Clicked"),duration: Duration(seconds: 3),backgroundColor: Colors.teal,));
                }, child: Text("Click Me")),

                Text("Text Button"),
                TextButton(onPressed:() {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Text Button Clicked"),duration: Duration(seconds: 3),backgroundColor: Colors.blueAccent,));
                }, child: Text("Click Me")),

                Text("Icon Button"),
                IconButton(onPressed:() {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Icon Clicked"),duration: Duration(seconds: 3),backgroundColor: Colors.lightGreenAccent,));
                }, icon: Icon(Icons.favorite))
              ],
            ),
          ],
        ),
      ),
    );
  }
}
