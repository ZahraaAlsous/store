import 'package:class_2026_2_3/common/widgets/app_card_product.dart';
import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoritPage extends StatefulWidget {

  FavoritPage({super.key});

  @override
  State<FavoritPage> createState() => _FavoritPageState();
}

class _FavoritPageState extends State<FavoritPage> {
  ProductController productController = Get.put(ProductController());

  CartController cartController = Get.put(CartController());
@override
  void initState() {
    productController.showFavorit((e) {
      Get.snackbar("message", e);
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 500,
            child: Obx(
              () => GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                  childAspectRatio: 1,
                ),
                itemCount: productController.favorits.length,
                itemBuilder: (context, indexP) {
                  return
                AppCardProduct(product: productController.favorits[indexP],);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
