import 'dart:developer';

import 'package:class_2026_2_3/features/auth/data_layer/sourse/auth_service.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();
  RxBool isLoading = false.obs;
  RxString userPhone = "".obs;

  Future<bool> login(
    String phone,
    void Function() onSuccess,
    void Function(String e) onError,
  ) async {
    isLoading.value = true;
    try {
      bool isSuccess = await authService.login(phone);
      if (isSuccess) {
        userPhone.value = phone;
      }
      isLoading.value = false;
      onSuccess();
      return isSuccess;
    } catch (e) {
      onError(e.toString());
      isLoading.value = false;
      // Get.snackbar("Message", e.toString());
      return false;
    }
  }

  Future<bool> verify(
    String otp,
    void Function() onSuccess,
    void Function(String e) onError,
  ) async {
    isLoading.value = true;
    try {
      bool isSuccess = await authService.verify(userPhone.value, otp);
      log(userPhone.value);
      isLoading.value = false;
      // if (isSuccess) {
      onSuccess();
      // }
      // else {

      // }
      return isSuccess;
    } catch (e) {
      isLoading.value = false;
      onError(e.toString());
      return false;
    }
  }

  Future<bool> resend(
    void Function() onSuccess,
    void Function(String e) onError,
  ) async {
    try {
      bool isSuccess = await authService.resend(userPhone.value);
      onSuccess();
      return isSuccess;
    } catch (e) {
      onError(e.toString());
      return false;
    }
  }

  Future<void> register(
    String name,
    String email,
    String phone,
    void Function() onSuccess,
    void Function(String e) onError,
  ) async {
    try {
      await authService.register(name, email, phone);
      onSuccess();
    } catch (e) {
      onError(e.toString());
    }
  }

  void logout() {
    log("=======================logout done");
    authService.box.remove("token");

  }
}
