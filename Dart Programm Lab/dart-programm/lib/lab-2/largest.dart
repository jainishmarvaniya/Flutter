import "dart:io";

void main(){

  stdout.write("Enter the Number 1:");
  int num1= int.parse(stdin.readLineSync()!);

  stdout.write("Enter the Number 2:");
  int num2= int.parse(stdin.readLineSync()!);

  stdout.write("Enter the Number 3:");
  int num3= int.parse(stdin.readLineSync()!);

  if(num1>num2){
      if(num1>num3){
         print("$num1 is largest Number ");
      }
      else{
        print("$num3 is largest Number ");
      }
  }
  else{
    if(num2>num3){
      print("$num2 is largest Number ");
    }
    else{
      print("$num3 is largest Number ");
    }
  }
}