//WAP to create a function with optional positional parameters.
import 'dart:io';

void student(String name,int rollno,[String? city]){
      print("Name is:$name");
      print("RollNo is:$rollno");
      print("City is:$city");
}
void main(){
  stdout.write("Enter the Name:");
  String name= stdin.readLineSync()!;

  stdout.write("Enter the RollNo:");
  int rollno= int.parse(stdin.readLineSync()!);

  student(name, rollno);


}