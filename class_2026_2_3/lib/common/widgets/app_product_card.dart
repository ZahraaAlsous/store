import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:class_2026_2_3/features/category/data_layer/models/category_model.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppProductCard extends StatelessWidget {
  Rx<ProductModel> product = Rx(
    ProductModel(
      id: 0,
      name: "",
      img: "",
      category: CategoryModel(id: 0, name: "", img: ""),
      isFav: false,
      price: 0,
    ),
  );
  CartController cartController = Get.put(CartController());
  ProductController productController = Get.put(ProductController());
  AppProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: AlignmentGeometry.bottomCenter,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(product.value.img!)),
      ),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 50,
            child: Column(
              children: [
                Text(product.value.name!),
                Text(product.value.category!.name),
              ],
            ),
          ),
          IconButton(
            onPressed: () => cartController.addToCart(
              product.value,
              () {
                Get.snackbar("Add", "Add Product is Done");
              },
              (e) {
                Get.snackbar("Message", e);
              },
            ),
            icon: Icon(Icons.shopping_cart),
          ),

          Obx(
            () => IconButton(
              onPressed: () {
                // old before api
                // productController.isFavYes(product.value);
                productController.Favorite(product.value, (e) {
                  Get.snackbar("Message", e);
                });
              },
              icon: Icon(
                product.value.isFav ? Icons.favorite : Icons.favorite_border,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
