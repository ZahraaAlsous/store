import 'dart:developer';

import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:dio/dio.dart';

class ProductService {
  Dio dio = Dio();
  String path = "https://training.tamkeen-dev.com/herafi/public/api/product";

  Future<List<ProductModel>> allProducts({
    int? categoryId,
    String? name,
    String? order_by,
    String? order,
    int? price_from,
    int? price_to,
  }) async {
    try {
      Response response = await dio.get(
        path,

        queryParameters: {
          if (categoryId != null) "category_id": categoryId,
          if (name != null) "search": name,
          if (order_by != null && order != null) "order": order,
          if (order_by != null && order != null) "order_by": order_by,
          if (price_from != null) "price_from": price_from,
          if (price_to != null) "price_to": price_to,
        },
      );
      if (response.statusCode == 200) {
        // log(response.data["data"].toString());
        log("============================= get products done");
        log(
          "============================= get products filter category id $categoryId",
        );
        log("============================= get products filter search $name");
        return ProductModel.listFromJson(response.data);
      } else {
        log("============================= get products try error");

        throw "sorry the products do not load";
      }
      // return response.statusCode == 200;
    } on DioException catch (e) {
      log("============================= get products error");

      throw e.response!.data["message"];
    }
  }

  Future<ProductModel> showProduct(int productId) async {
    try {
      Response response = await dio.get(path + '/$productId');

      if (response.statusCode == 200) {
        log("============================= get product $productId done");

        return ProductModel.fromJson(response.data["data"]);
      } else {
        log("============================= get product $productId try");

        throw "sorry the product do not load";
      }
    } on DioException catch (e) {
      log("============================= get product $productId ERROR");

      throw e.response!.data["mesaage"];
    }
  }

}
