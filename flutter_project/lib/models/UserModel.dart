class UserModel {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String? gender;
  final String? dob;
  final String? country;
  final String? state;
  final String? city;
  final String? hobbies;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.gender,
    this.dob,
    this.country,
    this.state,
    this.city,
    this.hobbies,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'gender': gender ?? 'Male',
      'dob': dob ?? '',
      'country': country ?? '',
      'state': state ?? '',
      'city': city ?? '',
      'hobbies': hobbies ?? '',
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      password: map['password'] ?? '',
      gender: map['gender'] ?? 'Male',
      dob: map['dob'] ?? '',
      country: map['country'] ?? '',
      state: map['state'] ?? '',
      city: map['city'] ?? '',
      hobbies: map['hobbies'] ?? '',
    );
  }
}
