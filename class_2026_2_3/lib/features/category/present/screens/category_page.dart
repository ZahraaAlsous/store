import 'dart:developer';

import 'package:class_2026_2_3/common/widgets/app_card_product.dart';
import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:class_2026_2_3/features/category/b_logic_layer/category_controller.dart';
import 'package:class_2026_2_3/features/category/present/widgets/app_title_widget.dart';
import 'package:class_2026_2_3/features/category/present/widgets/card_category_widget.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryPage extends StatefulWidget {
  CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  CategoryController categoryController = Get.put(CategoryController());

  ProductController productController = Get.put(ProductController());
  // final ProductController productController = Get.find();

  CartController cartController = Get.put(CartController());
  final _formKey = GlobalKey<FormState>();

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
            //.......... Search
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: SizedBox(
            //     width: MediaQuery.of(context).size.width * 0.90,
            //     child: TextFormField(
            //       onTap: () {
            //         productController.clearSearchResults();
            //         // productController.searchProduct().clear();
            //         Navigator.of(context).push(
            //           MaterialPageRoute(builder: (context) => SearchPage()),
            //         );
            //       },
            //       readOnly: true,
            //       textInputAction: TextInputAction.search,
            //       onFieldSubmitted: (value) {
            //         productController.inputSearch.value = value;
            //         log("search");

            //       },
            //       decoration: InputDecoration(
            //         border: OutlineInputBorder(),
            //         hintText: "Search",
            //         suffixIcon: Icon(Icons.search),
            //       ),
            //     ),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.90,

                child: TextFormField(
                  textInputAction: TextInputAction.search,

                  onFieldSubmitted: (value) {
                    // productController.inputSearch.value = value;
                    // productController.searchProduct();
                    // productController.getProducts(name: value.trim());
                    productController.filterSearch.value = value.trim();
                    productController.applyFilters();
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

            // SizedBox(
            //   height: 200,
            //   child:
            //   Obx(
            //     () =>
            //     ListView.builder(
            //       itemCount: productController.searchProduct().length,
            //       itemBuilder: (context, index) {
            //         return Text(
            //           productController.searchProduct()[index].name,
            //         );
            //       },
            //     ),
            //   ),
            // ),

            // ............ Categories
            AppTitleWidget(title: "Categories", seeIcon: false),

            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 10),
              scrollDirection: Axis.horizontal,
              child: Obx(
                () => Row(
                  children: [
                    SizedBox(
                      height: 80,
                      child: CardCategoryWidget(
                        categoryImg: "assets/images/all.png",
                        categoryName: "All",
                        onTap: () {
                          // productController.selectedCategoryId.value = null;
                          productController.filterCategoryId.value = null;
                          productController.applyFilters();
                        },
                      ),
                    ),

                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: categoryController.categories.length,
                        itemBuilder: (context, index) {
                          return CardCategoryWidget(
                            categoryImg:
                                categoryController.categories[index].img!,
                            categoryName:
                                categoryController.categories[index].name,

                            onTap: () {
                              // productController.selectedCategoryId?.value =
                              //     categoryController.categories[index].id;
                              // productController.getProducts(
                              //   categoryId: categoryController.categories[index].id
                              // );
                              productController.filterCategoryId.value =
                                  categoryController.categories[index].id;
                              productController.applyFilters();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            AppTitleWidget(title: "Products", seeIcon: false),
            Row(
              children: [
                Obx(
                  () => DropdownButton(
                    value: productController.filterOrderBy.value.isEmpty
                        ? null
                        : productController.filterOrderBy.value,
                    items: const [
                      DropdownMenuItem(value: "name", child: Text("name")),
                      DropdownMenuItem(value: "price", child: Text("price")),
                      DropdownMenuItem(
                        value: "created_at",
                        child: Text("created_at"),
                      ),
                      DropdownMenuItem(
                        value: "most_purchased",
                        child: Text("most_purchased"),
                      ),
                    ],
                    onChanged: (value) {
                      productController.filterOrderBy.value = value!;
                      productController.applyFilters();
                    },
                  ),
                ),
                Obx(
                  () => IconButton(
                    onPressed: () {
                      if (productController.filterOrder.value == "asc") {
                        productController.filterOrder.value = "desc";
                      } else {
                        productController.filterOrder.value = "asc";
                      }

                      productController.applyFilters();
                    },
                    icon: Icon(
                      productController.filterOrder.value == "asc"
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      color: ThemeColor.thirdColor,
                    ),
                  ),
                ),
              ],
            ),

            Form(
              key: _formKey,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(hintText: "Min Price"),
                      onChanged: (value) {
                        productController.minPriceFilter.value = int.tryParse(
                          value,
                        );
                      },
                      validator: (value) {
                        if (value != null &&
                            value.isNotEmpty &&
                            int.tryParse(value)! < 0) {
                          return "The price from field must be at least 0.";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(hintText: "Max Price"),
                      onChanged: (value) {
                        productController.maxPriceFilter.value = int.tryParse(
                          value,
                        );
                      },
                      validator: (value) {
                        if (value != null &&
                            value.isNotEmpty &&
                            int.tryParse(value)! < 0) {
                          return "The price to field must be at least 0.";
                        }
                        return null;
                      },
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.filter_alt),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if ((productController.minPriceFilter.value != null &&
                                productController.maxPriceFilter.value !=
                                    null) &&
                            (productController.minPriceFilter.value! >
                                productController.maxPriceFilter.value!)) {
                          Get.snackbar(
                            "Error",
                            "Min price can't be greater than max price",
                          );
                          return;
                        }

                        productController.applyFilters();
                      }
                    },
                  ),
                ],
              ),
            ),
            Obx(() {
              if (productController.isLoading == true) {
                return CircularProgressIndicator();
              }

              return GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5,
                  childAspectRatio: 1,
                ),
                itemCount:
                    // productController
                    //     .selectCategory(
                    //       productController.selectedCategoryId.value,
                    //     )
                    //     .length,
                    // productController.viewProducts().length,
                    productController.products.length,
                // productController.searchResults.length,
                // productController.products.length,
                itemBuilder: (context, indexP) {
                  return AppCardProduct(
                    product: productController.products[indexP],
                  );
                },
              );
            }),

            // ),
          ],
        ),
      ),
    );
  }
}
