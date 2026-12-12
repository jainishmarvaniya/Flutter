class Student {
    final int id;
    final String name;
    final int age;

    Student({required this.id,required this.name,required this.age});

    //database ne data send karvo database return map and user return object
    Map<String,dynamic> tojson(Student student){
        return {
           'id':student.id,
           'name':student.name,
           'age':student.age
        };
    }

    //database mathi data retrive mate object ma convert kariyo
    factory Student.fromJson(Map<String,dynamic> map){
        return Student(id:map['id'],name: map['name'], age:map['age']);
    }
}