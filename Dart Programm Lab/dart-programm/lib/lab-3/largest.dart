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

  int largest=l1[0];
  int smallest=l1[0];

  for(int i=0;i<l1.length;i++){
      if(largest<l1[i]){
         largest=l1[i];
      }
      if(smallest>l1[i]){
         smallest=l1[i];
      }
  }

  print("Smallest Element is:$smallest");
  print("Largest Element is:$largest");
}