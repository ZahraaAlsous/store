import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/auth/b_logic_layer/auth_controller.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/register_page.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/verify_page.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/widgets/auth_elevated_button_widget.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/widgets/auth_text_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatelessWidget {
  TextEditingController phoneNumber = TextEditingController();
  AuthController authController = Get.put(AuthController());
    final _formKey = GlobalKey<FormState>();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(50),
        child: Form(
                  key: _formKey,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Login",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: ThemeColor.primaryColor,
                ),
              ),
          
              TextFormField(
                controller: phoneNumber,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
          
                decoration: InputDecoration(
                  labelText: "phone",
                  border: OutlineInputBorder(),
                  hintText: "Enter your phone",
                ),
                validator: (Value) {
                  if (Value == null || Value.isEmpty) {
                    return "The phone is required";
                  }
          
                  return null;
                },
              ),
          
              Obx(() {
                if (authController.isLoading.value) {
                  return CircularProgressIndicator();
                } else {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AuthElevatedButtonWidget(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                              await authController.login(
                              phoneNumber.text,
                              () {
                                Get.to(VerifyPage());
                              },
                              (e) {
                                Get.snackbar('Message', e);
                              },
                            );
                          }
                        },
                        data: "Login",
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
      ),
    );
  }
}
