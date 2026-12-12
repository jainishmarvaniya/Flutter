class Student{
   final int? id;
   final String name;
   final int age;
   Student({this.id,required this.name,required this.age});


   //convert Student object into Map
   Map<String,dynamic> toMap(){
      return {'id':id,'name':name,'age':age};
   }

   //convert Map into Student object
   factory Student.fromMap(Map<String,dynamic> map){
      return Student(id: map['id'],
           name: map['name'],
           age: map['age']
      );
   }
}