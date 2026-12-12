import 'package:flutter/material.dart';

class NestedScrollViewDemo extends StatefulWidget {
  const NestedScrollViewDemo({super.key});

  @override
  State<NestedScrollViewDemo> createState() => _NestedScrollViewDemoState();
}

class _NestedScrollViewDemoState extends State<NestedScrollViewDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
           return [
              SliverAppBar(
                title:Text("Du"),
                expandedHeight:200,
                backgroundColor: Colors.blue,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text("Flutter Logo"),
                  expandedTitleScale: 5,
                  background: FlutterLogo(),
                ),
              )
           ];
        },
        body: ListView.builder(
            itemCount: 30,
            itemBuilder:(context, index) {
              return Padding(
                padding: EdgeInsetsGeometry.all(10.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter the Name",
                    labelText: "Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              );
            },
        ),
      )
    );
  }
}
