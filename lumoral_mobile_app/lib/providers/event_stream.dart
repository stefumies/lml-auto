import 'dart:async';

enum EventType {
  refetchTreatments,
  showAppTour,
  showStats,
  scheduleChange,
  presentToast,
  presentPopup,
  dismissPopup,
  removeInstructionOverlay,
  showSchedule,
  popToRoot,
  popToParentScreen,
  androidBackTapped,
  showTimer,
  goToStore,
  updateAccountActivities,
  timerIndicator,
  localeChange
}

class Event<T> {
  final EventType eventType;
  final T? metadata;

  const Event(this.eventType, {this.metadata});
}

class EventStream {
  final _streamController = StreamController<Event?>.broadcast();

  void emit(Event event) {
    _streamController.add(event);
  }

  StreamSubscription<Event?> on(EventType eventType, Function(Event event) callback) {
    return _streamController.stream.listen((streamEvent) {
      if (eventType == streamEvent?.eventType) {
        callback(streamEvent!);
      }
    });
  }

  void dispose() {
    _streamController.close();
  }
}
