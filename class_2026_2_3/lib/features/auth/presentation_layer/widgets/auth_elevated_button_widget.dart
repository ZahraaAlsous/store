import 'package:class_2026_2_3/core/theme.dart';
import 'package:flutter/material.dart';

class AuthElevatedButtonWidget extends StatelessWidget {
  void Function()? onPressed;
  String data;
  AuthElevatedButtonWidget({super.key, this.onPressed, required this.data});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(data, style: TextStyle(color: ThemeColor.primaryColor)),
    );
  }
}
