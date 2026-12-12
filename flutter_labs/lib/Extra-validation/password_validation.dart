import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PasswordValidation extends StatefulWidget {
  const PasswordValidation({super.key});

  @override
  State<PasswordValidation> createState() => _PasswordValidationState();
}

class _PasswordValidationState extends State<PasswordValidation> {
  final formkey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Password Validation Lab"),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Container(
          height: 500,
          width: 500,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 5),
          ),
          child: Form(
            key: formkey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                Text(
                  "Password Validation",
                  style: TextStyle(color: Colors.blue, fontSize: 20),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Name";
                      }
                      if(value.length<8){
                         return "Minimum 8 char Required";
                      }
                      if(!RegExp(r"[A-Z][a-z]").hasMatch(value)){
                          return "Must contain atleast one Uppercase and lowercase letter";
                      }
                      if(!RegExp(r"[0-9]").hasMatch(value)){
                          return "Must contain atleast one digit";
                      }
                      if(!RegExp(r"[!@#$%^&*(),.?:{}|<>]").hasMatch(value)){
                        return "Must contain atleast one special character";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Password",
                      hintText: "Enter the Password",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Form Submitted"),
                          duration: Duration(seconds: 3),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  },
                  child: Text("Submit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
