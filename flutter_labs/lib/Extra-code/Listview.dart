import 'package:flutter/material.dart';

class ListViewDemo extends StatefulWidget {
  const ListViewDemo({super.key});

  @override
  State<ListViewDemo> createState() => _ListViewDemoState();
}

class _ListViewDemoState extends State<ListViewDemo> {
  List<String> students = [
    "Rahul Patel",
    "Meet Shah",
    "Jay Patel",
    "Parth Patel",
    "Amit Patel",
    "Harsh Patel",
    "Karan Patel",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListView Demo"),
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //region LISTVIEW
            const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "ListView",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(
              height: 250,
              child: ListView(
                children: [
                  ListTile(
                    leading: CircleAvatar(child: Text("1")),
                    title: Text(students[0]),
                  ),

                  ListTile(
                    leading: CircleAvatar(child: Text("2")),
                    title: Text(students[1]),
                  ),

                  ListTile(
                    leading: CircleAvatar(child: Text("3")),
                    title: Text(students[2]),
                  ),

                  ListTile(
                    leading: CircleAvatar(child: Text("4")),
                    title: Text(students[3]),
                  ),
                ],
              ),
            ),

            const Divider(thickness: 2),

            //endregion

            //region LISTVIEW.BUILDER
            const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "ListView.builder",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(
              height: 350,
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(child: Text("${index + 1}")),
                    title: Text(students[index]),
                    subtitle: Text("Student ${index + 1}"),
                  );
                },
              ),
            ),

            //endregion
          ],
        ),
      ),
    );
  }
}
