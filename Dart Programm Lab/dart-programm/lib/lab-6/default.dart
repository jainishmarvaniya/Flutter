//WAP to demonstrate default constructor and parameterized constructor.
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
  // Student s2= Student();
  s1.display();
}