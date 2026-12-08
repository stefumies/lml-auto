import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_treatments.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/treatment_upsert.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/timer/sliders.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/date.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';
import '../../services/lumoral_services/lumoral_api.dart';

class TreatmentInputPopup extends StatefulWidget {
  late final SlidersController slidersController;
  late final DateTime treatmentDate;
  final Query$Treatments$customer$treatments feedbackInformation;
  final VoidCallback onClose;

  TreatmentInputPopup(this.feedbackInformation, this.onClose, {super.key}) {
    slidersController = SlidersController(feedbackInformation.feedback);
    treatmentDate = DateTime.parse(feedbackInformation.date).toLocal();
  }

  @override
  State<StatefulWidget> createState() {
    return _TreatmentInputPopupState();
  }
}

class _TreatmentInputPopupState extends State<TreatmentInputPopup> {
  bool treatmentDoneCheckboxEnabled = false;

  bool get showsMarkAsDone {
    return widget.feedbackInformation.feedback.isEmpty == true;
  }

  bool get shouldIgnoreFeedback =>
      widget.slidersController.prefilled?.isEmpty == false &&
      widget.treatmentDate.difference(DateTime.now()).inDays != 0;

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return GraphQLProvider(
      client: client,
      child: Mutation$TreatmentUpsert$Widget(
        options: WidgetOptions$Mutation$TreatmentUpsert(onCompleted: (p0, p1) {
          context.read<EventStream>().emit(const Event(EventType.refetchTreatments));
          widget.onClose();
          AnalyticsService.shared.track("created_treatment", {
            "use_time": useTime,
            "date": widget.feedbackInformation.session?.startedAt != null
                ? toYearMonthDay(widget.feedbackInformation.session!.startedAt)
                : "-"
          });
          Map<String, dynamic> response = Map<String, dynamic>.from(widget.slidersController.response);
          // firebase doesnt like booleans
          response.forEach((key, value) {
            if (value is bool) {
              response[key] = value.toString();
            }
          });
          AnalyticsService.shared.track("added_feedback", response);
        }, onError: (error) {
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(ToastState.error, localize.errorInputtingTreatment)));
        }),
        builder: (mutate, result) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.88),
              child: Container(
                decoration:
                    const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.5,
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(
                                      "${getLocalizedMonth(context, widget.treatmentDate)} ${DateFormat.d().format(widget.treatmentDate)}",
                                      softWrap: true,
                                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                                  Text(widget.treatmentDate.year.toString(),
                                      softWrap: true,
                                      style:
                                          TextStyle(color: AppColors.gray3, fontSize: 28, fontWeight: FontWeight.w700)),
                                ]),
                              ),
                              const Spacer(),
                              IconButton(onPressed: widget.onClose, icon: const Icon(Icons.close))
                            ],
                          ),
                          const SizedBox(height: 30),
                          Wrap(
                              runSpacing: 10,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Wrap(
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          localize.useTime,
                                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                                        ),
                                        Text(localize.startTime,
                                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700))
                                      ],
                                    ),
                                    const SizedBox(width: 30),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          useTime,
                                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                        ),
                                        Text(startTime,
                                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))
                                      ],
                                    ),
                                  ],
                                ),
                                if (showsMarkAsDone) _treatmentDoneCheckbox,
                              ]),
                          if ((showsMarkAsDone && treatmentDoneCheckboxEnabled) || !showsMarkAsDone)
                            const SizedBox(height: 30),
                          if ((showsMarkAsDone && treatmentDoneCheckboxEnabled) || !showsMarkAsDone)
                            IgnorePointer(
                                ignoring: shouldIgnoreFeedback,
                                child: Sliders(
                                  controller: widget.slidersController,
                                  isActive: !shouldIgnoreFeedback,
                                )),
                          const SizedBox(height: 30),
                          Center(
                            child: PrimaryButton.small(localize.done, () {
                              _done(mutate);
                            }, isLoading: result?.isLoading == true),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  _done(mutate) {
    if (shouldIgnoreFeedback) {
      return widget.onClose();
    }

    if (showsMarkAsDone && treatmentDoneCheckboxEnabled || !showsMarkAsDone) {
      List<Input$TreatmentFeedbackInput> feedbacks = widget.slidersController.response.keys
          .map((e) => Input$TreatmentFeedbackInput(questionId: e, response: widget.slidersController.response[e]))
          .toList();
      mutate(Variables$Mutation$TreatmentUpsert(
          input: Input$TreatmentUpsertInput(date: widget.feedbackInformation.date, feedback: feedbacks)));
    }
  }

  Widget get _treatmentDoneCheckbox {
    return Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.start, children: [
      SizedBox(
        height: 30,
        width: 30,
        child: Transform.scale(
          scale: 1.5,
          child: Checkbox(
            fillColor: WidgetStatePropertyAll(treatmentDoneCheckboxEnabled ? AppColors.lightPurple : AppColors.gray1),
            side: BorderSide(color: AppColors.gray4),
            activeColor: AppColors.lightPurple,
            value: treatmentDoneCheckboxEnabled,
            onChanged: (_) {
              setState(() {
                treatmentDoneCheckboxEnabled = !treatmentDoneCheckboxEnabled;
              });
            },
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
          ),
        ),
      ),
      Text(getAppLocalizations(context).markAsDone,
          softWrap: true, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
    ]);
  }

  String get useTime {
    final session = widget.feedbackInformation.session;
    if (session == null) {
      return "-";
    }
    final diff = _stringToDate(session.finishedAt).difference(_stringToDate(session.startedAt));
    if (diff.inMinutes == 0) {
      return "${diff.inSeconds.toString().padLeft(2, '0')} sec";
    }
    return "${diff.inMinutes.toString().padLeft(2, '0')} min";
  }

  String get startTime {
    final session = widget.feedbackInformation.session;
    if (session?.startedAt == null) {
      return "-";
    }
    final hour = _stringToDate(session?.startedAt).hour.toString().padLeft(2, '0');
    final minute = _stringToDate(session?.startedAt).minute.toString().padLeft(2, '0');
    return "$hour:$minute";
  }

  DateTime _stringToDate(string) {
    return DateTime.parse(string).toLocal();
  }
}
