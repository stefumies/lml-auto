import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';

class LumoralTextField extends StatefulWidget {
  final String? title;
  final String placeholder;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextEditingController controller;
  final Color backgroundColor;
  final String? errorText;

  const LumoralTextField(this.title, this.placeholder, this.keyboardType, this.controller, this.backgroundColor,
      {super.key, this.obscureText = false, this.errorText});

  factory LumoralTextField.login(
      String title, String placeholder, TextInputType keyboardType, TextEditingController controller,
      {bool obscureText = false, String? errorText}) {
    return LumoralTextField(
      title,
      placeholder,
      keyboardType,
      controller,
      AppColors.gray1,
      obscureText: obscureText,
      errorText: errorText,
    );
  }

  factory LumoralTextField.profile(
      String? title, String placeholder, TextInputType keyboardType, TextEditingController controller,
      {bool obscureText = false, String? errorText}) {
    return LumoralTextField(
      title,
      placeholder,
      keyboardType,
      controller,
      Colors.white,
      obscureText: obscureText,
      errorText: errorText,
    );
  }

  factory LumoralTextField.custom(String placeholder, TextEditingController controller, {String? errorText}) {
    return LumoralTextField(
      null,
      placeholder,
      TextInputType.text,
      controller,
      Colors.white,
      errorText: errorText,
    );
  }

  @override
  State<StatefulWidget> createState() {
    return _LumoralTextFieldState();
  }
}

class _LumoralTextFieldState extends State<LumoralTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Text(widget.title!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        if (widget.title != null) const SizedBox(height: 8),
        TextField(
          keyboardType: widget.keyboardType,
          obscureText: widget.obscureText,
          textCapitalization: TextCapitalization.none,
          autocorrect: false,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
            filled: true,
            errorText: widget.errorText,
            errorStyle: TextStyle(color: AppColors.red),
            fillColor: widget.backgroundColor,
            hintText: widget.placeholder,
            hintStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey),
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: AppColors.gray2),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: AppColors.red),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: AppColors.lightPurple),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: AppColors.red),
            ),
          ),
          controller: widget.controller,
        )
      ],
    );
  }
}
