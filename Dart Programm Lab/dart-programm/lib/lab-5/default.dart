//WAP to create a function with default parameter values.

import 'dart:io';

void student(String name,int rollno,[String city="Morbi"]){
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