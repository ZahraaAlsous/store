import 'dart:developer';
import 'package:class_2026_2_3/features/favorit/data_layer/sourse/favorit_service.dart';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:class_2026_2_3/features/product/data_layar/source/product_service.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  FavoriteService favoriteService = FavoriteService();
  // RxList<ProductModel> products = <ProductModel>[
  //   ProductModel(
  //     id: 1,
  //     name: "Apple",
  //     price: 1000,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Apple.jfif",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 2,
  //     name: "Banana",
  //     price: 500,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Banana.jfif",
  //     isFav: false,
  //   ),

  //   ProductModel(
  //     id: 3,
  //     name: "Strawberry",
  //     price: 500,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Strawberry.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 4,
  //     name: "Headphone",
  //     price: 500,
  //     category: CategoryModel(id: 1, name: "Elect"),
  //     img: "assets/images/elc1.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 5,
  //     name: "Avocado",
  //     price: 5000,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Avocado.jfif",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 6,
  //     name: "Watermelon",
  //     price: 2000,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/water.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 7,
  //     name: "Headphone girl",
  //     price: 500,
  //     category: CategoryModel(id: 1, name: "Elect"),
  //     img: "assets/images/elc2.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 8,
  //     name: "Pineapple",
  //     price: 8888,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Pineapple.jfif",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 9,
  //     name: "Watch man",
  //     price: 3000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch1.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 10,
  //     name: "Watch woman",
  //     price: 10000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 11,
  //     name: "Watch woman",
  //     price: 2000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch3.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 12,
  //     name: "Watch girl",
  //     price: 2000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch4.jpg",
  //     isFav: false,
  //   ),

  //   ProductModel(
  //     id: 13,
  //     name: "Grapes",
  //     price: 2000,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Grapes.jfif",
  //     isFav: false,
  //   ),
  // ].obs;

  // RxList<ProductModel> products = <ProductModel>[
  //   ProductModel(
  //     id: 1,
  //     name: "Apple",
  //     price: 1000,
  //     category: CategoryModel(id: 1, name: "Elect"),
  //     img: "assets/images/Apple.jfif",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 2,
  //     name: "Banana",
  //     price: 500,
  //     category: CategoryModel(id: 4, name: "watch2"),
  //     img: "assets/images/Banana.jfif",
  //     isFav: false,
  //   ),

  //   ProductModel(
  //     id: 3,
  //     name: "Strawberry",
  //     price: 500,
  //     category: CategoryModel(id: 4, name: "watch2"),
  //     img: "assets/images/Strawberry.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 4,
  //     name: "Headphone",
  //     price: 500,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/elc1.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 5,
  //     name: "Avocado",
  //     price: 5000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/Avocado.jfif",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 6,
  //     name: "Watermelon",
  //     price: 2000,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/water.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 7,
  //     name: "Headphone girl",
  //     price: 500,
  //     category: CategoryModel(id: 1, name: "Elect"),
  //     img: "assets/images/elc2.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 8,
  //     name: "Pineapple",
  //     price: 8888,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Pineapple.jfif",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 9,
  //     name: "Watch man",
  //     price: 3000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch1.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 10,
  //     name: "Watch woman",
  //     price: 10000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 11,
  //     name: "Watch woman",
  //     price: 2000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch3.jpg",
  //     isFav: false,
  //   ),
  //   ProductModel(
  //     id: 12,
  //     name: "Watch girl",
  //     price: 2000,
  //     category: CategoryModel(id: 3, name: "watch"),
  //     img: "assets/images/watch4.jpg",
  //     isFav: false,
  //   ),

  //   ProductModel(
  //     id: 13,
  //     name: "Grapes",
  //     price: 2000,
  //     category: CategoryModel(id: 2, name: "Food"),
  //     img: "assets/images/Grapes.jfif",
  //     isFav: false,
  //   ),
  // ].obs;

  RxList<ProductModel> products = <ProductModel>[].obs;
  RxList<ProductModel> favorits = <ProductModel>[].obs;

  Rx<int?> selectedCategoryId = Rx<int?>(null);
  RxBool isSort = false.obs;
  Rx<int?> selectedCategoryIdSearch = Rx<int?>(null);
  RxBool isSortSearch = false.obs;
  RxString inputSearch = "".obs;
  ProductService productService = ProductService();
  RxList<ProductModel> searchResults = <ProductModel>[].obs;

  Rx<int?> filterCategoryId = Rx<int?>(null);
  RxString filterSearch = "".obs;
  RxString filterOrderBy = "".obs;
  RxString filterOrder = "asc".obs;

  Rx<int?> minPriceFilter = Rx<int?>(null);
  Rx<int?> maxPriceFilter = Rx<int?>(null);

  // old before api
  // void isFavYes(ProductModel product) {
  //   product.isFav = !product.isFav;
  //   log("message");
  //   products.refresh();
  // }

  Future<void> applyFilters() async {
    await getProducts(
      categoryId: filterCategoryId.value,
      name: filterSearch.value.isEmpty ? null : filterSearch.value,
      order_by: filterOrderBy.value.isEmpty ? null : filterOrderBy.value,
      order: filterOrder.value.isEmpty ? null : filterOrder.value,
      price_from: minPriceFilter.value,
      price_to: maxPriceFilter.value,
    );
  }

  RxBool isLoading = false.obs;

  // Future<void> getProducts(int? categoryId, void Function(String e) onError) async {
  Future<void> getProducts({
    int? categoryId,
    String? name,
    String? order_by,
    String? order,
    int? price_from,
    int? price_to,
  }) async {
    // bool isLaoding = false;
    isLoading.value = true;

    try {
      products.value = await productService.allProducts(
        categoryId: categoryId,
        name: name,
        order: order,
        order_by: order_by,
        price_from: price_from,
        price_to: price_to,
      );
      // if (products.value != []) {
      isLoading.value = false;
      // }
    } catch (e) {
      isLoading.value = false;

      // onError(e.toString());
    }
  }

  void Favorite(ProductModel product, void Function(String e) onError) {
    if (product.isFav) {
      // edit
      // Get.snackbar("title", "delete Favorit");
      deleteFavorite(product.id, onError);
      product.isFav = !product.isFav;
      products.refresh();
    } else {
      isFavorite(product.id, onError);
      // edit
      product.isFav = !product.isFav;
      products.refresh();
    }
  }

  void isFavorite(int productId, void Function(String e) onError) async {
    try {
      await favoriteService.favorite(productId);
    } catch (e) {
      onError(e.toString());
    }
  }

  void deleteFavorite(int productId, void Function(String e) onError) async {
    try {
      await favoriteService.favorite_delete(productId);
      favorits.removeWhere((e) => e.id == productId);
      favorits.refresh();
    } catch (e) {
      onError(e.toString());
    }
  }

  List<ProductModel> howFav() {
    return products.where((p) => p.isFav == true).toList();
  }

  Future<void> showFavorit(void Function(String e) onError) async {
    try {
      favorits.value = await favoriteService.showFavorit();
    } catch (e) {
      log(e.toString());
      onError(e.toString());
      // return [];
    }
  }

  List<ProductModel> selectCategory(
    selectedCategoryId,
    List<ProductModel> products,
  ) {
    return products.where((e) => e.category!.id == selectedCategoryId).toList();
  }

  void sortByPrice(List<ProductModel> products) {
    products.sort((a, b) => a.price.compareTo(b.price));
    log(products.toString());
  }

  List<ProductModel> viewProducts() {
    List<ProductModel> result = List.from(products);

    if (inputSearch != "") {
      searchProduct();
      result = searchResults;
    }

    if (selectedCategoryId.value != null) {
      result = selectCategory(selectedCategoryId.value, result);
    }

    if (isSort.value) {
      sortByPrice(result);
    }

    return result;
  }

  // void searchProduct() {
  //   if (inputSearch.value.trim().isEmpty) {
  //     searchResults.value = [];
  //   } else {
  //     searchResults.value = products
  //         .where(
  //           (e) => e.name!.toLowerCase().contains(
  //             inputSearch.value.trim().toLowerCase(),
  //           ),
  //         )
  //         .toList();
  //     if (selectedCategoryIdSearch.value != null) {
  //       searchResults.value = selectCategory(
  //         selectedCategoryIdSearch.value,
  //         searchResults,
  //       );
  //     }
  //     if (isSortSearch.value) {
  //       sortByPrice(searchResults);
  //     }
  //   }
  // }

  void searchProduct() {
    List<ProductModel> result = List.from(products);

    if (inputSearch.value.trim().isNotEmpty) {
      result = result
          .where(
            (e) => e.name!.toLowerCase().contains(
              inputSearch.value.trim().toLowerCase(),
            ),
          )
          .toList();
    }

    if (selectedCategoryIdSearch.value != null) {
      result = selectCategory(selectedCategoryIdSearch.value, result);
    }

    if (isSortSearch.value) {
      sortByPrice(result);
    }

    searchResults.value = result;
  }

  void clearSearchResults() {
    searchResults.clear();
  }


Rx<ProductModel?> selectedProduct = Rx<ProductModel?>(null);
  RxBool isLoadingDetails = false.obs;
Future<void> showProduct(int productId) async {
    isLoadingDetails.value = true;
    try {
      final product = await productService.showProduct(productId);
      selectedProduct.value = product;
    } catch (e) {
      log(e.toString());
      Get.snackbar("Error", "Failed to load product");
    } finally {
      isLoadingDetails.value = false;
    }
  }
}

// clean search list
