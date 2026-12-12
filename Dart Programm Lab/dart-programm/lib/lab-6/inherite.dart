//WAP to demonstrate single inheritance using Person and Student classes.

class Person{
    String? name;
    int? age;

    Person(String name,int age){  
        this.name=name;
        this.age=age;
    }
}

class Student extends Person{
     int? Rollno;

     Student(super.name,super.age,int Rollno){
         this.Rollno=Rollno;
     }

     void display(){
         print("Name is:$name");
         print("Age is:$age");
         print("RollNo is:$Rollno");

     }
}

void main(){
    Student s1= Student("jainish",19,603);
    s1.display();
}