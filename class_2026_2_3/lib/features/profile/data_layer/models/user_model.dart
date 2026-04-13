class UserModel {
  int id;
  String name;
  String email;
  String phone;
  String? img;

  UserModel({
    required this.id,
    required this.email,
     this.img,
    required this.name,
    required this.phone,
  });

  factory  UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      email: json["email"],
      img: json["image"] ?? "",
      name: json["name"],
      phone: json["phone"],
    );
  }
}
