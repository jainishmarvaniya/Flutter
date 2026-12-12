import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Stuform extends StatefulWidget {
  const Stuform({super.key});

  @override
  State<Stuform> createState() => _StuformState();
}

class _StuformState extends State<Stuform> {
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Form Extra Validation Lab"),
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
                  "Student Regestration Form",
                  style: TextStyle(color: Colors.blue, fontSize: 20),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z ]+")),
                    ],
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Name";
                      }
                      if (value.length < 5) {
                        return "Minimum 5 char Required";
                      }
                      if (value.length > 30) {
                        return "Maximum 30 char Required";
                      }
                      if (RegExp(r"[0-9~!@#$%^&*?><]").hasMatch(value)) {
                        return "Digit and Special Character not allowed";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      hintText: "Enter Full Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(2),
                    ],
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Age";
                      }
                      if (int.parse(value) < 18 || int.parse(value) > 60) {
                        return "Age should be between 18 to 60";
                      }

                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Age",
                      hintText: "Enter Age",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(13.0),
                  child: TextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    validator: (value) {
                      if (value == null || value!.isEmpty) {
                        return "Please Enter the Mobile No";
                      }
                      if (!RegExp(r"^[6-9]").hasMatch(value)) {
                        return "Must start with 6, 7, 8 or 9";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Mobile No",
                      hintText: "Enter Mobile No",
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
