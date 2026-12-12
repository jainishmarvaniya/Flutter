import 'package:api_crud/Service/Stuservice.dart';
import 'package:api_crud/View/Addform.dart';
import 'package:api_crud/models/stumodel.dart';
import 'package:flutter/material.dart';

class Stulist extends StatefulWidget {
  const Stulist({super.key});

  @override
  State<Stulist> createState() => _StulistState();
}

class _StulistState extends State<Stulist> {
  final Stuservice stuservice = Stuservice();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List of Student"),
        backgroundColor: Colors.red,
        actions: [
           IconButton(onPressed: () {
               var isAddred= Navigator.push(context,
                  MaterialPageRoute(builder: (context) {
                      return Addform();
                  },)
               );

               if(isAddred==true){
                 stuservice.getStudents();
                 setState(() {
                 });
               }
           }, icon: Icon(Icons.add))
        ],
      ),
      body: FutureBuilder<List<Student>>(
        future: stuservice.getStudents(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          else if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Text("Please Wait"),
                SizedBox(width: 10,),
                CircularProgressIndicator()
              ],),
            );
          }
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No students found"));
          }
          else {
            List<Student> stu = snapshot.data!;
            return ListView.builder(
              itemCount: stu.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text("Name: ${stu[index].name}"),
                  leading: Image.network(
                    stu[index].img,
                    width:100,
                    height:100,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Age: ${stu[index].age}"),
                      Text("Email: ${stu[index].email}"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          showDialog(
                              context: context,
                              builder:(context) {
                                  return AlertDialog(
                                     title: Text("Delete Student"),
                                     content: Text("Are you Sure Want to Delete Student?"),
                                     actions: [
                                        ElevatedButton(onPressed: ()async  {
                                          if (stu[index].id != null) {
                                            await stuservice.deleteStudents(stu[index].id!);
                                            setState(() {});
                                            Navigator.pop(context);
                                          }
                                        }, child: Text("Delete"),),
                                        IconButton(onPressed:() {
                                            Navigator.pop(context);
                                        } , icon: Text("No"))
                                     ],
                                  );
                              },);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
