import 'package:class_2026_2_3/core/theme.dart';
import 'package:flutter/material.dart';

class AppIconButton extends StatelessWidget {
  void Function()? onPressed;
  IconData icon;

  AppIconButton({super.key, required this.icon, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      color: ThemeColor.thirdColor,
      iconSize: 20,
    );
  }
}
