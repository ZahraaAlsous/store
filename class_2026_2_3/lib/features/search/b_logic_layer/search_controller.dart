
import 'dart:developer';

import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:get/get.dart';

class SearchController extends GetxController {
  ProductController productController = Get.put(ProductController());
  Rx<int?> selectedCategoryIdSearch = Rx<int?>(null);
  RxBool isSortSearch = false.obs;
  RxString inputSearch = "".obs;
  RxList<ProductModel> searchResults = <ProductModel>[].obs;

  // List<ProductModel> searchProduct() {
  //   // if (inputSearch == null || inputSearch!.value.trim().isEmpty) {
  //   //   return [];
  //   // }
  //   // return products.where((e) => e.name == inputSearch!.value.trim()).toList();
  //   if (inputSearch.value.trim().isEmpty) {
  //     return [];
  //   }
  //   List<ProductModel> productsSearch = products
  //       .where((e) => e.name.contains(inputSearch.value.trim()))
  //       .toList();
  //   return productsSearch;
  // }

  // void searchProduct() {
  //   if (inputSearch.value.trim().isEmpty) {
  //     searchResults.value = [];
  //   } else {
  //     searchResults.value = products
  //         .where((e) => e.name.contains(inputSearch.value.trim()))
  //         .toList();
  //       if (selectedCategoryIdSearch.value != null) {

  //         searchResults.value = searchResults
  //             .where((e) => e.category.id == selectedCategoryIdSearch.value)
  //             .toList();

  //         if(isSortSearch.value){
  //           sortByPrice(searchResults);
  //         }
  //   }}
  // }
  void searchProduct() {
    if (inputSearch.value.trim().isEmpty) {
      searchResults.value = [];
      return;
    }

    List<ProductModel> result = productController.products
        .where((e) => e.name!.contains(inputSearch.value.trim()))
        .toList();

    if (selectedCategoryIdSearch.value != null) {
      result = result
          .where((e) => e.category!.id == selectedCategoryIdSearch.value)
          .toList();
    }

    if (isSortSearch.value) {
      result.sort((a, b) => a.price.compareTo(b.price));
      log("sort cont");
    }

    searchResults.value = result;
  }

  void clearSearchResults() {
    searchResults.clear();
  }
}


