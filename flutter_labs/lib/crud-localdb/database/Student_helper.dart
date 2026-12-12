import 'package:flutter_labs/crud-localdb/models/Studentmodel.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper{
  //region opendatabase
   Future<Database> getDatabase() async{

      return await openDatabase(
        '${getDatabasesPath()}/MyApp.db',
        version: 1,
        onCreate: (db,version) async {
           await db.execute('''
              CREATE TABLE students(
                  id INTEGER PRIMARY KEY AUTOINCREMENT,
                  name TEXT,
                  age INTEGER
              )
           ''');

           await db.insert('students',{'id':1,'name':'Jainish','age':18});
           await db.insert('students',{'id':2,'name':'yash','age':18});
           await db.insert('students',{'id':3,'name':'aryan','age':18});
        }
      );
   }
   //endregion

   //region get all student
   Future<List<Student>> getStudents() async {
       final data= await (await getDatabase()).query('students');

       return data.map((student){
           return Student.fromMap(student);
       },).toList();
   }
   //endregion



}