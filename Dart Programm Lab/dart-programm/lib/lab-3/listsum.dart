import 'dart:io';

void main(){
  stdout.write("Enter the Size Of List:");
  int n= int.parse(stdin.readLineSync()!);

  List<int> l1=[];

  stdout.write("Enter the Element of List:");
  for(int i=0;i<n;i++){
    int data= int.parse(stdin.readLineSync()!);
    l1.add(data);
  }

  int sum=0;
  double avg=0;

  for(int i=0;i<l1.length;i++){
      sum+=l1[i];
  }

  avg=(sum/l1.length);

  print("Sum is:$sum");
  print("Avg is:$avg");
}