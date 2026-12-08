import 'package:flutter/material.dart';

class TimerComponent extends StatelessWidget {
  final Widget child;
  const TimerComponent(this.child, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child);
  }

  static Widget text(String text, {TextStyle? style, EdgeInsetsGeometry? padding}) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
            fontSize: style?.fontSize ?? 16,
            fontWeight: style?.fontWeight ?? FontWeight.w500,
            fontStyle: style?.fontStyle,
            color: style?.color),
      ),
    );
  }

  static Widget richText(String text, {List<InlineSpan>? children, TextStyle? style, EdgeInsetsGeometry? padding}) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 10),
      child: RichText(
        text: TextSpan(
            text: text,
            style: TextStyle(
                fontSize: style?.fontSize ?? 16,
                fontWeight: style?.fontWeight ?? FontWeight.w500,
                fontStyle: style?.fontStyle,
                color: style?.color),
            children: children),
        textAlign: TextAlign.center,
      ),
    );
  }
}
