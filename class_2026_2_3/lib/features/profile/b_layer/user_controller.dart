// import 'dart:developer';
// import 'package:class_2026_2_3/features/profile/data_layer/models/user_model.dart';
// import 'package:class_2026_2_3/features/profile/data_layer/source/user_service.dart';
// import 'package:get/get.dart';

// class UserController extends GetxController {
//   UserService userService = UserService();

//   Rx<UserModel?> user = Rx<UserModel?>(null);
//   RxBool isLoading = false.obs;
//   RxString errorMessage = "".obs;

//   @override
//   void onInit() {
//     super.onInit();
//     viewUser((e) {
//       log("message");
//     });
//   }

//   Future<void> viewUser(void Function(String e) onError) async {
//     try {
//       isLoading.value = true;

//       user.value = await userService.viewUser();

//       isLoading.value = false;
//     } catch (e) {
//       isLoading.value = false;
//       onError(e.toString());
//     }
//   }

//   Future<void> updateUser({
//     String? email,
//     String? name,
//     String? phone,
//     String? image,
//      required void Function() onSuccess,
//     required void Function(String e) onError,
//   }) async {
//     try {
//      bool isSuccess = await  userService.updateUser(
//         email: email,
//         name: name,
//         phone: phone,
//         image: image,
//       );
    
//       if (isSuccess) {
//         onSuccess();
//       }
//     } catch (e) {
//       onError(e.toString());
//     }
//   }
// }
import 'dart:developer';
import 'dart:io';
import 'package:class_2026_2_3/features/profile/data_layer/models/user_model.dart';
import 'package:class_2026_2_3/features/profile/data_layer/source/user_service.dart';
import 'package:get/get.dart' hide MultipartFile ;
import 'package:dio/dio.dart'; // 👈 استيراد dio

class UserController extends GetxController {
  UserService userService = UserService();
  Dio dio = Dio();

  Rx<UserModel?> user = Rx<UserModel?>(null);
  RxBool isLoading = false.obs;
  RxString errorMessage = "".obs;

  late String originalName;
  late String originalEmail;
  late String originalPhone;

  @override
  void onInit() {
    super.onInit();
    viewUser((e) {
      log("Error loading user: $e");
    });
  }

  Future<void> viewUser(void Function(String e) onError) async {
    try {
      isLoading.value = true;
      user.value = await userService.viewUser();

      if (user.value != null) {
        originalName = user.value!.name;
        originalEmail = user.value!.email;
        originalPhone = user.value!.phone;
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      onError(e.toString());
    }
  }

  Future<void> updateUser({
    String? email,
    String? name,
    String? phone,
    File? image,
    required void Function() onSuccess,
    required void Function(String e) onError,
  }) async {
    try {
      isLoading.value = true;

      Map<String, dynamic> updatedFields = {};

      if (name != null && name != originalName) {
        updatedFields['name'] = name;
        log("Name changed from '$originalName' to '$name'");
      }

      if (email != null && email != originalEmail) {
        updatedFields['email'] = email;
        log("Email changed from '$originalEmail' to '$email'");
      }

      if (phone != null && phone != originalPhone) {
        updatedFields['phone'] = phone;
        log("Phone changed from '$originalPhone' to '$phone'");
      }

      if (image != null) {
        updatedFields['image'] =  MultipartFile.fromFileSync(image.path);
        log("Image selected: ${image.path}");
      }

      if (updatedFields.isEmpty) {
        isLoading.value = false;
        log("No changes detected");
        onSuccess();
        return;
      }

      log("Sending only changed fields: $updatedFields");

      bool isSuccess = await userService.updateUser(updatedFields);

      if (isSuccess) {
        await viewUser((e) {});
        onSuccess();
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      onError(e.toString());
    }
  }
}
