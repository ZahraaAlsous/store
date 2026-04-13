import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';

class CartModel {
  int? id;

  int num;
  ProductModel product;
  int? totalPriceForItem;

  CartModel({
    this.id,
    required this.num,
    required this.product,
    this.totalPriceForItem,
  });

  int totalPriceForProduct(int quantity, int price) {
    return quantity * price;
  }

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final product = ProductModel.fromJson(json["product"]);
    return CartModel(
      id: json["id"],
      num: json["quantity"],
      product: product,
      // totalPriceForItem: totalPriceForProduct(json["quantity"], product.price)
      totalPriceForItem: (product.price * json["quantity"]).toInt(),
    );
  }

  static List<CartModel> listFromJson(Map<String, dynamic> json) {
    List<CartModel> carts = [];
    for (var item in json["data"]) {
      carts.add(CartModel.fromJson(item));
    }
    return carts;
  }
}
