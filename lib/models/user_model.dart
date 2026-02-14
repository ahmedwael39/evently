class UserModel {
  String id;
  String name;
  String email;
  List<String> favitem;
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.favitem,
  });
  UserModel.fromJson(Map<String, dynamic> json)
    : this(
        name: json['name'],
        favitem: (json['favitem' ]as List).cast<String>(),
        email: json['email'],
        id: json['id'],
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'favitem': favitem,

    'email': email,
    'id': id,
  };
}
