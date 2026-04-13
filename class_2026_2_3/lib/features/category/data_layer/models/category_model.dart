class CategoryModel {
  int id;
  String name;
  String? img;
  CategoryModel({required this.id, required this.name, this.img});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json["id"],
      name: json["name"],
      img: json["image"],
    );
  }

  static List<CategoryModel> listFromJson(Map<String, dynamic> json) {
    List<CategoryModel> categories = [];
    for (var item in json["data"]) {
      categories.add(CategoryModel.fromJson(item));
    }
    return categories;
  }
}
