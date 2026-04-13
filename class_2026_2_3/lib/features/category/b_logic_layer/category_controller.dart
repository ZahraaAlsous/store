import 'dart:developer';

import 'package:class_2026_2_3/features/category/data_layer/models/category_model.dart';
import 'package:class_2026_2_3/features/category/data_layer/source/category_service.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  // RxList<CategoryModel> = <CategoryModel>[CategoryModel()].obs;
  // RxList<CategoryModel> categories = <CategoryModel>[
  //   CategoryModel(id: 1, name: "Elect", img: "assets/images/elct.jpg"),
  //   CategoryModel(id: 2, name: "Food", img: "assets/images/Apple.jfif"),
  //   CategoryModel(id: 3, name: "watch", img: "assets/images/watch.jpg"),
  //   // for api
  //   CategoryModel(id: 4, name: "watch2", img: "assets/images/watch.jpg"),
  // ].obs;

  CategoryService categoryService = CategoryService();
  RxList<CategoryModel> categories = <CategoryModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getCategory((error) {
      log("Error loading categories: $error");
    });
  }

  Future<void> getCategory(void Function(String e) onError) async {
    isLoading.value = true;

    try {
      // categories.value = await CategoryService.;
      // if (products.value != []) {
      categories.value = await categoryService.allCategories();
      isLoading.value = false;

      // }
    } catch (e) {
      isLoading.value = false;
      onError(e.toString());
    }
  }
}
