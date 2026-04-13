import 'dart:developer';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class FavoriteService {
  // final AuthService authService = AuthService();
  final box = GetStorage();
  Dio dio = Dio();
  String path = "https://training.tamkeen-dev.com/herafi/public/api/favorite";

  Future<bool> favorite(int productId) async {
    try {
      // String token = "778|FMD9FOFmSliKu5YtKJK4sviVVGE3keSy0mohWjtlf5f9f13b";
      String token = box.read("token");

      Response response = await dio.post(
        path,
        data: {"product_id": productId},
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            "Accept": "application/json",
          },
        ),
      );
      log(
        "==========================================Favorite product OK" +
            response.statusCode.toString(),
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      log(
        "********************************Favorite product ERROR" +
            e.response!.statusCode.toString(),
      );
      log(e.response!.data["message"]);
      throw e.response!.data["message"];
    }
  }

  Future<bool> favorite_delete(int productId) async {
    try {
      String token = box.read("token");

      Response response = await dio.delete(
        '$path/$productId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      log(
        "==========================================Favorite product Delete => OK" +
            response.statusCode.toString(),
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      log(
        "==========================================Favorite product Delete => ERROR" +
            e.response!.statusCode.toString(),
      );
      log(e.response!.data["message"]);
      throw e.response!.data["message"];
    }
  }

  Future<List<ProductModel>> showFavorit() async {
    try {
      String token = box.read("token");

      Response response = await dio.get(
        path,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200) {
        log(
          "==========================================Show Favorite product => OK" +
              response.statusCode.toString(),
        );
        log(response.data["data"].toString());
        return ProductModel.favoriteListFromJson(response.data);
      } else {
        throw "not load favorit";
      }
    } on DioException catch (e) {
      log(
        "==========================================Show Favorite product => ERROR" +
            e.response!.statusCode.toString(),
      );
      log(e.response!.data["message"]);
      throw e.response!.data["message"];
    }
  }
}
