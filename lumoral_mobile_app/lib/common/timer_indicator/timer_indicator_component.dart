import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/tooltip_shape_border.dart';
import 'package:lumoral_mobile_app/pages/timer/indication.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/provider_selectors.dart';
import 'package:lumoral_mobile_app/utils/widget.dart';
import 'package:provider/provider.dart';

class TimerIndicatorComponent extends StatefulWidget {
  final GlobalKey overlayKey;
  final ValueNotifier<bool> shouldAnimate;

  const TimerIndicatorComponent({required this.overlayKey, required this.shouldAnimate, Key? key}) : super(key: key);

  @override
  State<TimerIndicatorComponent> createState() => _TimerIndicatorComponentState();
}

class _TimerIndicatorComponentState extends State<TimerIndicatorComponent> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late TreatmentTimer Function(BuildContext) _watchTimer;
  bool _isRinseTimer = false;

  void _setTreatmentTimer() {
    final controller = context.read<TreatmentTimerController>();
    if (controller.rinseTimer.isActive) {
      _isRinseTimer = true;
      _watchTimer = watchRinseTimer;
    } else {
      _isRinseTimer = false;
      _watchTimer = watchDeviceTimer;
    }
  }

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    widget.shouldAnimate.addListener(_fadeOut);
    _setTreatmentTimer();
    _fadeIn();
    super.initState();
  }

  @override
  void dispose() {
    widget.shouldAnimate.removeListener(_fadeOut);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Offset offset = WidgetUtils.getOffset(widget.overlayKey);
    return Positioned(
      bottom: MediaQuery.of(context).size.height - offset.dy + 16,
      width: MediaQuery.of(context).size.width,
      child: FadeTransition(opacity: _animation, child: _getTimerContent()),
    );
  }

  void _fadeIn() {
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
  }

  void _fadeOut() {
    if (widget.shouldAnimate.value == false) {
      _controller.reverse();
    }
  }

  Widget _getTimerContent() {
    final localize = getAppLocalizations(context);
    final treatmentTimer = _watchTimer(context);
    final progress = treatmentTimer.remainingDurationAsProgress;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () {
          context.read<EventStream>().emit(const Event(EventType.showTimer));
        },
        child: DecoratedBox(
          decoration: ShapeDecoration(color: AppColors.lightPurple, shape: const TooltipShapeBorder()),
          child: Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 20, left: 15, right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Indication(
                        shouldShow: _isRinseTimer && progress < 1,
                        child: _getIndicationText(localize.wayToGoSoonYoullBeReadyToUseLumoralDevice),
                      ),
                      Indication(
                        shouldShow: _isRinseTimer && treatmentTimer.isCompleted,
                        child: _getIndicationText(localize.youCanNowSpitTheLiquidOut),
                      ),
                      Indication(
                        shouldShow: !_isRinseTimer && progress > 0 && progress < 0.5,
                        child: _getIndicationText(localize.almostThere),
                      ),
                      Indication(
                        shouldShow: !_isRinseTimer && progress > 0.5 && progress < 0.8,
                        child: _getIndicationText(
                          localize.youreHalfwayAlready,
                        ),
                      ),
                      Indication(
                        shouldShow: !_isRinseTimer && progress > 0.8,
                        child: _getIndicationText(localize.creatingANewRoutineTypicallyTakesAFewWeeks),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8, right: _isRinseTimer ? 0 : 8),
                  child: AutoSizeText(
                    _isRinseTimer ? treatmentTimer.secondsValue : treatmentTimer.minutesValue,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                        decoration: TextDecoration.none,
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontFamily: "Helvetica Neue"),
                  ),
                ),
                if (!_isRinseTimer)
                  IconButton(
                    color: Colors.white,
                    alignment: Alignment.center,
                    iconSize: 40,
                    onPressed: treatmentTimer.toggle,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      treatmentTimer.isRunning
                          ? Icons.pause_circle_outline_outlined
                          : Icons.play_circle_outline_outlined,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getIndicationText(String text) {
    return AutoSizeText(text,
        textAlign: TextAlign.left,
        style: const TextStyle(
            decoration: TextDecoration.none,
            fontSize: 14,
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: "Helvetica Neue"),
        softWrap: true);
  }
}
