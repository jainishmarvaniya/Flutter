import 'package:flutter/material.dart';

class Tabbardemo extends StatefulWidget {
  const Tabbardemo({super.key});

  @override
  State<Tabbardemo> createState() => _TabbardemoState();
}

class _TabbardemoState extends State<Tabbardemo> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length:3,
        child:Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  title:Text("Du"),
                  expandedHeight:200,
                  backgroundColor: Colors.blue,
                  bottom: TabBar(
                      labelColor: Colors.white,
                      dividerColor: Colors.blue,
                      unselectedLabelColor: Colors.pink,
                      indicatorColor: Colors.white,
                      indicatorSize:TabBarIndicatorSize.label,
                      indicatorAnimation: TabIndicatorAnimation.linear,
                      tabs: [
                        Tab(text: "Home",icon: Icon(Icons.home),),
                        Tab(text: "Profile",icon: Icon(Icons.person),),
                        Tab(text: "Setting",icon: Icon(Icons.settings),),
                      ]),
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    expandedTitleScale: 5,
                    background: FlutterLogo(),
                  ),
                )
              ];
            },
            body:TabBarView(children: [
              Center(child: Text("Home")),
              Center(child: Text("Profile")),
              Center(child: Text("Setting")),
            ]),

          ),
        )
    );
  }
}
