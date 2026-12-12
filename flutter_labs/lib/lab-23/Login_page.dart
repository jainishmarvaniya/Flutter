import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool? checked= false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: Text("Login"),backgroundColor: Colors.green,),
       body: Column(
         children: [
             TextFormField(
                 decoration: InputDecoration(
                     labelText: "Name",
                     hintText: "Enter a Name",
                     border: OutlineInputBorder()
                 ),
             ),
             SizedBox(height: 20,),
             TextFormField(
             decoration: InputDecoration(
                 labelText: "Password",
                 hintText: "Enter a Password",
                 border: OutlineInputBorder()
             ),
            ),
           SizedBox(height: 20,),
           Checkbox(
               value:checked ,
               onChanged:(value) {
                  setState(() {
                     checked=value;
                  });
               },)
         ],
       ),
    );
  }
}
