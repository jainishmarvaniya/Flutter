import 'dart:convert';

import 'package:api_crud/models/stumodel.dart';
import 'package:http/http.dart' as http;

class Stuservice {
   static const String baseurl= "https://687e1d6bc07d1a878c315a6c.mockapi.io/student";

   Future<List<Student>> getStudents() async{
        final res= await http.get(Uri.parse(baseurl));

        if(res.statusCode== 200){
           List<dynamic> data= jsonDecode(res.body);

           return data.map((stu)=> Student.fromJson(stu)).toList();
        }
        else{
            throw Exception("Failed to Load Student");
        }
   }

   Future<void> deleteStudents(String id) async {
       final res= await http.delete(Uri.parse("$baseurl/$id"));

       if(res.statusCode == 200){
           return;
       }
       else{
           throw Exception("Failed to delete Student");
       }
   }

   Future<void> insertStudent(Student stu) async {
       final res= await http.post(Uri.parse(baseurl),
          headers: {'content-type':'application/json'},
          body: jsonEncode(stu.toJson())
       );

       if(res.statusCode == 200){
         return;
       }
       else{
         throw Exception("Failed to insert Student");
       }
   }

   Future<void> UpdateStudent(Student stu,String id) async {
     final res= await http.put(Uri.parse("$baseurl/$id"),
         headers: {'content-type':'application/json'},
         body: jsonEncode(stu.toJson())
     );

     if(res.statusCode == 200){
       return;
     }
     else{
       throw Exception("Failed to insert Student");
     }
   }
}