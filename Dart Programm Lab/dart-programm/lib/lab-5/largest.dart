//WAP to pass List as parameter in function and return largest element from List.
import 'dart:io';

void largest(List<int> l1){
   int largest=l1[0];

   for(int i=0;i<l1.length;i++){
        if(largest<l1[i]){
          largest= l1[i];
        }
   }

   print("Largest is:$largest");
}
void main(){
  stdout.write("Enter the Size Of List:");
  int n= int.parse(stdin.readLineSync()!);

  List<int> l1=[];

  stdout.write("Enter the Element of List:");
  for(int i=0;i<n;i++){
    int data= int.parse(stdin.readLineSync()!);
    l1.add(data);
  }

  largest(l1);

}