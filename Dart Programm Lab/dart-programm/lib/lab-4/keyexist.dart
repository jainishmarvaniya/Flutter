//WAP to check whether a given key exists in Map or not.
import 'dart:io';

void main(){
  Map<String,dynamic> stu= {
    "Name":"jainish",
    "Java":"80",
    "C":"90",
    "Python":"100"
  };

  dynamic key;
  stdout.write("Enter the Key:");
  key= stdin.readLineSync()!;

  bool ans=stu.containsKey(key);

  if(ans){
     print("$key is Exist in Map");
  }
  else{
    print("$key is Not Exist in Map");
  }

}