import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:provider/provider.dart';

TreatmentTimer readDeviceTimer(BuildContext context) {
  return context.read<TreatmentTimerController>().deviceTimer;
}

TreatmentTimer watchDeviceTimer(BuildContext context) {
  return context.watch<TreatmentTimerController>().deviceTimer;
}

TreatmentTimer readRinseTimer(BuildContext context) {
  return context.read<TreatmentTimerController>().rinseTimer;
}

TreatmentTimer watchRinseTimer(BuildContext context) {
  return context.watch<TreatmentTimerController>().rinseTimer;
}
