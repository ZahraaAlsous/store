import 'dart:developer';
import 'package:class_2026_2_3/features/category/data_layer/models/category_model.dart';
import 'package:dio/dio.dart';

class CategoryService {
  final Dio dio = Dio();
  String path = "https://training.tamkeen-dev.com/herafi/public/api/category";

  Future<dynamic> showCategory(int categoryId) async {
    try {
      Response response = await dio.get(
        '$path/$categoryId',
        options: Options(headers: {"Accept": "application/json"}),
      );
      log(
        "==========================================Show Category OK" +
            response.statusCode.toString(),
      );
      if (response.statusCode == 200) {
        // log(response.data["data"].toString());
        return response.data["data"];
      }
    } on DioException catch (e) {
      log(
        "==========================================Show Category ERROR" +
            e.response!.statusCode.toString(),
      );
      log(e.response!.data["message"]);
      throw e.response!.data["message"];
    }
  }

  Future<List<CategoryModel>> allCategories() async {
    try {
      Response response = await dio.get(
        path,
        options: Options(headers: {"Accept": "application/json"}),
      );
      if (response.statusCode == 200) {
        log(
          "==========================================ALL Category OK" +
              response.statusCode.toString(),
        );

        return CategoryModel.listFromJson(response.data);
      } else {
        log(
          "==========================================Show Category TRY" +
              response.statusCode.toString(),
        );
        throw Exception(
          'Failed to load categories. Status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      log(
        "==========================================Show Category ERROR" +
            e.response!.statusCode.toString(),
      );
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw "Connection failed: Please check your internet";
      }
      throw e.response!.data["message"];
    }
  }
}
