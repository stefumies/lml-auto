import 'dart:async';

import 'package:flutter/material.dart';

class TreatmentTimer {
  DateTime? _startedAt;
  DateTime? _finishedAt;
  Timer? _timer;
  Duration _duration = Duration.zero;
  bool _isRunning = false;
  bool _isSkipped = false;
  int _remainingTimeInMilliseconds = 0;
  Function? _notifyListeners;

  TreatmentTimer(Duration duration, notifyListeners) {
    _startedAt = null;
    _finishedAt = null;
    _isRunning = false;
    _isSkipped = false;
    _timer = null;
    _duration = duration;
    _remainingTimeInMilliseconds = _duration.inMilliseconds;
    _notifyListeners = notifyListeners;
  }

  void _reset() {
    _startedAt = null;
    _finishedAt = null;
    _isRunning = false;
    _isSkipped = false;
    _remainingTimeInMilliseconds = _duration.inMilliseconds;
    _timer?.cancel();
  }

  DateTime get startedAt => _startedAt ?? DateTime.now();

  DateTime get finishedAt => _finishedAt ?? DateTime.now();

  bool get isRunning => _isRunning;

  bool get isSkipped => _isSkipped;

  bool get isCompleted => _startedAt != null && _finishedAt != null;

  bool get isIdle => _startedAt == null && _finishedAt == null;

  bool get isActive => _startedAt != null && _finishedAt == null && !_isSkipped;

  Duration get remainingDuration => Duration(milliseconds: _remainingTimeInMilliseconds);

  double get remainingDurationAsProgress =>
      (_duration.inMilliseconds - _remainingTimeInMilliseconds) / _duration.inMilliseconds;

  String get minutesValue {
    final currentDuration = Duration(milliseconds: _remainingTimeInMilliseconds);
    final minutes = currentDuration.inSeconds ~/ 60;
    final seconds = currentDuration.inSeconds % 60;
    return "${minutes.toInt().toString().padLeft(2, '0')}.${seconds.toInt().toString().padLeft(2, '0')}";
  }

  String get secondsValue =>
      Duration(milliseconds: _remainingTimeInMilliseconds).inSeconds.toInt().toString().padLeft(2, '0');

  void _updateRemainingTime() {
    if (_isRunning == true && _remainingTimeInMilliseconds > 0) {
      _remainingTimeInMilliseconds -= 10;
      if (_remainingTimeInMilliseconds == 0) {
        finish();
      } else {
        _notifyListeners!();
      }
    }
  }

  void start() {
    _startedAt = DateTime.now();
    _isRunning = true;
    _isSkipped = false;
    _timer = Timer.periodic(
      const Duration(milliseconds: 10),
      (Timer timer) {
        _updateRemainingTime();
      },
    );
  }

  void finish() {
    _finishedAt = _startedAt?.add(Duration(milliseconds: _duration.inMilliseconds - _remainingTimeInMilliseconds));
    _isRunning = false;
    _timer?.cancel();
    _notifyListeners!();
  }

  void pause() {
    _isRunning = false;
    _notifyListeners!();
  }

  void resume() {
    _isRunning = true;
    _notifyListeners!();
  }

  void resumeFromCurrentDate() {
    final pausedDuration = DateTime.now()
        .difference(_startedAt!.add(Duration(milliseconds: _duration.inMilliseconds - _remainingTimeInMilliseconds)));
    final updatedTimeInMilliseconds = _remainingTimeInMilliseconds - pausedDuration.inMilliseconds;
    if (updatedTimeInMilliseconds <= 0) {
      _remainingTimeInMilliseconds = 0;
      finish();
    } else {
      _isRunning = true;
      _remainingTimeInMilliseconds = updatedTimeInMilliseconds;
      _notifyListeners!();
    }
  }

  void toggle() {
    _isRunning = !_isRunning;
    _notifyListeners!();
  }

  void skip() {
    if (_remainingTimeInMilliseconds > 0) {
      _reset();
      _isSkipped = true;
      _notifyListeners!();
    }
  }

  void reset() {
    _reset();
    _notifyListeners!();
  }
}

class TreatmentTimerController with ChangeNotifier {
  TreatmentTimer? _rinseTimer;
  TreatmentTimer? _deviceTimer;

  TreatmentTimerController() {
    _rinseTimer = TreatmentTimer(const Duration(minutes: 1), notifyListeners);
    _deviceTimer = TreatmentTimer(const Duration(minutes: 10), notifyListeners);
  }

  TreatmentTimer get rinseTimer => _rinseTimer!;

  TreatmentTimer get deviceTimer => _deviceTimer!;

  TreatmentTimer? get _current {
    if (_rinseTimer?.isActive == true) {
      return _rinseTimer;
    }
    if (_deviceTimer?.isActive == true) {
      return _deviceTimer;
    }
    return null;
  }

  bool get hasActiveTimer => _rinseTimer!.isActive || _deviceTimer!.isActive;

  void pause() {
    _current?.pause();
  }

  void resume() {
    _current?.resumeFromCurrentDate();
  }

  void reset() {
    _rinseTimer?.reset();
    _deviceTimer?.reset();
  }
}
