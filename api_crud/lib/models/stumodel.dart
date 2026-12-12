class Student{
   final String? id;
   final String name;
   final int age;
   final String email;
   final String img;
   Student({this.id,required this.name,required this.age,required this.email,required this.img});

   // Map/ JSON -> Student Object
   factory Student.fromJson(Map<String, dynamic> json) {
     return Student(
         id: json['id'],
         name: json['StuName'],
         age: json['stuAge'],
         email: json['stuEmail'],
         img: json['stuimg']
     );
   }

   //Student Object->Map
   Map<String,dynamic> toJson(){
        return {"id":id,"name":name,"age":age,"email":email,"img":img};
   }

}