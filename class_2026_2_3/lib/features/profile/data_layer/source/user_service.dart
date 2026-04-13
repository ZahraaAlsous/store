import 'dart:developer';
import 'package:class_2026_2_3/features/profile/data_layer/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class UserService {
  Dio dio = Dio();
  final box = GetStorage();

  Future<UserModel> viewUser() async {
    String token = box.read("token");

    try {
      Response response = await dio.get(
        "https://training.tamkeen-dev.com/herafi/public/api/customer",
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            "Accept": "application/json",
          },
        ),
      );
      if (response.statusCode == 200) {
        log("view profile OK");
        return UserModel.fromJson(response.data["data"]["user"]);
      } else {
        throw "hhhhhhh";
      }
    } on DioException catch (e) {
      log("view profile ERROR");

      log(e.response!.data["message"]);
      throw e.response!.data["message"];
    }
  }

  // Future<bool> updateUser({
  //   String? email,
  //   String? name,
  //   String? phone,
  //   String? image,
  // }) async {
  //   String token = box.read("token");

  //   try {
  //     Response response = await dio.post(
  //       "https://training.tamkeen-dev.com/herafi/public/api/customer",
  //       data: {
  //         if (email != null) "email": email,
  //         if (name != null) "name": name,
  //         if (phone != null) "phone": phone,
  //       },
  //       options: Options(
  //         headers: {
  //           'Authorization': 'Bearer $token',
  //           "Accept": "application/json",
  //         },
  //       ),
  //     );
  //     log("==========================================update profile OK");

  //     return response.statusCode == 200;
  //   } on DioException catch (e) {
  //     log( e.response!.data["message"]);
  //     log("==========================================update profile ERROR");

  //     throw e.response!.data["message"];
  //   }
  // }

  Future<bool> updateUser(Map<String, dynamic> updatedFields) async {
    String token = box.read("token");

    try {
      log("Sending to API: $updatedFields");

      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/customer",
        // data: updatedFields,
        data:  FormData.fromMap(updatedFields),
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            "Accept": "application/json",
            "Content-Type": "multipart/form-data",
          },
        ),
      );

      log("Update profile response: ${response.statusCode}");
      return response.statusCode == 200;
    } on DioException catch (e) {
      log("Update profile ERROR: ${e.response?.data}");
      throw e.response?.data?["message"] ?? "Update failed";
    }
  }

}
