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
                  itemCount: productController.products.length,
                  itemBuilder: (context, indexP) {
                    return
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
