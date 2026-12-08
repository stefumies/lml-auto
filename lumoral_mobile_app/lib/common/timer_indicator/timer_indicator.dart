import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/timer_indicator/timer_indicator_component.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:provider/provider.dart';

/// This class is used to handle the timer indicator visibility
class TimerNavigatorObserver extends NavigatorObserver {
  final VoidCallback? onPush;
  final VoidCallback? onPop;

  TimerNavigatorObserver({required this.onPush, required this.onPop});

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (onPush != null) {
      onPush!();
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (onPop != null) {
      onPop!();
    }
  }
}

class TimerIndicator {
  final GlobalKey key;
  final BuildContext rootContext;
  OverlayEntry? _entry;
  // shouldAnimate handles the animation
  ValueNotifier<bool> shouldAnimate = ValueNotifier<bool>(false);

  TimerIndicator(this.key, this.rootContext);

  OverlayEntry getOverlayEntry() {
    return OverlayEntry(builder: (BuildContext context) {
      return TimerIndicatorComponent(overlayKey: key, shouldAnimate: shouldAnimate);
    });
  }

  void handleTimerOverlay() {
    if (!rootContext.read<TreatmentTimerController>().hasActiveTimer || _entry != null) {
      return;
    }

    shouldAnimate.value = true;
    _entry = getOverlayEntry();
    Overlay.of(rootContext).insert(_entry!);
  }

  void removeTimerOverlay() {
    if (_entry == null) {
      return;
    }

    shouldAnimate.value = false;
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_entry != null) {
        _entry?.remove();
        _entry = null;
      }
    });
  }
}
