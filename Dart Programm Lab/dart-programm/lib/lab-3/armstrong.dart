import 'dart:io';
import 'dart:math';
void main(){

  stdout.write("Enter the Number:");
   int n= int.parse(stdin.readLineSync()!);

  int temp=n,count=0,rem,sum=0,arm=n;

  while(n!=0){
     rem=n%10;
     count+=1;
     n=(n/10).floor();
  }
  rem=0;
  while(temp!=0){
      rem=temp%10;
      sum=sum+pow(rem,count) as int;
      temp=(temp/10).floor();
  }


  if(arm==sum){
      print("$arm is Armstrong Number");
  }
  else{
    print("$arm is Not Armstrong Number");
  }

}