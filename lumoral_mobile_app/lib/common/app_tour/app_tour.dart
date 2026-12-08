import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/app_tour/painter.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/widget.dart';

enum HintPosition { componentTop, componentBottom, center }

enum HintActionButtonType { outlined, text }

class HintActionButton extends StatelessWidget {
  final String text;
  final bool? isLoading;
  final HintActionButtonType? buttonType;
  final void Function()? onPressed;

  const HintActionButton(
      {super.key,
      required this.text,
      required this.onPressed,
      this.buttonType = HintActionButtonType.outlined,
      this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          shape: const StadiumBorder(),
          side: buttonType == HintActionButtonType.outlined
              ? const BorderSide(width: 2, color: Colors.white)
              : BorderSide.none,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Opacity(
              opacity: isLoading == true ? 1 : 0,
              child: const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),
            ),
            Opacity(
              opacity: isLoading == false ? 1 : 0,
              child: Text(
                text,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            )
          ],
        ));
  }
}

class AppTourItemHint {
  final String text;
  final HintPosition position;
  final List<Widget>? actions;

  AppTourItemHint({required this.text, this.actions, this.position = HintPosition.componentBottom});
}

class AppTourItem {
  final GlobalKey? globalKey;
  final ShapeFocus shapeFocus;
  final double? radius;
  final Color color;
  final Radius borderRadius;
  final AppTourItemHint hint;

  AppTourItem({
    required this.hint,
    this.globalKey,
    this.radius,
    this.color = const Color.fromRGBO(0, 0, 0, 0.6),
    this.borderRadius = const Radius.circular(10.0),
    this.shapeFocus = ShapeFocus.roundedSquare,
  });
}

class AppTour {
  late BuildContext _context;
  late List<AppTourItem> _children;
  VoidCallback? _onAppTourComplete;

  late int _count;
  late OverlayState _overlayState;
  late Size _size;
  final List<OverlayEntry> _entries = [];
  Completer<void> _appTourCompleter = Completer<void>();

  AppTour(BuildContext context, List<AppTourItem> children, {VoidCallback? onAppTourComplete}) {
    _context = context;
    _children = children;
    _onAppTourComplete = onAppTourComplete;
    _size = MediaQuery.of(_context).size;
    _overlayState = Overlay.of(_context);
  }

  Future<void> _updateStorage() async {
    await const FlutterSecureStorage()
        .write(key: 'app_tour_started_for', value: FirebaseAuth.instance.currentUser?.uid);
  }

  Future<void> start() async {
    await _updateStorage();
    _entries.clear();
    _count = 0;

    // Create a Completer to indicate when the tutorial is complete
    _appTourCompleter = Completer<void>();

    // ignore: avoid_function_literals_in_foreach_calls
    _children.forEach((element) async {
      Offset offset = Offset.zero;
      Size sizeWidget = Size.zero;
      if (element.globalKey != null) {
        offset = WidgetUtils.getOffset(element.globalKey!);
        sizeWidget = WidgetUtils.getSize(element.globalKey!);
      }
      _entries.add(
        OverlayEntry(
          builder: (context) {
            return GestureDetector(
              onTap: nextItem,
              child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Stack(
                  children: [
                    CustomPaint(
                      size: _size,
                      painter: Painter(
                        shapeFocus: element.shapeFocus,
                        dx: offset.dx + (sizeWidget.width / 2),
                        dy: offset.dy + (sizeWidget.height / 2),
                        width: sizeWidget.width,
                        height: sizeWidget.height,
                        color: element.color,
                        borderRadius: element.borderRadius,
                        radius: element.radius,
                      ),
                    ),
                    _getTourNavigation(),
                    _getHint(offset, sizeWidget, element.hint),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });

    _overlayState.insert(_entries[0]);

    // Wait until the appTourCompleter.future is completed to indicate the tour is finished
    await _appTourCompleter.future;

    // If the onAppTourComplete function is provided, call it
    _onAppTourComplete?.call();
  }

  nextItem() {
    _entries[_count].remove();
    _count++;
    if (_count < _entries.length) {
      _overlayState.insert(_entries[_count]);
    } else {
      // If this is the last step, complete the tour
      _appTourCompleter.complete();
    }
  }

  previousItem() {
    _entries[_count].remove();
    _count--;
    _overlayState.insert(_entries[_count]);
  }

  skipAll() {
    _entries[_count].remove();
    _count++;
  }

  Widget _getTourNavigation() {
    final localize = getAppLocalizations(_context);
    int step = _count + 1;
    bool isLastStep = step == _entries.length;
    bool isFirstStep = step == 1;

    return SafeArea(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: TextButton(
              onPressed: isFirstStep ? skipAll : previousItem,
              child: Text(
                isFirstStep ? localize.skip : localize.previous,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Chip(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
              ),
              label: Text(
                '${localize.guidePageAllpages} $step/${_entries.length}',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              backgroundColor: AppColors.lightBlue,
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: TextButton(
              onPressed: () => nextItem(),
              child: Text(
                isLastStep ? localize.close : localize.next,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _getHintContent(AppTourItemHint hint) {
    return Card(
      color: AppColors.lightBlue,
      margin: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(hint.text, style: const TextStyle(color: Colors.white, fontSize: 16)),
            if (hint.actions != null) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.maxFinite,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 8,
                  children: [...(hint.actions ?? [])],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _getHint(Offset offset, Size sizeWidget, AppTourItemHint hint) {
    if (hint.position == HintPosition.center) {
      return SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [_getHintContent(hint)],
        ),
      );
    }

    return Positioned(
        bottom: hint.position == HintPosition.componentTop ? _size.height - offset.dy : null,
        top: hint.position == HintPosition.componentBottom ? sizeWidget.height + offset.dy : null,
        width: _size.width,
        child: _getHintContent(hint));
  }
}
