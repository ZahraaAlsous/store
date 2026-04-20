import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/auth/data_layer/sourse/auth_service.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/login_page.dart';
import 'package:class_2026_2_3/features/home/presentation_layer/super_home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashPage extends StatelessWidget {
  AuthService authService = AuthService();
  SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      authService.box.read("token") == null
          ? Get.offAll(LoginPage())
          : Get.offAll(SuperHomePage());
    });
    return Scaffold(
      body: Center(
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: ThemeColor.primaryColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              "Welcome",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
