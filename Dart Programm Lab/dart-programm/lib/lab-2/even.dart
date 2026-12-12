import 'dart:io';

void main(){

  stdout.write("Enter the Number:");
  int num= int.parse(stdin.readLineSync()!);

  String res= (num%2==0)?"Even Number":"Odd Number";

  print(res);
}