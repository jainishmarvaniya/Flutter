//Write a flutter code to design a login screen using Scaffold, AppBar and SafeArea widgets.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formkey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Screen",style: TextStyle(color: Colors.white),),backgroundColor: Colors.black,),
      body: Center(
        child: Form(
          autovalidateMode:AutovalidateMode.onUserInteraction,
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               TextFormField(
                 validator: (value) {
                    if(value== null || value!.isEmpty){
                       return "Please Enter Name";
                    }

                 },
                   decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Name",
                      hintText: "Enter Name",
                   ),
               ),
              SizedBox(height:20,),
              TextFormField(
                inputFormatters: [FilteringTextInputFormatter.deny(RegExp("^[A-z]"))],
                validator:(value) {
                  if(value== null || value!.isEmpty){
                    return "Please Enter the MobileNo";
                  }
                  if(value.length>10 || value.length<10){
                     return "Please Enter the Valid MobileNo";
                  }
                },
                decoration: InputDecoration(
                  labelText: "MobileNo",
                  hintText: "Enter MobileNo",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height:20,),
              TextFormField(
                validator:(value) {
                  if(value== null || value!.isEmpty){
                    return "Please Enter the Email";
                  }
                  if(!RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]").hasMatch(value)){
                     return "Please Enter the Valid Email";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Email",
                  hintText: "Enter Email",
                  border: OutlineInputBorder(),
                ),
              ),
               SizedBox(height:20,),
               TextFormField(
                  validator:(value) {
                     if(value== null || value!.isEmpty){
                        return "Please Enter the Password";
                     }
                  },
                 decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "Enter Password",
                    border: OutlineInputBorder(),
                 ),
               ),
               ElevatedButton(onPressed:() {
                   if(formkey.currentState!.validate()){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Successful"),duration: Duration(seconds: 3),backgroundColor: Colors.green,));
                   }
               }, child:Text("Login"))
            ],
          ),
        ),
      ),
    );
  }
}

