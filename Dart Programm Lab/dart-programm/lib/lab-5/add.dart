//WAP to create a function for addition of two numbers and call it from main().
import 'dart:io';

int add(int a,int b){
   return a+b;
}
void main(){
  int c,d;

  stdout.write("Enter the c:");
  c= int.parse(stdin.readLineSync()!);

  stdout.write("Enter the c:");
  d= int.parse(stdin.readLineSync()!);

  int ans= add(c,d);

  print("sum is:$ans");
}