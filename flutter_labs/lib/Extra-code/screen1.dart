import 'package:flutter/material.dart';

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          children: [
            Row(
              children:[
                Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                     Text("Smart care",style: TextStyle(fontSize:30,fontWeight: FontWeight.bold,fontFamily: "Times New Roman"),),
                     Text("for a healthier you",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                     Text("Photos, videos and thoughts - all in one"),
                     Text("place where memories take on meaning"),
                 ],
               ),
                Spacer(),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom:80,right: 15),
                      child: Text("Skip",style: TextStyle(color:Colors.grey),),
                    ),
                  ],
                ),
             ]
            ),
            SizedBox(height:80,),
            Row(
              children: [
                IconButton(
                  iconSize:60,
                  onPressed:(){},
                  icon: Icon(Icons.notifications),
                  style: IconButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      foregroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10))
                      )
                  ),
                ),
                SizedBox(width:15,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Personal Reminders",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                    Text("We remind you about check -up,"),
                    Text("tests and doctor visits.")
                  ],
                )
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                IconButton(
                  iconSize:60,
                  onPressed:(){},
                  icon: Icon(Icons.account_circle_outlined),
                  style: IconButton.styleFrom(
                      backgroundColor: Colors.lightBlue,
                      foregroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10))
                      )
                  ),
                ),
                SizedBox(width:15,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Individual Plan",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                    Text("We take into account age, lifestyle"),
                    Text("and goals.")
                  ],
                )
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                IconButton(
                  iconSize:60,
                  onPressed:(){},
                  icon: Icon(Icons.bar_chart),
                  style: IconButton.styleFrom(
                      backgroundColor: Colors.lightGreenAccent,
                      foregroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10))
                      )
                  ),
                ),
                SizedBox(width:15,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Understanding, not just data",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),),
                    Text("See the full picture of your health"),
                  ],
                )
              ],
            )
          ],
        ),
    );
  }
}

