import 'package:flutter/material.dart';

class ListFutureDemo extends StatefulWidget {
  const ListFutureDemo({super.key});

  @override
  State<ListFutureDemo> createState() => _ListFutureDemoState();
}

class _ListFutureDemoState extends State<ListFutureDemo> {
  Future<List> ListFutureDemo1() async{
    await Future.delayed(Duration(seconds: 3));
    return ['mango','apple','banana','guvava'];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("This is demo of listFuture"),backgroundColor: Colors.red,),
      body: Center(child: FutureBuilder(future: ListFutureDemo1(), builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting)
        {
          return Row(mainAxisAlignment:MainAxisAlignment.center,children: [Text("Loading Please Wait"),SizedBox(width: 5,),CircularProgressIndicator()],);
        }
        return ListView.builder(itemCount: snapshot.data!.length,itemBuilder: (context, index) {
          return ListTile(title: Text(snapshot.data![index]),);
        },);
      },),),
    );
  }
}