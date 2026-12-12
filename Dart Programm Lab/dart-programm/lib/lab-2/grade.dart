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

  if(p>=90){
     print("Grade is A");
  }
  else if(p>=70){
    print("Grade is B");
  }
  else if(p>=50){
    print("Grade is C");
  }
  else if(p>=35){
    print("Grade is D");
  }
  else{
      print("Fail");
  }
}