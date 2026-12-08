import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/common/week_sessions.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/reschedule.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/date.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class HomeRescheduleTreatment extends StatelessWidget {
  final VoidCallback onClose;
  late final WeekSessionsController controller;

  HomeRescheduleTreatment(List<WeekSession> sessions, this.onClose, {super.key}) {
    controller = WeekSessionsController(sessions, true, () {});
  }
  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return GraphQLProvider(
      client: client,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.5,
                        child: Text(localize.rescheduleATreatment,
                            softWrap: true, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                      ),
                      const Spacer(),
                      IconButton(onPressed: onClose, icon: const Icon(Icons.close))
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(localize.changeOfPlans, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 12),
                  WeekSessionsComponent(controller),
                  const SizedBox(height: 20),
                  _confirmButton(context)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _confirmButton(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Mutation$Reschedule$Widget(
        options: WidgetOptions$Mutation$Reschedule(onCompleted: (p0, p1) {
          context.read<EventStream>().emit(const Event(EventType.scheduleChange));
          onClose();
          _sendAnalytics();
        }, onError: (error) {
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(ToastState.error, localize.errorReschedulingTreatment)));
        }),
        builder: (mutate, result) {
          return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            PrimaryButton.small(localize.confirm, () {
              String currentDate = controller.data
                      .firstWhere((element) => element.borderColor == AppColors.lightPurple)
                      .time
                      ?.toUtc()
                      .toIso8601String() ??
                  '';
              String newDate = controller.data
                      .firstWhere((element) => element.status == WeekSessionStatus.selected)
                      .time
                      ?.toUtc()
                      .toIso8601String() ??
                  '';
              mutate(Variables$Mutation$Reschedule(
                  input: Input$RescheduleInput(currentDate: currentDate, newDate: newDate)));
            }, isLoading: result?.isLoading == true)
          ]);
        });
  }

  _sendAnalytics() {
    String currentDate = controller.data
            .firstWhere((element) => element.borderColor == AppColors.lightPurple)
            .time
            ?.toUtc()
            .toIso8601String() ??
        '';
    String newDate = controller.data
            .firstWhere((element) => element.status == WeekSessionStatus.selected)
            .time
            ?.toUtc()
            .toIso8601String() ??
        '';
    AnalyticsService.shared
        .track("rescheduled_session", {"date": toYearMonthDay(currentDate), "new_date": toYearMonthDay(newDate)});
  }
}
