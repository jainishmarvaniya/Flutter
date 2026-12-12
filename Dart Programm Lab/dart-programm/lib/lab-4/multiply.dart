//WAP to use map() function to multiply all List elements by 2.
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

  var ans= l1.map((i)=>i*2).toList();

  print(ans);
}