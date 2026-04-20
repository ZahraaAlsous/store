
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


