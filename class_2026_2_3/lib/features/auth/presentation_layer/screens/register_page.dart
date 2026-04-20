import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/auth/b_logic_layer/auth_controller.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/login_page.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/widgets/auth_elevated_button_widget.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/widgets/auth_text_form_field_widget.dart';
import 'package:class_2026_2_3/features/home/presentation_layer/super_home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

class RegisterPage extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController PhoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  AuthController authController = Get.put(AuthController());
  RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Register",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: ThemeColor.primaryColor,
              ),
            ),
            AuthTextFormFieldWidget(
              labelText: "Name",
              hintText: "Enter your full name",
              controller: nameController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "The name field is required.";
                }
                return null;
              },
            ),
            AuthTextFormFieldWidget(
              labelText: "Email",
              hintText: "example@domain.com",
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return null;
                }
                if (!RegExp(
                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                ).hasMatch(value)) {
                  return "The email field must be a valid email address.";
                }
                return null;
              },
            ),
            AuthTextFormFieldWidget(
              labelText: "Phone",
              hintText: "0912345678",
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.phone,
              controller: PhoneController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "The phone field is required.";
                }
                if (!RegExp(
                  // r'^(00963|\+963|963|0)?(9[3-6|8-9]\d{7})$',
                  r'^(00963|\+963|963|0)?(9[0-9]\d{7})$',
                ).hasMatch(value)) {
                  return "Invalid mobile number";
                }
                return null;
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AuthElevatedButtonWidget(
                  data: "Register",
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      authController.register(
                        nameController.text,
                        emailController.text,
                        PhoneController.text,
                        () {
                          Get.offAll(SuperHomePage());
                        },
                        (e) {
                          Get.snackbar("Message", e);
                        },
                      );
                    }
                  },
                ),
                TextButton(
                  onPressed: () {
                    Get.to(LoginPage());
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(color: ThemeColor.primaryColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
