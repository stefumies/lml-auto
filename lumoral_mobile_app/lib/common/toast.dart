import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';

enum ToastState { error, success }

class ToastConfiguration {
  final String text;
  final ToastState state;

  ToastConfiguration(this.state, this.text);

  Color backgroundColor() {
    if (state == ToastState.success) {
      return AppColors.lightPurple;
    } else if (state == ToastState.error) {
      return AppColors.red;
    }
    return Colors.white;
  }
}

class Toast extends StatelessWidget {
  final Function onClose;
  final ToastConfiguration configuration;

  const Toast(this.configuration, this.onClose, {super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(6))),
      child: Container(
        decoration: BoxDecoration(
            color: configuration.backgroundColor().withAlpha(100),
            border: Border.all(color: configuration.backgroundColor(), width: 1),
            borderRadius: const BorderRadius.all(Radius.circular(6))),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(children: [
            Expanded(
                child: Text(configuration.text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))),
            GestureDetector(
                onTap: () {
                  onClose();
                },
                child: Icon(Icons.close, color: configuration.backgroundColor()))
          ]),
        ),
      ),
    );
  }
}
