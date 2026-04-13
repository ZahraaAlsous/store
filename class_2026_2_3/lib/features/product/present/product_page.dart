import 'dart:developer';

import 'package:class_2026_2_3/common/widgets/app_card_product.dart';
import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:class_2026_2_3/features/category/b_logic_layer/category_controller.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductPage extends StatefulWidget {
  ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  ProductController productController = Get.put(ProductController());

  CartController cartController = Get.put(CartController());

  CategoryController categoryController = Get.put(CategoryController());

  @override
  void initState() {
    // productController.getProducts((e) {
    //   Get.snackbar("message", e);
    // });
    productController.getProducts();
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    // productController.isSort.value =
                    //     !productController.isSort.value;
                    productController.isSort.value =
                        !productController.isSort.value;
                    productController.viewProducts();
                    log("sort");
                  },

                  icon: Icon(Icons.sort, color: ThemeColor.thirdColor),
                ),

                Obx(
                  () => DropdownButton(
                    value: productController.selectedCategoryIdSearch.value,
                    // hint: Text("Select Category"),
                    items: [
                      DropdownMenuItem(
                        value: null,
                        child: Text("All Categories"),
                      ),
                      ...CategoryController().categories.map(
                        (category) => DropdownMenuItem(
                          value: category.id,
                          child: Text(category.name),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      productController.selectedCategoryId.value = value;
                      productController.viewProducts();
                    },
                  ),
                ),
              ],
            ),

            Obx(() {
              if (productController.isLoading == true) {
                return CircularProgressIndicator();
              } else {
                return GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 2,
                    childAspectRatio: 1,
                  ),
                  // itemCount: productController.viewProducts().length,
                  itemCount: productController.products.length,
                  itemBuilder: (context, indexP) {
                    return
                    // Container(
                    //   alignment: AlignmentGeometry.bottomCenter,
                    //   decoration: BoxDecoration(
                    //     image: DecorationImage(
                    //       image: AssetImage(
                    //         productController.products[indexP].img,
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
                    //             Text(productController.products[indexP].name),
                    //             Text(
                    //               productController
                    //                   .products[indexP]
                    //                   .category
                    //                   .name,
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //       IconButton(
                    //         onPressed: () => cartController.addToCart(
                    //           productController.products[indexP],
                    //         ),
                    //         icon: Icon(Icons.shopping_cart),
                    //       ),
                    //       Obx(
                    //         () => IconButton(
                    //           onPressed: () {
                    //             productController.isFavYes(
                    //               productController.products[indexP],
                    //             );
                    //           },
                    //           icon: Icon(
                    //             productController.products[indexP].isFav
                    //                 ? Icons.favorite
                    //                 : Icons.favorite_border,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // );
                    // AppCardProduct(product: productController.viewProducts()[indexP],);
                    AppCardProduct(product: productController.products[indexP]);
                  },
                );
              }
            }),
          ],
        ),
      ),
    );
  }
}
