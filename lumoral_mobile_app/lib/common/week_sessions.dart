import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/utils/formatter.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

enum Week {
  mon,
  tue,
  wed,
  thu,
  fri,
  sat,
  sun;

  String fullName(BuildContext context) {
    final localize = getAppLocalizations(context);
    switch (this) {
      case Week.mon:
        return localize.monday;
      case Week.tue:
        return localize.tuesday;
      case Week.wed:
        return localize.wednesday;
      case Week.thu:
        return localize.thursday;
      case Week.fri:
        return localize.friday;
      case Week.sat:
        return localize.saturday;
      case Week.sun:
        return localize.sunday;
    }
  }

  String shortName(BuildContext context) {
    final localize = getAppLocalizations(context);
    switch (this) {
      case Week.mon:
        return localize.mon;
      case Week.tue:
        return localize.tue;
      case Week.wed:
        return localize.wed;
      case Week.thu:
        return localize.thu;
      case Week.fri:
        return localize.fri;
      case Week.sat:
        return localize.sat;
      case Week.sun:
        return localize.sun;
    }
  }

  int get intValue {
    switch (this) {
      case Week.sun:
        return 0;
      case Week.mon:
        return 1;
      case Week.tue:
        return 2;
      case Week.wed:
        return 3;
      case Week.thu:
        return 4;
      case Week.fri:
        return 5;
      case Week.sat:
        return 6;
    }
  }
}

enum WeekSessionStatus {
  enabled,
  disabled,
  prefilled,
  selected;

  Widget checkboxWidget({required Color? borderColor, required void Function(bool?)? onChanged}) {
    switch (this) {
      case WeekSessionStatus.prefilled:
        return WeekSessionsCheckbox(
          fillColor: WidgetStatePropertyAll(AppColors.gray4),
          value: true,
          onChanged: onChanged,
          side: BorderSide(color: borderColor ?? AppColors.gray4),
        );
      case WeekSessionStatus.disabled:
        return WeekSessionsCheckbox(
          fillColor: WidgetStatePropertyAll(AppColors.gray4),
          value: false,
          onChanged: onChanged,
          side: BorderSide(color: borderColor ?? AppColors.gray4),
        );
      case WeekSessionStatus.selected:
        return WeekSessionsCheckbox(
          fillColor: WidgetStatePropertyAll(AppColors.lightPurple),
          value: true,
          onChanged: onChanged,
          side: BorderSide(color: borderColor ?? AppColors.lightPurple),
        );
      case WeekSessionStatus.enabled:
        return WeekSessionsCheckbox(
          fillColor: WidgetStatePropertyAll(AppColors.gray1),
          value: false,
          onChanged: onChanged,
          side: BorderSide(color: borderColor ?? AppColors.gray4),
        );
    }
  }
}

class WeekSession {
  final Week week;
  final Color? borderColor;
  WeekSessionStatus status;
  DateTime? time;

  WeekSession(this.week, this.time, this.status, [this.borderColor]);

  factory WeekSession.fromTemplate(List<dynamic> template, Week week) {
    DateTime? date(dynamic dayWithTime) {
      if (dayWithTime == null) {
        return null;
      }
      return DateTime.now().copyWith(hour: dayWithTime.hour, minute: dayWithTime.minute);
    }

    return WeekSession(
        week,
        date(template.firstWhereOrNull((element) => element.dayOfWeek == week.intValue)),
        template.map((element) => element.dayOfWeek).contains(week.intValue)
            ? WeekSessionStatus.selected
            : WeekSessionStatus.enabled);
  }
}

class WeekSessionsController {
  List<WeekSession> data;
  bool forceOnlyOneInput;
  Function onChange;

  WeekSessionsController(List<WeekSession>? initialData, this.forceOnlyOneInput, this.onChange)
      : data = initialData ??
            [
              for (Week week in Week.values) WeekSession(week, DateTime.now(), WeekSessionStatus.enabled),
            ];

  List<Input$ScheduleDayWithTimeInput> get graphQlInput {
    return data
        .where((e) => e.status == WeekSessionStatus.selected && e.time != null)
        .map((e) =>
            Input$ScheduleDayWithTimeInput(dayOfWeek: e.week.intValue, hour: e.time!.hour, minute: e.time!.minute))
        .toList();
  }

  Map<int, Map<String, int>> get iosParams {
    Map<int, Map<String, int>> result = {};
    data.where((element) => element.status == WeekSessionStatus.selected && element.time != null).forEach((element) {
      result[element.week.intValue] = {"hour": element.time!.hour, "minute": element.time!.minute};
    });
    return result;
  }
}

class WeekSessionsCheckbox extends StatelessWidget {
  final bool value;
  final void Function(bool?)? onChanged;
  final WidgetStateProperty<Color?>? fillColor;
  final BorderSide? side;

  const WeekSessionsCheckbox({
    required this.value,
    required this.onChanged,
    this.fillColor,
    this.side,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1.5,
      child: Checkbox(
        fillColor: fillColor,
        value: value,
        onChanged: onChanged,
        side: side,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
      ),
    );
  }
}

class WeekSessionsComponent extends StatefulWidget {
  final WeekSessionsController controller;
  const WeekSessionsComponent(this.controller, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _WeekSessionsComponentState();
  }
}

class _WeekSessionsComponentState extends State<WeekSessionsComponent> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _checkboxes,
        _daysOfWeek,
        _timeSections,
      ],
    );
  }

  Widget get _daysOfWeek {
    return GridView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7, crossAxisSpacing: 16, mainAxisSpacing: 16),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Text(Week.values[index].shortName(context),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.gray3));
        },
        itemCount: Week.values.length);
  }

  Widget get _checkboxes {
    return GridView.builder(
        padding: EdgeInsets.zero,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7, crossAxisSpacing: 16, mainAxisSpacing: 16),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          WeekSession weekSession = widget.controller.data[index];
          return weekSession.status.checkboxWidget(
            borderColor: widget.controller.data[index].borderColor,
            onChanged: (_) {
              setState(() {
                if ([WeekSessionStatus.disabled, WeekSessionStatus.prefilled].contains(weekSession.status)) {
                  return;
                }
                if (widget.controller.forceOnlyOneInput) {
                  widget.controller.data
                      .firstWhereOrNull((element) => element.status == WeekSessionStatus.selected)
                      ?.status = WeekSessionStatus.enabled;
                  weekSession.status = WeekSessionStatus.selected;
                } else {
                  weekSession.status = weekSession.status == WeekSessionStatus.selected
                      ? WeekSessionStatus.enabled
                      : WeekSessionStatus.selected;
                  weekSession.time = weekSession.time ?? DateTime.now().copyWith(hour: 19, minute: 30);
                }
              });
              widget.controller.onChange();
            },
          );
        },
        itemCount: widget.controller.data.length);
  }

  Widget get _timeSections {
    List<WeekSession> selectedSessions =
        widget.controller.data.where((element) => element.status == WeekSessionStatus.selected).toList();
    return Column(children: [
      for (WeekSession session in selectedSessions)
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(
            session.week.fullName(context),
            style: const TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          TextButton(
              onPressed: () async {
                if (session.time != null) {
                  TimeOfDay? time = await showTimePicker(
                      builder: (BuildContext context, Widget? child) {
                        return MediaQuery(
                          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                          child: child!,
                        );
                      },
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(session.time!));
                  setState(() {
                    session.time = updateTime(session.time!, time!);
                  });
                }
              },
              child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.gray1,
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      border: Border.all(color: AppColors.gray2, width: 1)),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      "${formatTime(session.time?.hour)}:${formatTime(session.time?.minute)}",
                      style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  )))
        ])
    ]);
  }

  DateTime updateTime(DateTime currentDateTime, TimeOfDay newTime) {
    currentDateTime = DateTime(
      currentDateTime.year,
      currentDateTime.month,
      currentDateTime.day,
      newTime.hour,
      newTime.minute,
      currentDateTime.second,
    );
    return currentDateTime;
  }
}
