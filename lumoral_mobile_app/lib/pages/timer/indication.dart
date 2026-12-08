import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';

class Indication extends StatelessWidget {
  final bool shouldShow;
  final Widget child;

  const Indication({required this.shouldShow, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: shouldShow ? 1 : 0,
      duration: const Duration(milliseconds: 300),
      child: Visibility(
        visible: shouldShow,
        child: child,
      ),
    );
  }
}

class IndicationWhy extends StatefulWidget {
  final String text;
  final Widget child;

  const IndicationWhy({required this.child, required this.text, super.key});

  @override
  State<StatefulWidget> createState() {
    return _IndicationWhyState();
  }
}

class _IndicationWhyState extends State<IndicationWhy> {
  bool _isDisplayed = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OutlinedButton(
          onPressed: () {
            setState(() {
              _isDisplayed = !_isDisplayed;
            });
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: _isDisplayed ? AppColors.lightPurple2 : null,
            shape: const StadiumBorder(),
            side: BorderSide(width: 2, color: AppColors.lightPurple),
          ),
          child: Text(
            widget.text,
            style: TextStyle(fontSize: 16, color: AppColors.lightPurple),
          ),
        ),
        AnimatedOpacity(
          opacity: _isDisplayed ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Visibility(
            visible: _isDisplayed,
            child: widget.child,
          ),
        )
      ],
    );
  }
}
