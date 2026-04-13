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
                // itemCount: productController.howFav().length,
                // itemCount: productController.howFav().length,
                itemCount: productController.favorits.length,
                itemBuilder: (context, indexP) {
                  return
                  // Container(
                  //   alignment: AlignmentGeometry.bottomCenter,
                  //   decoration: BoxDecoration(
                  //     image: DecorationImage(
                  //       image: AssetImage(
                  //         productController.howFav()[indexP].img,
                  //       ),
                  //     ),
                  //   ),
                  //   child: Row(
                  //     // crossAxisAlignment: CrossAxisAlignment.end,
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       SizedBox(
                  //         height: 50,
                  //         child: Column(
                  //           children: [
                  //             Text(productController.howFav()[indexP].name),
                  //             Text(
                  //               productController
                  //                   .howFav()[indexP]
                  //                   .category
                  //                   .name,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       Obx(
                  //         () => IconButton(
                  //           onPressed: () {
                  //             productController.isFavYes(
                  //               productController.howFav()[indexP],
                  //             );
                  //             // log("enter");
                  //           },
                  //           icon: Icon(
                  //             productController.howFav()[indexP].isFav
                  //                 ? Icons.favorite
                  //                 : Icons.favorite_border,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // );
                  // Container(
                  //   alignment: AlignmentGeometry.bottomCenter,
                  //   decoration: BoxDecoration(
                  //     image: DecorationImage(
                  //       image: AssetImage(
                  //         productController
                  //             .selectCategory(
                  //               productController.selectedCategoryId.value,
                  //             )[indexP]
                  //             .img,
                  //       ),
                  //     ),
                  //   ),
                  //   child: Row(
                  //     // crossAxisAlignment: CrossAxisAlignment.end,
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       SizedBox(
                  //         height: 50,
                  //         child: Column(
                  //           children: [
                  //             Text(
                  //               productController
                  //                   .selectCategory(
                  //                     productController
                  //                         .selectedCategoryId
                  //                         .value,
                  //                   )[indexP]
                  //                   .name,
                  //             ),
                  //             Text(
                  //               productController
                  //                   .selectCategory(
                  //                     productController
                  //                         .selectedCategoryId
                  //                         .value,
                  //                   )[indexP]
                  //                   .category
                  //                   .name,
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //       IconButton(
                  //         onPressed: () => cartController.addToCart(
                  //           productController.selectCategory(
                  //             productController.selectedCategoryId.value,
                  //           )[indexP],
                  //         ),
                  //         icon: Icon(Icons.shopping_cart),
                  //       ),

                  //       Obx(
                  //         () => IconButton(
                  //           onPressed: () {
                  //             productController.isFavYes(
                  //               productController.selectCategory(
                  //                 productController.selectedCategoryId.value,
                  //               )[indexP],
                  //             );
                  //           },
                  //           icon: Icon(
                  //             productController
                  //                     .selectCategory(
                  //                       productController
                  //                           .selectedCategoryId
                  //                           .value,
                  //                     )[indexP]
                  //                     .isFav
                  //                 ? Icons.favorite
                  //                 : Icons.favorite_border,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // );
                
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
