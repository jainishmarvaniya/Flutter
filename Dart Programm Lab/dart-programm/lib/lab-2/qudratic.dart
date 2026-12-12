import 'dart:io';
import 'dart:math';
void main(){
  stdout.write("Enter the Number a:");
  double a= double.parse(stdin.readLineSync()!);

  stdout.write("Enter the Number b:");
  double b= double.parse(stdin.readLineSync()!);

  stdout.write("Enter the Number c:");
  double c = double.parse(stdin.readLineSync()!);

  double sq;

  sq= pow(b,2) as double;

  double d;

  d= sq-(4*a*c);

  double r1= ((-b)+sqrt(d))/(2*a);
  double r2= ((-b)-sqrt(d))/(2*a);

  print("First Root is:$r1");
  print("Second Root is:$r2");


}