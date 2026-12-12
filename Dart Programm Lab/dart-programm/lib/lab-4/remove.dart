// WAP to add, update and remove elements from a Map.
import 'dart:io';

void main(){
  Map<String,dynamic> stu= {
    "Name":"jainish",
    "Java":"80",
    "C":"90",
    "Python":"100"
  };

   stu['Java']=85;
   print(stu);

   stu['Math']=75;
   print(stu);

   stu.remove('Math');
   print(stu);
}
