import 'package:class_2026_2_3/core/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AuthTextButton extends StatelessWidget {
  void Function()? onPressed;
  String data;
  AuthTextButton({super.key, this.onPressed, required this.data});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        data,
        style: TextStyle(color: ThemeColor.primaryColor, fontSize: 10),
      ),
    );
  }
}
