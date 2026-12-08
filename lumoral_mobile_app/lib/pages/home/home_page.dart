import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/common/week_sessions.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_treatments.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/home/home_bottom_components.dart';
import 'package:lumoral_mobile_app/pages/home/home_reschedule_treatment.dart';
import 'package:lumoral_mobile_app/pages/home/treatment_input_popup.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/services/local_notification_service.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/date.dart';
import 'package:lumoral_mobile_app/providers/treatments_date_range.dart';
import 'package:lumoral_mobile_app/utils/formatter.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:collection/collection.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onGoInstructions;
  final Function onEditCalendar;
  const HomePage(this.onGoInstructions, this.onEditCalendar, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  final _notificationService = LocalNotificationService();
  late DateTime _focusedDay;
  CalendarFormat _calendarFormat = CalendarFormat.week;
  DateTime _now = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  Future<QueryResult<Query$Treatments>?> Function()? _refetch;
  String? _displayName = FirebaseAuth.instance.currentUser?.displayName;
  StreamSubscription<User?>? _userStreamSub;

  @override
  void initState() {
    final stream = context.read<EventStream>();
    stream.on(EventType.scheduleChange, _handleRefetch);
    stream.on(EventType.refetchTreatments, _handleRefetch);
    _focusedDay = _now;
    _setStreamSub();
    _notificationService.authorizeNotifications();
    super.initState();
  }

  @override
  void dispose() {
    _userStreamSub?.cancel();
    super.dispose();
  }

  void _setStreamSub() {
    _userStreamSub = FirebaseAuth.instance.userChanges().listen((event) async {
      if (_displayName != event?.displayName) {
        setState(() {
          _displayName = event?.displayName;
        });
      }
    });
  }

  void _handleRefetch(_) {
    if (mounted && _refetch != null) {
      _refetch!();
    }
  }

  void _handleAppTour(bool hasNoTreatments) {
    const FlutterSecureStorage().read(key: 'app_tour_started_for').then((uid) {
      if (hasNoTreatments && uid != FirebaseAuth.instance.currentUser?.uid) {
        // ignore: use_build_context_synchronously
        context.read<EventStream>().emit(const Event(EventType.showAppTour));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final treatmentsDateRange = context.read<TreatmentsDateRange>();

    return GraphQLProvider(
      client: client,
      child: Query$Treatments$Widget(
        options: Options$Query$Treatments(
            fetchPolicy: FetchPolicy.cacheAndNetwork,
            variables: Variables$Query$Treatments(
              input: Input$TreatmentDateRangeInput(from: treatmentsDateRange.from, to: treatmentsDateRange.to),
            ),
            onError: (error) {
              context.read<EventStream>().emit(Event(EventType.presentToast,
                  metadata: ToastConfiguration(ToastState.error, getAppLocalizations(context).errorLoadingTreatments)));
            },
            onComplete: (_, result) {
              if (result != null) {
                _now = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
                _handleAppTour(result.customer.treatments.isEmpty);
              }
              _scheduleNotificationsOnSuccess(result);
              _updateUserTreatmentActivities(result);
            }),
        builder: (result, {fetchMore, refetch}) {
          _refetch = refetch;
          return Scaffold(
              appBar: lumoralAppBar(actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: IconButton(
                      onPressed: widget.onGoInstructions, icon: SvgPicture.asset("assets/images/question_mark.svg")),
                )
              ]),
              body: _content(result));
        },
      ),
    );
  }

  _scheduleNotificationsOnSuccess(result) {
    if (result?.customer != null && context.mounted) {
      List<String> treatmentDates = List<String>.from(result!.customer.treatments.map((e) => e.date).toList());
      List<String> localDates = treatmentDates.map((e) => DateTime.parse(e).toLocal().toIso8601String()).toList();
      _notificationService.setNotifications(localDates, getAppLocalizations(context).treatmentTimeNotificationTitle, getAppLocalizations(context).treatmentTimeNotificationBody);
    }
  }

  Widget _content(QueryResult<Query$Treatments> result) {
    final localize = getAppLocalizations(context);
    return CustomScrollView(
      slivers: [
        lumoralSilverAppBar(localize.hiFirstname(formatName(_displayName))),
        SliverToBoxAdapter(
            child: Container(
          color: Colors.white,
          child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(children: [_tableCalendar(result), const SizedBox(height: 22), _calendarFooter()])),
        )),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 2,
            child: Visibility(
              visible: result.isLoading,
              child: LinearProgressIndicator(
                minHeight: 2,
                color: AppColors.lightPurple,
              ),
            ),
          ),
        ),
        const HomeBottomComponents(),
        const SliverBottomPadding()
      ],
    );
  }

  Widget _tableCalendar(QueryResult<Query$Treatments> result) {
    List<Query$Treatments$customer$treatments> treatments = result.parsedData?.customer.treatments ?? [];
    return TableCalendar(
        availableGestures: AvailableGestures.horizontalSwipe,
        headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            leftChevronIcon: Icon(Icons.chevron_left, color: Colors.black),
            rightChevronIcon: Icon(Icons.chevron_right, color: Colors.black)),
        calendarBuilders: CalendarBuilders(headerTitleBuilder: (context, day) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _calendarFormat = _calendarFormat == CalendarFormat.week ? CalendarFormat.month : CalendarFormat.week;
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                    child: Text("${getLocalizedMonth(context, day)} ${DateFormat.y().format(day)}",
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16))),
                const SizedBox(width: 5),
                Icon(_calendarFormat == CalendarFormat.week ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                    color: Colors.black)
              ],
            ),
          );
        }, todayBuilder: (context, day, focusedDay) {
          return _dateContainer(treatments, day, false);
        }, outsideBuilder: (context, day, focusedDay) {
          return _dateContainer(treatments, day, true);
        }, defaultBuilder: (context, day, focusedDay) {
          return _dateContainer(treatments, day, false);
        }),
        locale: context.read<AppLocale>().locale.languageCode,
        calendarFormat: _calendarFormat,
        startingDayOfWeek: StartingDayOfWeek.monday,
        currentDay: _now,
        focusedDay: _focusedDay,
        firstDay: DateTime(2022, 12, 31),
        onDaySelected: (selectedDay, focusedDay) {
          _focusedDay = selectedDay;
          if (treatments.where((element) => isSameDate(element.date, asDate: selectedDay)).isEmpty == true) {
            // no action for days without treatment
            return;
          }
          Query$Treatments$customer$treatments? treatment =
              treatments.firstWhereOrNull((element) => isSameDate(element.date, asDate: selectedDay));
          if (selectedDay.isBefore(_now) || treatment?.state == Enum$TreatmentState.DONE) {
            _presentTreatmentFeedbackPopup(
                treatments.firstWhereOrNull((element) => isSameDate(element.date, asDate: selectedDay))!);
          } else {
            _rescheduleSession(selectedDay, treatments);
          }
        },
        lastDay: DateTime(2030, 12, 31));
  }

  Widget _dateContainer(List<Query$Treatments$customer$treatments> treatments, DateTime date, bool outsider) {
    double height = 34;
    Query$Treatments$customer$treatments? treatment =
        treatments.firstWhereOrNull((element) => isSameDate(element.date, asDate: date));

    Widget backgroundWidget = Container(color: Colors.white, height: height, width: height);
    Color textColor = Colors.black;

    if (isSameDate(date, asDate: _now)) {
      textColor = Colors.white;
      backgroundWidget = Container(
        height: height,
        width: height,
        decoration:
            BoxDecoration(color: AppColors.lightBlue, borderRadius: const BorderRadius.all(Radius.circular(17))),
      );
    }
    if (treatment != null) {
      if (treatment.state == Enum$TreatmentState.MISSED) {
        backgroundWidget = SvgPicture.asset(
          "assets/images/missed_treatment.svg",
          height: height,
          width: height,
        );
      } else {
        if (isSameDate(date, asDate: _now)) {
          textColor = treatment.state == Enum$TreatmentState.DONE ? Colors.black : Colors.white;
          backgroundWidget = Container(
            height: height + 4,
            width: height + 4,
            decoration: BoxDecoration(
                color: AppColors.lightPurple.withAlpha(treatment.state == Enum$TreatmentState.DONE ? 51 : 255),
                borderRadius: const BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.blue, width: 2)),
            child: Container(
                height: height + 4,
                width: height + 4,
                decoration: BoxDecoration(
                    color: AppColors.lightPurple.withAlpha(treatment.state == Enum$TreatmentState.DONE ? 51 : 255),
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    border: Border.all(color: Colors.white, width: 2))),
          );
        } else {
          textColor = treatment.state == Enum$TreatmentState.DONE ? Colors.black : Colors.white;
          backgroundWidget = Container(
            height: height,
            width: height,
            decoration: BoxDecoration(
                color: AppColors.lightPurple.withAlpha(treatment.state == Enum$TreatmentState.DONE ? 51 : 255),
                borderRadius: const BorderRadius.all(Radius.circular(17))),
          );
        }
      }
    }
    return Opacity(
      opacity: outsider ? 0.2 : 1,
      child: Stack(alignment: Alignment.center, children: [
        backgroundWidget,
        Padding(
            padding: const EdgeInsets.all(7),
            child: Text(date.day.toString(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: textColor)))
      ]),
    );
  }

  Widget _calendarFooter() {
    final localize = getAppLocalizations(context);
    return Align(
        alignment: Alignment.bottomLeft,
        child: GestureDetector(
          onTap: () {
            widget.onEditCalendar();
          },
          child: Row(
            children: <Widget>[
              SvgPicture.asset(
                "assets/images/edit_schedule.svg",
                width: 20,
                height: 20,
              ),
              const SizedBox(width: 8),
              Text(
                localize.editSchedule,
                style: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ));
  }

  List<WeekSession> _getReschedulePopupSessions(
      DateTime selectedDay, List<Query$Treatments$customer$treatments> treatments) {
    String treatmentDateString =
        treatments.firstWhereOrNull((t) => isSameDate(t.date, asDate: selectedDay))?.date ?? '';
    DateTime treatmentDate = DateTime.parse(treatmentDateString).toLocal();
    DateTime start =
        treatmentDate.subtract(Duration(days: selectedDay.weekday + 6)); // gets previous monday (first in calendar row)
    DateTime end = treatmentDate.add(Duration(
        days: DateTime.daysPerWeek +
            DateTime.daysPerWeek -
            selectedDay.weekday)); // gets sunday (last in calendar row) from the second week
    List<WeekSession> sessions = [];

    // this for loop creates the sessions for the two weeks.
    for (int i = 0; i <= end.difference(start).inDays; i++) {
      DateTime date = start.add(Duration(days: i));
      bool plannedTreatment =
          treatments.map((e) => e.date).firstWhereOrNull((element) => isSameDate(element, asDate: date)) != null;
      WeekSessionStatus status = WeekSessionStatus.enabled;
      if (date.isBefore(_now)) {
        status = WeekSessionStatus.disabled;
      } else if (isSameDate(date, asDate: selectedDay)) {
        status = WeekSessionStatus.selected;
      } else if (plannedTreatment) {
        status = WeekSessionStatus.prefilled;
      }
      final weekday = date.weekday == 7 ? 0 : date.weekday;
      final session = WeekSession(Week.values.firstWhereOrNull((element) => element.intValue == weekday) ?? Week.mon,
          date, status, status == WeekSessionStatus.selected ? AppColors.lightPurple : null);
      sessions.add(session);
    }
    return sessions;
  }

  _rescheduleSession(DateTime selectedDay, List<Query$Treatments$customer$treatments> treatments) {
    _presentTreatmentReschedulePopup(_getReschedulePopupSessions(selectedDay, treatments));
  }

  _presentTreatmentFeedbackPopup(feedback) {
    Widget popup = PopupContainerView(
        TreatmentInputPopup(feedback, () {
          context.read<EventStream>().emit(const Event(EventType.dismissPopup));
        }),
        Colors.black.withAlpha(100),
        MainAxisAlignment.center);
    context.read<EventStream>().emit(Event(EventType.presentPopup, metadata: popup));
  }

  _presentTreatmentReschedulePopup(rescheduleSession) {
    Widget popup = PopupContainerView(
        HomeRescheduleTreatment(rescheduleSession, () {
          context.read<EventStream>().emit(const Event(EventType.dismissPopup));
        }),
        Colors.black.withAlpha(100),
        MainAxisAlignment.center);
    context.read<EventStream>().emit(Event(EventType.presentPopup, metadata: popup));
  }

  _updateUserTreatmentActivities(Query$Treatments? result) {
    if (result?.customer != null) {
      context.read<EventStream>().emit(Event(EventType.updateAccountActivities,
          metadata: AccountActivity(AccountActivityType.setupSchedule, result!.customer.treatments.isEmpty, null)));

      String? reminderExists = result.customer.treatments
          .firstWhereOrNull((element) => element.state == Enum$TreatmentState.FUTURE_TREATMENT)
          ?.date;
      DateTime? reminderDate;
      if (reminderExists != null) {
        reminderDate = DateTime.parse(reminderExists);
      }
      context.read<EventStream>().emit(Event(EventType.updateAccountActivities,
          metadata: AccountActivity(
              AccountActivityType.treatmentReminder,
              reminderDate != null,
              reminderDate != null
                  ? {
                      "sessions": _getReschedulePopupSessions(reminderDate, result.customer.treatments),
                      "days_left": reminderDate.difference(DateTime.now().copyWith(hour: 0, minute: 0)).inDays
                    }
                  : null)));
    }
  }
}
