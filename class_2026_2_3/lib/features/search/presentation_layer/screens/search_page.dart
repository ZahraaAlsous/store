import 'dart:developer';

import 'package:class_2026_2_3/common/widgets/app_card_product.dart';
import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:class_2026_2_3/features/category/b_logic_layer/category_controller.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchPage extends StatefulWidget {

  SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  ProductController productController = Get.put(ProductController());

  CartController cartController = Get.put(CartController());
@override
  void initState() {
    productController.searchProduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.90,

                child: TextFormField(
                  textInputAction: TextInputAction.search,
                  onFieldSubmitted: (value) {
                    productController.inputSearch.value = value;
                    productController.searchProduct();
                    log("search");
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Search",
                    suffixIcon: Icon(Icons.search),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    // productController.isSort.value =
                    //     !productController.isSort.value;
                    productController.isSortSearch.value =
                        !productController.isSortSearch.value;
                    productController.searchProduct();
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
                      productController.selectedCategoryIdSearch.value = value;
                      productController.searchProduct();
                    },
                  ),
                ),
              ],
            ),

            Obx(
              () =>
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 2,
                      crossAxisSpacing: 2,
                      childAspectRatio: 1,
                    ),
                    itemCount:
                        productController.searchResults.length,
                    itemBuilder: (context, index) {
                      return
                      AppCardProduct(
                        product: productController.searchResults[index],
                      );
                    },
                  ),
            ),
            // ),
          ],
        ),
      ),
    );
  }
}
