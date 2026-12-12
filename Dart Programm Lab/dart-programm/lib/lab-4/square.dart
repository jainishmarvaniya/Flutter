//WAP to create an arrow function to calculate square of a number.
import 'dart:io';

int square(int a)=> a*a;
void main(){
  int c;
  stdout.write("Enter the c:");
  c= int.parse(stdin.readLineSync()!);

  int ans= square(c);
  print("Square is:$ans");
}