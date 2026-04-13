import 'package:class_2026_2_3/features/category/data_layer/models/category_model.dart';

class ProductModel {
  int id;
  String name;
  String img;
  String? description;
  bool isFav;
  int price;
  CategoryModel? category;
  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.category,
    required this.img,
    required this.isFav,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      name: json["name"],
      price: json["price"] ,
      category: json["category"] != null
          ? CategoryModel.fromJson(json["category"])
          : null,
      img: json["image"],
      description: json["description"],
      isFav: json["is_favorite"],
    );
  }

  static List<ProductModel> listFromJson(Map<String, dynamic> json) {
    List<ProductModel> products = [];
    for (var item in json["data"]) {
      products.add(ProductModel.fromJson(item));
    }
    return products;
  }
  static List<ProductModel> favoriteListFromJson(Map<String, dynamic> json) {
    List<ProductModel> products = [];
    for (var item in json["data"]) {
      products.add(ProductModel.fromJson(item["product"]));
    }
    return products;
  }
}
