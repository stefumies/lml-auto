import 'package:flutter/widgets.dart';
import 'package:flutter_zoom_checker/flutter_zoom_checker.dart';

class ZoomChecker with ChangeNotifier {
  bool _isZoomed = false;

  bool get isZoomed => _isZoomed;

  Future<void> init() async {
    _isZoomed = await FlutterZoomChecker.isZoomed();
  }
}
