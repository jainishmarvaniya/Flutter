import 'dart:io';

void main(){
  stdout.write("Enter Marks: ");
  int Math=int.parse(stdin.readLineSync()!);
  int Chemistry=int.parse(stdin.readLineSync()!);
  int English=int.parse(stdin.readLineSync()!);
  int Sanskrit=int.parse(stdin.readLineSync()!);
  int Physics=int.parse(stdin.readLineSync()!);
  double p=((Math+Chemistry+English+Sanskrit+Physics)/500)*100;
  print("percentage is: $p");


  String res= ((p>=90)?"Grade A":((p>=70)?"Grade B":((p>=50)?"Grade C":((p>=35)?"Grade D":"Fail"))));

  print(res);
}