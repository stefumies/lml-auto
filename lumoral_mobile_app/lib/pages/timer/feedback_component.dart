import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_data.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_treatments.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/treatment_upsert.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/timer/sliders.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_component.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_page_layout.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/date.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/provider_selectors.dart';
import 'package:provider/provider.dart';

class FeedbackComponent extends StatefulWidget {
  final void Function() callback;
  final Query$Customer$customer? customer;

  const FeedbackComponent({required this.callback, required this.customer, super.key});

  @override
  State<StatefulWidget> createState() {
    return _FeedbackComponentState();
  }
}

class _FeedbackComponentState extends State<FeedbackComponent> {
  late SlidersController slidersController;

  List<Query$Treatments$customer$treatments$feedback>? _getSlidersControllerPrefilled() {
    final treatment = widget.customer?.latestDoneTreatment;
    if (treatment == null) {
      return null;
    }
    if (!isSameDate(DateTime.now(), asDate: treatment.date)) {
      return null;
    }
    return treatment.feedback
        .map((f) => Query$Treatments$customer$treatments$feedback(
            response: f.response,
            question: Query$Treatments$customer$treatments$feedback$question(
                id: f.question.id, text: f.question.text, expectedType: f.question.expectedType)))
        .toList();
  }

  Variables$Mutation$TreatmentUpsert _getVariables() {
    final List<Input$TreatmentFeedbackInput> feedback = slidersController.response.keys
        .map((e) => Input$TreatmentFeedbackInput(questionId: e, response: slidersController.response[e]))
        .toList();
    final treatmentTimer = readDeviceTimer(context);
    return Variables$Mutation$TreatmentUpsert(
      input: Input$TreatmentUpsertInput(
        date: treatmentTimer.startedAt.toUtc().toIso8601String(),
        session: Input$TreatmentSessionInput(
            startedAt: treatmentTimer.startedAt.toUtc().toIso8601String(),
            finishedAt: treatmentTimer.finishedAt.toUtc().toIso8601String()),
        feedback: feedback,
      ),
    );
  }

  void _handleTreatmentUpdate(Mutation$TreatmentUpsert$treatmentUpsert$treatment? treatment) {
    if (treatment == null) {
      return;
    }
    readRinseTimer(context).reset();
    readDeviceTimer(context).reset();
    final treatmentTimer = readDeviceTimer(context);
    context.read<EventStream>().emit(const Event(EventType.refetchTreatments));
    String useTime = "${treatmentTimer.startedAt.difference(treatmentTimer.finishedAt).inMinutes} mins";
    AnalyticsService.shared
        .track("created_treatment", {"use_time": useTime, "date": toYearMonthDay(treatment.session!.startedAt)});
    Map<String, dynamic> response = Map<String, dynamic>.from(slidersController.response);
    // firebase doesnt like booleans
    response.forEach((key, value) {
      if (value is bool) {
        response[key] = value.toString();
      }
    });
    AnalyticsService.shared.track("added_feedback", response);
    widget.callback();
  }

  @override
  void initState() {
    super.initState();
    slidersController = SlidersController(_getSlidersControllerPrefilled());
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Mutation$TreatmentUpsert$Widget(
      options: WidgetOptions$Mutation$TreatmentUpsert(
        onCompleted: (_, result) => _handleTreatmentUpdate(result?.treatmentUpsert.treatment),
      ),
      builder: (mutate, result) {
        return TimerPageLayout(
          bodyFlex: 14,
          body: Column(
            children: [
              TimerComponent.text(localize.wellDoneNowBrushYourTeeth),
              const SizedBox(height: 20),
              Icon(
                Icons.check_circle,
                color: AppColors.lightPurple,
                size: (MediaQuery.of(context).size.height * 0.25).pixelScale(context),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Sliders(controller: slidersController),
              )
            ],
          ),
          bottomAppBar: BottomAppBar(
            height: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PrimaryButton.small(
                  localize.next,
                  result?.isLoading == true ? null : () => mutate(_getVariables()),
                  isLoading: result?.isLoading,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
