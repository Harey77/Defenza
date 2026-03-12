class UserModel {
  final String id;
  final String name;
  final String phone;
  final int age;
  final String gender;
  final String medicalInfo;
  final String? photoUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.age,
    required this.gender,
    required this.medicalInfo,
    this.photoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'],
    name: json['name'],
    phone: json['phone'],
    age: json['age'],
    gender: json['gender'],
    medicalInfo: json['medicalInfo'],
    photoUrl: json['photoUrl'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'age': age,
    'gender': gender,
    'medicalInfo': medicalInfo,
    'photoUrl': photoUrl,
  };
}

