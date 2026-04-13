// import 'package:class_2026_2_3/features/auth/b_logic_layer/auth_controller.dart';
// import 'package:class_2026_2_3/features/home/presentation_layer/super_home_page.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/get_core.dart';

// class VerifyPage extends StatelessWidget {
//   TextEditingController phoneNumber = TextEditingController();
//   TextEditingController otp = TextEditingController();
//   AuthController authController = Get.put(AuthController());
//   VerifyPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           TextFormField(
//             controller: phoneNumber,
//             keyboardType: TextInputType.text,
//             textInputAction: TextInputAction.done,
//             //   onFieldSubmitted: (value) {
//             //     // authController.login(value);
//             //     phoneNumber.text = value;
//             //   },
//           ),
//           TextFormField(
//             controller: otp,
//             keyboardType: TextInputType.text,
//             textInputAction: TextInputAction.done,
//           ),

//           // Obx((){
//           //   if(authController.isGoToHome.value){
//           //   return Get.g
//           // }
//           // })
//           Obx(() {
//             if (authController.isLoading.value) {
//               return CircularProgressIndicator();
//             } else {
//               return ElevatedButton(
//                 onPressed: () async {
//                   // goToHome =
//                   bool isSuccess = await authController.verify(
//                     phoneNumber.text,
//                     otp.text,
//                   );
//                   if (isSuccess) {
//                     Get.to(SuperHomePage());
//                   } else {
//                     Get.snackbar(
//                       'خطأ',
//                        'فشل تسجيل الدخول. تأكد من رقم الهاتف او ال otp',
//                       backgroundColor: Colors.red,
//                       colorText: Colors.white,
//                       snackPosition: SnackPosition.TOP,
//                     );
//                   }

//                   // goToHome =
//                   // authController.login(phone!);
//                 },
//                 child: Text("Submit"),
//               );

//               // return Text("noooo");
//             }
//           }),
//         ],
//       ),
//     );
//   }
// }

import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/auth/b_logic_layer/auth_controller.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/widgets/auth_text_button_widget.dart';
import 'package:class_2026_2_3/features/home/presentation_layer/super_home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class VerifyPage extends StatelessWidget {
  // TextEditingController otp = TextEditingController();
  TextEditingController otpController = TextEditingController();
  AuthController authController = Get.put(AuthController());
  VerifyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 46,
      height: 46,
      textStyle: TextStyle(
        fontSize: 20,
        color: ThemeColor.primaryColor,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: ThemeColor.primaryColor.withOpacity(0.2),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(5),
      ),
    );

    // final focusedPinTheme = defaultPinTheme.copyDecorationWith(
    //   border: Border.all(color: Color(0xffC4C4C4).withOpacity(0.2)),
    //   borderRadius: BorderRadius.circular(5),
    // );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        color: ThemeColor.thirdColor.withOpacity(0.2),
      ),
    );

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter your OTP",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ThemeColor.primaryColor,
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.90,
              child: Pinput(
                length: 5,
                defaultPinTheme: defaultPinTheme,
                // focusedPinTheme: focusedPinTheme,
                submittedPinTheme: submittedPinTheme,
                controller: otpController,
                onCompleted: (pin) async {
                  otpController.text = pin;
                  await authController.verify(
                    pin,
                    () {
                      Get.offAll(SuperHomePage());
                    },
                    (e) {
                      Get.snackbar("Message", e);
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 20),

            SizedBox(
              // color:  Colors.red,
              width: MediaQuery.of(context).size.width * 0.90,
              child: Obx(() {
                if (authController.isLoading.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: ThemeColor.primaryColor,
                    ),
                  );
                } else {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () async {
                          await authController.verify(
                            otpController.text,
                            () {
                              Get.offAll(SuperHomePage());
                            },
                            (e) {
                              Get.snackbar("Message", e);
                            },
                          );
                        },
                        icon: Icon(Icons.check_circle_outline, size: 20),
                        label: Text("Verify"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ThemeColor.primaryColor,
                          foregroundColor: Colors.white,
                          // minimumSize: Size(130, 50),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      AuthTextButton(
                        data: "Resend",
                        onPressed: () {
                          authController.resend(
                            () {
                              Get.snackbar(
                                "Message",
                                "Resend a new OTP is done",
                              );
                            },
                            (e) {
                              Get.snackbar("Message", e);
                            },
                          );
                        },
                      ),
                    ],
                  );
                }
              }),
            ),
          ],
        ),
      ),
    );
  }
}
