import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_stats.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/stats/statistics_page.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_component.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_page_layout.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class TreatmentDoneComponent extends StatefulWidget {
  final void Function() callback;

  const TreatmentDoneComponent({required this.callback, super.key});

  @override
  State<StatefulWidget> createState() {
    return _TreatmentDoneComponentState();
  }
}

class _TreatmentDoneComponentState extends State<TreatmentDoneComponent> {
  bool _isLottieDisplayed = true;

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Query$Stats$Widget(
        options: Options$Query$Stats(
            variables: Variables$Query$Stats(
                input: Input$FeedbackStatInput(last: 8),
                sessionsPerWeekInput2: Input$SessionWeeklyStatInput(lastWeeks: 8)),
            fetchPolicy: FetchPolicy.cacheFirst),
        builder: (result, {fetchMore, refetch}) {
          if (result.isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.lightPurple,
              ),
            );
          }
          return TimerPageLayout(
            backgroundColor: AppColors.purple,
            opacityColor: Colors.transparent,
            bodyFlex: 12,
            lottie: _isLottieDisplayed
                ? Center(
                    child: Lottie.asset(
                      "assets/videos/confetti_lottie.json",
                      fit: BoxFit.fill,
                      repeat: false,
                      onLoaded: (composition) {
                        Future.delayed(composition.duration, () {
                          if (mounted) {
                            setState(() => _isLottieDisplayed = false);
                          }
                        });
                      },
                    ),
                  )
                : null,
            body: Column(
              children: [
                TimerComponent.richText(
                    "${localize.excellentIfYouLikeYouCanCheckYourOralHealthActivitiesOnTheStatisticsPage} ",
                    children: <TextSpan>[
                      TextSpan(
                        text: localize.statisticsPage,
                        style: const TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                          decorationThickness: 2,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.read<EventStream>().emit(const Event(EventType.showStats));
                            widget.callback();
                          },
                      ),
                      const TextSpan(text: "."),
                    ],
                    style: const TextStyle(color: Colors.white)),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 10),
                  child: WeeksUse(
                    result.parsedData!.customer.stats.sessionsPerWeek,
                    textColor: Colors.white,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _getNumberOfTreatments(
                        result.parsedData?.customer.stats.sessionCount.last30Days ?? 0, localize.treatmentsThisMonth),
                    _getNumberOfTreatments(
                        result.parsedData?.customer.stats.sessionCount.last12Months ?? 0, localize.treatmentsThisYear),
                  ],
                ),
              ],
            ),
            bottomAppBar: BottomAppBar(
              color: AppColors.purple,
              shadowColor: Colors.transparent,
              surfaceTintColor: AppColors.purple,
              height: 100,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PrimaryButton.small(
                    localize.done,
                    widget.callback,
                  )
                ],
              ),
            ),
          );
        });
  }

  Widget _getNumberOfTreatments(int number, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(number.toString(),
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.3,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                description,
                softWrap: true,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
