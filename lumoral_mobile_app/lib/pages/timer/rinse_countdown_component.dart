import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/progress_indicator/progress_indicator.dart';
import 'package:lumoral_mobile_app/pages/timer/indication.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_component.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_page_layout.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/provider_selectors.dart';
import 'package:provider/provider.dart';

class RinseCountdownComponent extends StatefulWidget {
  final void Function() callback;

  const RinseCountdownComponent({required this.callback, super.key});

  @override
  State<StatefulWidget> createState() {
    return _RinseCountdownComponentState();
  }
}

class _RinseCountdownComponentState extends State<RinseCountdownComponent> with TickerProviderStateMixin {
  final ValueNotifier _completed = ValueNotifier(false);
  late final AnimationController _controller;
  Duration? _animationDuration;
  bool _canContinue = true;

  void _completeRinse() {
    if (_canContinue == false) {
      return;
    }
    _canContinue = false;
    final treatmentTimer = readRinseTimer(context);
    // Handle skip
    if (treatmentTimer.remainingDuration.inSeconds > 0) {
      treatmentTimer.skip();
    } else {
      treatmentTimer.finish();
    }
    widget.callback();
  }

  void _onDurationComplete() {
    if (mounted && _completed.value == true) {
      Future.delayed(const Duration(milliseconds: 200), _completeRinse);
    }
  }

  @override
  void initState() {
    _completed.value = readRinseTimer(context).isCompleted;
    _completed.addListener(_onDurationComplete);
    _controller = AnimationController(vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _completed.removeListener(_onDurationComplete);
    _controller.dispose();
    super.dispose();
  }

  bool get _isRunning => context.read<TreatmentTimerController>().rinseTimer.isRunning;

  void _startAnimation() {
    _controller
      ..duration = _animationDuration
      ..forward()
      ..repeat();
  }

  @override
  Widget build(BuildContext context) {
    final treatmentTimer = watchRinseTimer(context);
    // Move to next page only if the duration is completed
    if (treatmentTimer.remainingDuration.inSeconds == 0) {
      _completed.value = treatmentTimer.isCompleted;
    }

    return TimerPageLayout(
      header: _getProgressIndicator(),
      body: _getIndications(),
      bodyFlex: 7,
      bottomAppBar: BottomAppBar(
        height: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _getButton(),
            TextButton(onPressed: _completeRinse, child: Text(getAppLocalizations(context).skip))
          ],
        ),
      ),
    );
  }

  Widget _getButton() {
    final localize = getAppLocalizations(context);
    final treatmentTimer = watchRinseTimer(context);
    if (treatmentTimer.isIdle) {
      return PrimaryButton.small(localize.startTimer, () {
        AnalyticsService.shared.track("started_rinsing_timer", null);
        _startAnimation();
        treatmentTimer.start();
      });
    }

    return PrimaryButton.small(localize.next, treatmentTimer.isRunning ? null : _completeRinse);
  }

  Widget _getProgressIndicator() {
    double size = MediaQuery.of(context).size.width - 100;
    final treatmentTimer = watchRinseTimer(context);
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        children: [
          SizedBox(
            height: size,
            child: Lottie.asset(
              "assets/videos/timer_lottie.json",
              controller: _controller,
              fit: BoxFit.fill,
              onLoaded: (composition) {
                _animationDuration = composition.duration;
                if (_isRunning) {
                  _startAnimation();
                }
              },
            ),
          ),
          Center(
            child: Container(
              height: size - 90,
              width: size - 90,
              margin: const EdgeInsets.all(5),
              child: CurvedCircularProgressIndicator(
                value: 1 - treatmentTimer.remainingDurationAsProgress,
                strokeWidth: 8,
                color: AppColors.lightGreen,
                backgroundColor: AppColors.gray4,
              ),
            ),
          ),
          Center(
            child: Text(
              treatmentTimer.secondsValue,
              style: TextStyle(fontSize: 50.pixelScale(context)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getIndications() {
    final localize = getAppLocalizations(context);
    final treatmentTimer = watchRinseTimer(context);
    final progress = treatmentTimer.remainingDurationAsProgress;
    return Column(
      children: [
        Indication(
          shouldShow: progress < 0.5,
          child: Column(
            children: [
              TimerComponent.text(localize.rinseYourMouth),
              const SizedBox(height: 10),
              IndicationWhy(
                  text: localize.why,
                  child: TimerComponent.text(localize.theLightSensitiveLiquidSticksToThePlaque,
                      style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                      padding: const EdgeInsets.symmetric(horizontal: 20)))
            ],
          ),
        ),
        Indication(
          shouldShow: progress > 0.5 && !treatmentTimer.isCompleted,
          child: TimerComponent.text(localize.goodYoureGettingThereJustKeepGoing),
        ),
        Indication(
          shouldShow: treatmentTimer.isCompleted,
          child: Column(
            children: [
              TimerComponent.text(localize.greatJob, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              TimerComponent.text(localize.youCanNowSpitTheLiquidOut),
            ],
          ),
        ),
      ],
    );
  }
}
