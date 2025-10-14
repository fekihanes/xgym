import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xgym/app/theme/dark_theme.dart';

class CustomInputField extends StatelessWidget {
  final String labelText;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final IconData? icon; // Optional icon parameter

  const CustomInputField({
    super.key,
    required this.labelText,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.icon, // Added icon parameter
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
     style: TextStyle(color: DarkTheme.colortext),
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(color: DarkTheme.thirdColor),
        floatingLabelStyle: TextStyle(color: DarkTheme.thirdColor),
        filled: true,
        fillColor: DarkTheme.inputColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: DarkTheme.secondColor,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: DarkTheme.secondColor,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: DarkTheme.mainColor,
            width: 2,
          ),
        ),
        prefixIcon: icon != null
            ? Icon(
                icon,
                color: DarkTheme.secondColor,
              )
            : null, // Display icon only if not null
      ),

    );
  }
}