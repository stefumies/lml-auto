import 'package:flutter/material.dart';

class WidgetUtils {
  /// This method returns the position of the widget
  static Offset getOffset(GlobalKey key) {
    RenderBox renderPosition = key.currentContext?.findRenderObject() as RenderBox;

    return renderPosition.localToGlobal(Offset.zero);
  }

  /// This method returns the size of the widget
  static Size getSize(GlobalKey key) {
    RenderBox renderSize = key.currentContext?.findRenderObject() as RenderBox;
    return renderSize.size;
  }
}
