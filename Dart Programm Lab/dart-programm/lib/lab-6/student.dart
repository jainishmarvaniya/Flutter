// WAP to create a Student class with data members and member functions.
import 'dart:io';

class Student {
  String? Name;
  int? Rollno;

   Student(String name,int Rollno){
      this.Name= name;
      this.Rollno=Rollno;
   }

   void display(){
     print("Name is:${this.Name}");
     print("RollNo is:${this.Rollno}");
   }
}
void main(){
     Student s1= Student("jainish",603);
     s1.display();
}