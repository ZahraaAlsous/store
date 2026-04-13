import 'dart:developer';
import 'package:class_2026_2_3/features/auth/data_layer/sourse/auth_service.dart';
import 'package:class_2026_2_3/features/cart/data_layar/models/cart_model.dart';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:dio/dio.dart';

class CartService {
  final AuthService authService = AuthService();
  Dio dio = Dio();
  String path = "https://training.tamkeen-dev.com/herafi/public/api/cart";

  // add product
  Future<bool> store(
    int product_id,
    // int product_variant_id,
    int quantity,
  ) async {
    try {
      // String token = "778|FMD9FOFmSliKu5YtKJK4sviVVGE3keSy0mohWjtlf5f9f13b";
      String token = authService.box.read("token");

      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/cart",
        data: {
          "product_id": product_id,
          // "product_variant_id": product_variant_id,
          "quantity": quantity,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            "Accept": "application/json",
          },
        ),
      );
      log(
        "==========================================Store product *make cart* OK" +
            response.statusCode.toString(),
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      log(
        "********************************Store product *make cart* ERROR" +
            e.response!.statusCode.toString(),
      );
      log(e.response!.data["message"]);
      throw e.response!.data["message"];
    }
  }

  Future<List<CartModel>> AllProductsInCart() async {
    String token = authService.box.read("token");

    try {
      Response response = await dio.get(
        path,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            "Accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        log(
          "==========================================View CART  OK" +
              response.statusCode.toString(),
        );
        log(response.data["data"].toString());

        return CartModel.listFromJson(response.data);
      } else {
        log(
          "==========================================View CART  TRY" +
              response.statusCode.toString(),
        );

        throw Exception(
          'Failed to load carts. Status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      log(
        "==========================================View CART  ERROR" +
            e.response!.statusCode.toString(),
      );

      throw e.response!.data["message"];
    }
  }
}
