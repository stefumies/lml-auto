import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';

class AppCheckbox extends StatelessWidget {
  final bool isSelected;
  final Widget? child;
  final String? errorText;
  final void Function(bool?)? onChanged;

  const AppCheckbox({super.key, required this.isSelected, this.child, this.errorText, this.onChanged});

  @override
  Widget build(BuildContext context) {
    if (errorText == null) {
      return _content;
    } else {
      return Column(
        children: [
          _content,
          Row(
            children: [
              const SizedBox(width: 35),
              Expanded(
                child: Text(
                  errorText!,
                  textAlign: TextAlign.start,
                  style: TextStyle(color: AppColors.red, fontSize: 12),
                ),
              ),
            ],
          )
        ],
      );
    }
  }

  Widget get _content {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (onChanged != null) {
          onChanged!(!isSelected);
        }
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: isSelected,
              onChanged: onChanged,
              checkColor: Colors.white,
              activeColor: AppColors.lightPurple,
              fillColor: WidgetStateProperty.resolveWith((states) {
                if (!states.contains(WidgetState.selected)) {
                  return AppColors.gray1;
                }
                return null;
              }),
              side: BorderSide(color: errorText != null ? AppColors.red : AppColors.gray4),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
            ),
          ),
          if (child != null) ...[const SizedBox(width: 16), child!]
        ],
      ),
    );
  }

  static Widget text(String text, {TextStyle? style}) {
    return Expanded(
      child: RichText(
          text: TextSpan(
        text: text,
        style: style ?? const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black),
      )),
    );
  }
}
