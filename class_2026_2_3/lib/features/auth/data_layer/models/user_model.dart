class UserModel {
  int id;
  String? name;
  String? email;
  String phone;
  String? image;
  String? token;
  UserModel({
    required this.id,
    this.name,
    this.email,
    required this.phone,
    this.image,
    this.token,
  });
}
