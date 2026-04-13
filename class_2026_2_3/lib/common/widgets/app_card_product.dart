import 'package:class_2026_2_3/common/widgets/app_icon_button.dart';
import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:class_2026_2_3/features/product/present/product_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppCardProduct extends StatelessWidget {
  // int indexP;
  ProductModel product;
  ProductController productController = Get.put(ProductController());
  CartController cartController = Get.put(CartController());
  AppCardProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => ProductDetailsPage(productId: product.id));
      },
      child: Container(
        alignment: AlignmentGeometry.bottomCenter,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(product.img!),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 3, 14, 37).withOpacity(0.5),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    product.name!,
                    style: TextStyle(color: ThemeColor.thirdColor),
                  ),
                  Text(
                    product.price.toString(),
                    style: TextStyle(color: ThemeColor.thirdColor),
                  ),
                ],
              ),

              Row(
                children: [
                  // IconButton(
                  //   onPressed: () => cartController.addToCart(
                  //     productController.viewProducts()[indexP],
                  //   ),
                  //   icon: Icon(Icons.shopping_cart),
                  // ),
                  AppIconButton(
                    icon: Icons.shopping_cart,
                    onPressed: () {
                      cartController.addToCart(
                        product,
                        () {
                          Get.snackbar("Add", "Add Product is Done");
                        },
                        (e) {
                          Get.snackbar("Message", e);
                        },
                      );
                    },
                  ),

                  // Obx(
                  //   () =>
                  AppIconButton(
                    icon: product.isFav
                        ? Icons.favorite
                        : Icons.favorite_border,
                    onPressed: () {
                      // old before api
                      // productController.isFavYes(
                      //   product,
                      // );

                      productController.Favorite(product, (e) {
                        Get.snackbar("Message", e);
                      });
                    },
                  ),

                  //  IconButton(
                  //   onPressed: () {
                  //     productController.isFavYes(
                  //       productController.viewProducts()[indexP],
                  //     );
                  //   },
                  //   icon: Icon(
                  //     productController.viewProducts()[indexP].isFav
                  //         ? Icons.favorite
                  //         : Icons.favorite_border,
                  //   ),
                  // ),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
