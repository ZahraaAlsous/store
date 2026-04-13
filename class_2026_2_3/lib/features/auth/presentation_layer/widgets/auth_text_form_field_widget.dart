import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AuthTextFormFieldWidget extends StatelessWidget {
  TextInputType? keyboardType;
  TextInputAction? textInputAction;
  String labelText;
  String? Function(String?)? validator;
  TextEditingController? controller;
  String? hintText;
  AuthTextFormFieldWidget({
    super.key,
    this.keyboardType,
    this.textInputAction,
    required this.labelText,
    this.validator,
    this.controller,
    this.hintText

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: keyboardType ?? TextInputType.text,
      textInputAction: textInputAction ?? TextInputAction.next,
      controller: controller,
      decoration: InputDecoration(labelText: labelText,
      hintText: hintText),
      validator: validator,
    );
  }
}
