import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesDemo extends StatefulWidget {
  const SharedPreferencesDemo({super.key});

  @override
  State<SharedPreferencesDemo> createState() => _SharedPreferencesDemoState();
}

class _SharedPreferencesDemoState extends State<SharedPreferencesDemo> {

  String stuname="";
  int? stuRollno=0;
  Future<void> saveData() async{
    final prefs= await SharedPreferences.getInstance();
    await prefs.setString("name","Jainish");
  }

  Future<void> getData() async{
    final prefs= await SharedPreferences.getInstance();
    String? savename= prefs.getString("name");

    setState(() {
       stuname= savename?? "";
    });
  }

  Future<void> saveDataint() async{
    final prefs= await SharedPreferences.getInstance();
    await prefs.setInt("Rollno",603);
  }

  Future<void> getDataint() async{
    final prefs= await SharedPreferences.getInstance();
    int? saveroll= prefs.getInt("Rollno");

    setState(() {
      stuRollno= saveroll ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Shared Preference Demo"),backgroundColor: Colors.red,),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                   Text("Name:${stuname}",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 50),),
                   ElevatedButton(onPressed: saveData, child: Text("SaveName")),
                   SizedBox(height: 10,),
                   ElevatedButton(onPressed:getData, child: Text("GetName")),
              ],
             ),
              SizedBox(width: 30,),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("RollNo:${stuRollno}",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 50),),
                  ElevatedButton(onPressed: saveDataint, child: Text("SaveRoll")),
                  SizedBox(height: 10,),
                  ElevatedButton(onPressed:getDataint, child: Text("GetRoll")),
                ],
              )
            ]
          ),
        ),
    );
  }
}
