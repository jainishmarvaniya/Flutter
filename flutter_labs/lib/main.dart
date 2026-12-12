import 'package:flutter/material.dart';
import 'package:flutter_labs/Extra-code/Extra.dart';
import 'package:flutter_labs/Extra-code/layout2.dart';
import 'package:flutter_labs/Extra-code/layout3.dart';
import 'package:flutter_labs/Extra-code/layout4.dart';
import 'package:flutter_labs/Extra-code/layout5.dart';
import 'package:flutter_labs/Extra-code/screen1.dart';
import 'package:flutter_labs/Extra-code/stuaddform.dart';
import 'package:flutter_labs/Extra-validation/password_validation.dart';
import 'package:flutter_labs/Extra-validation/stuform.dart';
//import 'package:flutter_labs/crud/StudentList.dart';
import 'package:flutter_labs/lab-10/changecolor.dart';
import 'package:flutter_labs/lab-10/counter_app.dart';
import 'package:flutter_labs/lab-10/dice.dart';
import 'package:flutter_labs/lab-10/like.dart';
import 'package:flutter_labs/lab-12/Login.dart';
import 'package:flutter_labs/lab-14/griddemo.dart';
import 'package:flutter_labs/lab-15/Nested_Scroll_view_demo.dart';
import 'package:flutter_labs/lab-15/Single_child.dart';
import 'package:flutter_labs/lab-15/Tabbardemo.dart';
import 'package:flutter_labs/lab-16/Alert_dialog_demo.dart';
import 'package:flutter_labs/lab-19/NavigationDemo.dart';
import 'package:flutter_labs/lab-20/Named_route_demo.dart';
import 'package:flutter_labs/lab-20/Showdetails.dart';
import 'package:flutter_labs/lab-22/Asyncdemo.dart';
import 'package:flutter_labs/lab-22/Futurebuilderdemo.dart';
import 'package:flutter_labs/lab-22/Listview_demo_future.dart';
import 'package:flutter_labs/lab-22/StreamBuilderdemo.dart';
import 'package:flutter_labs/lab-23/Login_page.dart';
import 'package:flutter_labs/lab-23/Shared_Preferences_demo.dart';
import 'package:flutter_labs/lab-26/Nested_json_demo.dart';
import 'package:flutter_labs/lab-26/list_map_demo.dart';
import 'package:flutter_labs/lab-8/image.dart';
import 'package:flutter_labs/lab-9/rowcol.dart';
import 'package:flutter_labs/lab_7/HomePage.dart';
import 'package:flutter_labs/crud-localdb/view/Studentlist.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: HomePage(),
      // home: Rowcol()
      //home: image()
      //home: Extra(),
      // home: Layout2(),
      //home: Layout3(),
       //home: Layout4(),
       //home: Layout5(),
      //home:Screen1(),
      //home:CounterApp(),
      //home:Changecolor(),
      //home: Like(),
      //home: Dice(),
      //home: Login(),
      //home: Stuform(),
      //home: PasswordValidation(),
      //home: Stuaddform(),
      //home: Gridview1(),
      //home: SingleChild(),
      //home: NestedScrollViewDemo(),
      //home: Tabbardemo(),
      //home: Navigationdemo(),
      //home: Studentlist(),
      // home: NamedRouteDemo(),
      // initialRoute: '/student',
      // routes: {
      //   '/student': (context) =>NamedRouteDemo(),
      //   '/details': (context) =>Showdetails(),
      // },
      //home: Asyncdemo(),
      //home: Futurebuilderdemo(),
      //home: Streambuilderdemo(),
      //home: ListFutureDemo(),
      //home: SharedPreferencesDemo(),
      //home: LoginPage() ,
      //home: Studentlist(),
      //home: NestedJsonDemo(),
      home: ListMapDemo(),
    );
  }
}

