import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class AlertDialogDemo extends StatefulWidget {
  const AlertDialogDemo({super.key});

  @override
  State<AlertDialogDemo> createState() => _AlertDialogDemoState();
}

class _AlertDialogDemoState extends State<AlertDialogDemo> {
  final formkey = GlobalKey<FormState>();
  final namecontroller= TextEditingController();
  String? formateddate= "";
  DateTime? selectDate=DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alert Dialog Demo",style: TextStyle(color: Colors.white),),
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
                //region datepiker demo
                ElevatedButton(onPressed: ()async {
                  selectDate= await showDatePicker(context: context,
                    firstDate: DateTime(2003),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );

                  TimeOfDay? time= await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now());

                  if(selectDate!=null){
                    setState(() {
                       formateddate= DateTime(
                           selectDate!.day,
                           selectDate!.month,
                           selectDate!.year,
                           time!.hour,
                           time!.minute,
                       ).toString();
                    });
                  }
                }, child: Text("Select Date & Time")),
                SizedBox(height: 10,),
                Text(formateddate!,style: TextStyle(color: Colors.green),),
                //endregion
                SizedBox(height: 10,),
                //region bottom sheet
                ElevatedButton(
                    onPressed:() {
                      showModalBottomSheet(
                          context: context,
                          builder: (context) {
                             return Column(
                               children: [
                                 Center(child: Text("Choose option"),),
                                 ListTile(
                                    leading: Icon(Icons.camera_alt_sharp),
                                    title:Text("Camera"),
                                    onTap: () {

                                    },
                                 ),
                                 ListTile(
                                   leading: Icon(Icons.photo_album),
                                   title:Text("Gallery"),
                                   onTap: () {

                                   },
                                 ),
                                 ListTile(
                                   leading: Icon(Icons.file_copy),
                                   title:Text("Document"),
                                   onTap: () {

                                   },
                                 ),
                                 ListTile(
                                   leading: Icon(Icons.delete),
                                   title:Text("Delete"),
                                   onTap: () {

                                   },
                                 )
                               ],
                             );
                          },
                      );
                }, child:Text("Open Bottom Sheet")),
                SizedBox(height: 10,),
                //regionend
                ElevatedButton(
                  onPressed: () async {
                      //region SimpleDialog using AlertDialog
                      // showDialog(
                      //     context: context,
                      //     builder:(context) {
                      //         return AlertDialog(
                      //            title: Text("Form Submitted"),
                      //            content:Text("Student Regestared Successfully") ,
                      //         );
                      //     },);
                      //endregion
                      //region SimpleDialog with Button
                      // showDialog(
                      //     context: context,
                      //     builder: (context) {
                      //        return AlertDialog(
                      //           backgroundColor: Colors.red,
                      //           title: Text("Add Student"),
                      //           content: Text("Are you sure to add this student?"),
                      //           actions: [
                      //             TextButton(
                      //             onPressed:() => Navigator.pop(context),
                      //             child: Text("Cancel"),
                      //             ),
                      //             ElevatedButton(
                      //                 onPressed:() => Navigator.pop(context),
                      //                 child:Text("Add")
                      //             )
                      //           ],
                      //        );
                      //     },);
                          //endregion
                      //region SimpleDialog with Selection
                      // showDialog(context: context,
                      //     builder:(context) {
                      //        return SimpleDialog(
                      //          title: Text("Select Language"),
                      //          children: [
                      //            SimpleDialogOption(
                      //              onPressed: () => Navigator.pop(context,"English"),
                      //              child: Text("English"),
                      //            ),
                      //            SimpleDialogOption(
                      //              onPressed: () => Navigator.pop(context,"Gujarati"),
                      //              child: Text("Gujarati"),
                      //            ),
                      //            SimpleDialogOption(
                      //              onPressed: () => Navigator.pop(context,"Hindi"),
                      //              child: Text("Hindi"),
                      //            ),
                      //          ],
                      //        );
                      //     },
                      // );
                      //endregion
                      //region CupertinoDialog Demo
                      showCupertinoDialog(context:context, builder: (BuildContext context) {
                         return CupertinoAlertDialog(
                             title: Text("Add Student"),
                             content: Text("Are you sure to add this student?"),
                             actions: [
                               CupertinoDialogAction(
                                 onPressed:() => Navigator.pop(context),
                                 child: Text("Cancel"),
                               ),
                               CupertinoDialogAction(
                                   onPressed:() => Navigator.pop(context),
                                   child:Text("Add")
                               )
                             ],
                         );
                      }
                      );
                      //endregion
                      //region custom ui
                    // showDialog(
                    //   context: context,
                    //   builder: (context) => AlertDialog(
                    //     title: Text("Add Student"),
                    //     content: TextFormField(
                    //       controller:namecontroller,
                    //       decoration: InputDecoration(labelText: "Student Name",),
                    //     ),
                    //     actions: [
                    //       TextButton(
                    //         onPressed: () => Navigator.pop(context),
                    //         child: Text("Cancel"),
                    //       ),
                    //       ElevatedButton(
                    //         onPressed: () => Navigator.pop(context),
                    //         child: Text("Save"),
                    //       ),
                    //     ],
                    //   ),
                    //);
                    //endregion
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
