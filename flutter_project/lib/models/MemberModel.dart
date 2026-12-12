class Member{
   final int? id;
   final String name;
   final String email;
   final String phone;
   final String dob;
   final String? country;
   final String? state;
   final String? city;
   final String gender;
   final String hobbies;
   final int isFavorite;

   Member({
     this.id,
     required this.name,
     required this.email,
     required this.phone,
     required this.dob,
     required this.country,
     required this.state,
     required this.city,
     required this.gender,
     required this.hobbies,
     this.isFavorite = 0,});

   Map<String, dynamic> toMap() {
     var map = <String, dynamic>{
       'name': name,
       'email': email,
       'phone': phone,
       'dob': dob,
       'country': country,
       'state': state,
       'city': city,
       'gender': gender,
       'hobbies': hobbies,
       'isFavorite': isFavorite,
     };
     if (id != null) {
       map['id'] = id;
     }
     return map;
   }

   factory Member.fromMap(Map<String, dynamic> map) {
     return Member(
       id: map['id'],
       name: map['name'] ?? '',
       email: map['email'] ?? '',
       phone: map['phone'] ?? '',
       dob: map['dob'] ?? '',
       country: map['country'],
       state: map['state'],
       city: map['city'],
       gender: map['gender'] ?? 'Male',
       hobbies: map['hobbies'] ?? '',
       isFavorite: map['isFavorite'] ?? 0,
     );
   }
}