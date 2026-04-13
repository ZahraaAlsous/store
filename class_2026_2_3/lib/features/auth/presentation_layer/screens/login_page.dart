import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/auth/b_logic_layer/auth_controller.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/register_page.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/verify_page.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/widgets/auth_text_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  TextEditingController phoneNumber = TextEditingController();
  AuthController authController = Get.put(AuthController());
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(50),
        child: Column(
          children: [
            TextFormField(
              controller: phoneNumber,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,

              decoration: InputDecoration(
                labelText: "phone",
                border: OutlineInputBorder(),
                hintText: "Enter your phone",
              ),
              //   onFieldSubmitted: (value) {
              //     // authController.login(value);
              //     phoneNumber.text = value;
              //   },
            ),

            Obx(() {
              if (authController.isLoading.value) {
                return CircularProgressIndicator();
              } else {
                return Row(
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        await authController.login(
                          phoneNumber.text,
                          () {
                            Get.to(VerifyPage());
                          },
                          (e) {
                            Get.snackbar('Message', e);
                          },
                        );
                      },
                      child: Text("login"),
                    ),

                    AuthTextButton(
                      data: "Register",
                      onPressed: () {
                        Get.to(RegisterPage());
                      },
                    ),
                  ],
                );
              }
            }),
          ],
        ),
      ),
    );
  }
}
