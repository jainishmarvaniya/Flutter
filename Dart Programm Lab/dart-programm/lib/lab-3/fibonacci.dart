import 'dart:io';

void main(){
  stdout.write("Enter the Number:");
  int n= int.parse(stdin.readLineSync()!);

  int a=0,b=1,next;

  print("Fibonacci Series: \n");
  for(int i=1;i<=n;i++){
      print(a);
      next=a+b;
      a=b;
      b=next;
  }

}