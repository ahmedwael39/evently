class UserModel {
  String id;

  String email;
  String name;
  UserModel({required this.id, required this.email, required this.name});

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'name': name,
  };
 UserModel.fromJson(Map<String, dynamic> json):this(
    email: json['email'],
    id: json['id'],

    name: json['name'],
  );
}
