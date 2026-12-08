import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/progress_indicator/progress_indicator.dart';
import 'package:lumoral_mobile_app/pages/timer/indication.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_component.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_page_layout.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/provider_selectors.dart';
import 'package:provider/provider.dart';

class DeviceCountdownComponent extends StatefulWidget {
  final void Function() callback;

  const DeviceCountdownComponent({required this.callback, super.key});

  @override
  State<StatefulWidget> createState() {
    return _DeviceCountdownComponentState();
  }
}

class _DeviceCountdownComponentState extends State<DeviceCountdownComponent> with TickerProviderStateMixin {
  final ValueNotifier _completed = ValueNotifier(false);
  late final AnimationController _controller;
  Duration? _animationDuration;
  bool _canContinue = true;
  bool _showFinishTreatmentConfirmation = false;

  void _completeTreatment() {
    if (!_canContinue) {
      return;
    }
    _canContinue = false;
    final treatmentTimer = readDeviceTimer(context);
    if (!treatmentTimer.isCompleted) {
      treatmentTimer.finish();
    }
    AnalyticsService.shared.track("finished_10min_treatment", null);
    widget.callback();
  }

  void _onDurationComplete() {
    if (mounted && _completed.value == true) {
      Future.delayed(const Duration(milliseconds: 200), _completeTreatment);
    }
  }

  @override
  void initState() {
    _completed.value = readDeviceTimer(context).isCompleted;
    _onDurationComplete();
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

  bool get _isRunning => context.read<TreatmentTimerController>().deviceTimer.isRunning;

  void _startAnimation() {
    _controller
      ..duration = _animationDuration
      ..forward()
      ..repeat();
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    final treatmentTimer = watchDeviceTimer(context);
    if (treatmentTimer.remainingDuration.inSeconds == 0) {
      _completed.value = treatmentTimer.isCompleted;
    }
    return TimerPageLayout(
      header: _getProgressIndicator(),
      body: _getIndications(),
      bodyFlex: 7,
      bottomAppBar: BottomAppBar(
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                AnimatedOpacity(
                  opacity: !treatmentTimer.isActive ? 1 : 0,
                  duration: const Duration(milliseconds: 100),
                  child: Visibility(
                      visible: !treatmentTimer.isActive,
                      child: PrimaryButton.small(
                        treatmentTimer.isCompleted ? localize.next : localize.startTimer,
                        treatmentTimer.isRunning
                            ? null
                            : () {
                                if (treatmentTimer.isCompleted) {
                                  _completeTreatment();
                                } else {
                                  AnalyticsService.shared.track("started_device_timer", null);
                                  _startAnimation();
                                  treatmentTimer.start();
                                }
                              },
                      )),
                ),
                AnimatedOpacity(
                  opacity: treatmentTimer.isActive ? 1 : 0,
                  duration: const Duration(milliseconds: 100),
                  child: Visibility(
                    visible: treatmentTimer.isActive,
                    child: TextButton(
                      onPressed: () {
                        if (_showFinishTreatmentConfirmation == false) {
                          setState(() {
                            _showFinishTreatmentConfirmation = true;
                          });
                          Future.delayed(const Duration(seconds: 3), () {
                            if (mounted == false) return;
                            setState(() {
                              _showFinishTreatmentConfirmation = false;
                            });
                          });
                        } else {
                          _completeTreatment();
                        }
                      },
                      child: Text(
                        _showFinishTreatmentConfirmation
                            ? localize.tapAgainToEndTreatmentNow
                            : localize.endTreatmentNow,
                        style: TextStyle(color: _showFinishTreatmentConfirmation ? Colors.red : null),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _getProgressIndicator() {
    final size = MediaQuery.of(context).size.width - 100;
    final treatmentTimer = watchDeviceTimer(context);
    return SizedBox(
      width: size,
      height: size,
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
                color: AppColors.lightPurple,
                backgroundColor: AppColors.gray4,
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              treatmentTimer.minutesValue,
              style: TextStyle(fontSize: 50.pixelScale(context)),
              textAlign: TextAlign.center,
            ),
          ),
          AnimatedOpacity(
            opacity: treatmentTimer.isIdle || treatmentTimer.isCompleted ? 0 : 1,
            duration: const Duration(milliseconds: 500),
            child: Align(
              alignment: const Alignment(0.0, 0.5),
              child: IconButton(
                color: AppColors.lightPurple,
                alignment: Alignment.center,
                iconSize: 50.pixelScale(context),
                onPressed: () {
                  setState(() {
                    if (treatmentTimer.isRunning) {
                      _controller.stop();
                      treatmentTimer.pause();
                    } else {
                      _startAnimation();
                      treatmentTimer.resume();
                      _showFinishTreatmentConfirmation = false;
                    }
                  });
                },
                icon: Icon(
                  treatmentTimer.isRunning ? Icons.pause_circle_outline_outlined : Icons.play_circle_outline_outlined,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getIndications() {
    final localize = getAppLocalizations(context);
    final treatmentTimer = watchDeviceTimer(context);
    final progress = treatmentTimer.remainingDurationAsProgress;
    return Column(
      children: [
        Indication(
          shouldShow: treatmentTimer.isIdle,
          child: TimerComponent.text(localize.readyPressThePowerButtonOnTheCable),
        ),
        Indication(
          shouldShow: progress > 0 && progress < 0.25,
          child: Column(
            children: [
              TimerComponent.text(localize.theDeviceHeatsUpDuringTheUse),
              const SizedBox(height: 10),
              IndicationWhy(
                text: localize.why,
                child: TimerComponent.text(localize.typicallyTheDevicesTemperatureDecreasesAfterTheFirstUse,
                    style: const TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20)),
              ),
            ],
          ),
        ),
        Indication(
          shouldShow: progress > 0.25 && progress < 0.50,
          child: TimerComponent.text(localize.isYourMouthProducingALotOfSaliva),
        ),
        Indication(
          shouldShow: progress > 0.50 && progress < 0.75,
          child: Column(
            children: [
              TimerComponent.text(localize.areYourLumorinseTabletsRunningOut),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.read<EventStream>().emit(const Event(EventType.goToStore));
                  Navigator.pop(context);
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(AppColors.lightGreen),
                ),
                child: Text(
                  localize.goToStore,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              )
            ],
          ),
        ),
        Indication(
          shouldShow: progress > 0.75,
          child: TimerComponent.text(localize.creatingANewRoutineTakesSomeTime),
        ),
      ],
    );
  }
}
