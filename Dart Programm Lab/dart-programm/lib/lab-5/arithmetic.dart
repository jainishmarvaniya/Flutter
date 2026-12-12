//WAP to create a function that accepts another function as parameter and performs arithmetic operation.
import 'dart:io';

int add(int a,int b){
   return a+b;
}

int sub(int a,int b){
  return a-b;
}

void calcu(add,sub,Function operation){
    int ans=operation(add,sub);
    print(ans);
}

void main(){
  stdout.write("Enter the a:");
  int a= int.parse(stdin.readLineSync()!);

  stdout.write("Enter the b:");
  int b= int.parse(stdin.readLineSync()!);

  calcu(a,b,add);
  calcu(a,b,sub);
}
