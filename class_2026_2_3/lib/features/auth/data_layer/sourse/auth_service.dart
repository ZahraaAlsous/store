import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class AuthService {
  final Dio dio = Dio();
  final box = GetStorage();

  Future<bool> login(String phone) async {
    try {
      // log(response.toString());
      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/login",
        data: {"phone": phone},
        options: Options(headers: {"Accept": "application/json"}),
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      // log(e.toString());
      // log(e.response.toString());
      // log(e.response!.data["message"].toString());
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw "Connection failed: Please check your internet";
      }

      throw e.response!.data["message"].toString();
      return false;
    }
  }

  Future<bool> verify(String phone, String otp) async {
    try {
      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/verify",
        data: {"phone": phone, "otp": otp},
        options: Options(headers: {"Accept": "application/json"}),
      );
      //  List jsonResponse = json.decode(response.data);
      //  final data = jsonDecode(response.data);
      log(response.data.toString());
      log("==========================" + response.data.runtimeType.toString());
      log(response.data["data"].runtimeType.toString());
      log(response.data["data"]["id"].toString());
      log(response.data["data"]["name"].toString());
      log(response.data["data"]["phone"].toString());
      log("////////////////////////" + response.data["message"].toString());
      if (response.statusCode == 200) {
        String token = response.data["data"]["token"];
        box.write('token', token);
      }
      return response.statusCode == 200;
    } on DioException catch (e) {
      log("error: " + e.toString());
      log(e.response.toString());
      log(e.response!.data["message"].toString());
      throw e.response!.data["message"];
      return false;
    }
  }

  Future<bool> resend(String phone) async {
    try {
      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/resend",
        data: {"phone": phone},
        options: Options(headers: {"Accept": "application/json"}),
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      log("error: " + e.toString());
      log(e.response.toString());
      log(e.response!.data["message"].toString());
      throw e.response!.data["message"];
      return false;
    }
  }

  Future<bool> register(String name, String email, String phone) async {
    try {
      Response response = await dio.post(
        "https://training.tamkeen-dev.com/herafi/public/api/register",
        data: {"name": name, "email": email, "phone": phone},
        options: Options(headers: {"Accept": "application/json"}),
      );
      box.write("name", name);
      print(box.read("name"));
      return response.statusCode == 200;
    } on DioException catch (e) {
      throw e.response!.data["message"];
    }
  }
}
