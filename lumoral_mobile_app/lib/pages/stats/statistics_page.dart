import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_box.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_stats.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/home/home_bottom_components.dart';
import 'package:lumoral_mobile_app/pages/stats/statictics_chart.dart';
import 'package:lumoral_mobile_app/pages/stats/statistics_numerical_component.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/zoom_checker.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/hex_color.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _StatisticsPageState();
  }
}

class _StatisticsPageState extends State<StatisticsPage> {
  void Function()? _refetch;
  List<Query$Stats$customer$stats$feedback> chartLines = [];
  List<Query$Stats$customer$stats$feedback> selectedLines = [];

  @override
  void initState() {
    final stream = context.read<EventStream>();
    stream.on(EventType.refetchTreatments, _handleRefetch);
    stream.on(EventType.localeChange, _handleRefetch);
    super.initState();
  }

  void _handleRefetch(_) {
    if (mounted && _refetch != null) {
      _refetch!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(client: client, child: Scaffold(appBar: lumoralAppBar(), body: _body));
  }

  Widget get _body => Query$Stats$Widget(
      options: Options$Query$Stats(
          fetchPolicy: FetchPolicy.noCache,
          variables: Variables$Query$Stats(
              input: Input$FeedbackStatInput(last: 8),
              sessionsPerWeekInput2: Input$SessionWeeklyStatInput(lastWeeks: 8)),
          onError: (error) {
            context.read<EventStream>().emit(Event(EventType.presentToast,
                metadata: ToastConfiguration(ToastState.error, getAppLocalizations(context).errorLoadingStatistics)));
          },
          onComplete: (p0, p1) {
            if (p1?.customer != null) {
              chartLines = p1!.customer.stats.feedback;
              selectedLines = [...chartLines];

              context.read<EventStream>().emit(Event(EventType.updateAccountActivities,
                  metadata: AccountActivity(
                      AccountActivityType.viewOralHealth, p1.customer.stats.feedback.isEmpty == false, null)));
            }
          }),
      builder: (result, {fetchMore, refetch}) {
        final localize = getAppLocalizations(context);
        _refetch ??= refetch;
        if (chartLines.isEmpty == false) {
          return CustomScrollView(
            slivers: [
              lumoralSilverAppBar(localize.myStatistics),
              SliverToBoxAdapter(child: _lineChart),
              SliverToBoxAdapter(
                child: LumoralAppBox(
                  localize.myLumoralUseInTheLast8Weeks,
                  false,
                  WeeksUse(result.parsedData?.customer.stats.sessionsPerWeek),
                  padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
                ),
              ),
              _statisticsHeader,
              _statisticsSection(List<int>.from([
                result.parsedData!.customer.stats.sessionCount.last12Months,
                result.parsedData!.customer.stats.sessionCount.last30Days,
                result.parsedData!.customer.stats.sessionCount.totalSessions,
              ])),
              const SliverBottomPadding()
            ],
          );
        } else {
          double width = MediaQuery.of(context).size.width;
          double height = MediaQuery.of(context).size.height;
          return CustomScrollView(
            slivers: [
              lumoralSilverAppBar(localize.myStatistics),
              SliverToBoxAdapter(
                  child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Column(
                  children: [
                    SizedBox(height: height / 14),
                    SvgPicture.asset("assets/images/empty_statistics.svg", height: width / 2, width: width / 2),
                    const SizedBox(height: 30),
                    Text(
                      localize.areYouIntoNumbersAndCharts,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ))
            ],
          );
        }
      });

  Widget get _lineChart {
    return LumoralAppBox(
      getAppLocalizations(context).myOralHealthEvolution,
      false,
      Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            SizedBox(
              height: 143,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (int i = 10; i >= 2; i = i - 2)
                    Text(i.toString(),
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray3)),
                  const SizedBox(height: 3),
                ],
              ),
            ),
            const SizedBox(width: 8),
            LineChart(selectedLines),
          ]),
          const SizedBox(height: 10),
          SingleChildScrollView(
            child: Wrap(
                direction: Axis.horizontal,
                crossAxisAlignment: WrapCrossAlignment.start,
                runSpacing: 12,
                spacing: 12,
                children: [
                  for (Query$Stats$customer$stats$feedback score in chartLines)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (selectedLines.contains(score)) {
                            selectedLines.removeWhere((element) => element == score);
                          } else {
                            selectedLines.add(score);
                          }
                        });
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              color: selectedLines.contains(score) ? _chartFilterColor(score) : Colors.white,
                              border: Border.all(color: _chartFilterColor(score), width: 2),
                              borderRadius: const BorderRadius.all(Radius.circular(20))),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7.5),
                            child: Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (_chartFilterShowsDot(score))
                                  Container(
                                    decoration: BoxDecoration(
                                        color: HexColor.fromHex(score.color),
                                        borderRadius: const BorderRadius.all(Radius.circular(5))),
                                    height: 10,
                                    width: 10,
                                  ),
                                if (_chartFilterShowsDot(score)) const SizedBox(width: 6),
                                Text(score.tag,
                                    style: TextStyle(
                                        color: selectedLines.contains(score) ? Colors.white : _chartFilterColor(score),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500))
                              ],
                            ),
                          )),
                    )
                ]),
          )
        ]),
      ),
    );
  }

  Color _chartFilterColor(Query$Stats$customer$stats$feedback score) {
    if (score.feedback.first.response is bool) {
      return Colors.black;
    } else {
      return HexColor.fromHex(score.color);
    }
  }

  bool _chartFilterShowsDot(Query$Stats$customer$stats$feedback score) {
    return score.feedback.first.response is bool;
  }

  Widget get _statisticsHeader {
    return SliverToBoxAdapter(
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Text(getAppLocalizations(context).statistics,
                style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w700))));
  }

  Widget _statisticsSection(List<int> numbers) {
    final localize = getAppLocalizations(context);
    List<String> descriptions = [localize.last12Months, localize.last30Days, localize.inTotal];

    return SliverPadding(
      padding: const EdgeInsets.all(22),
      sliver: SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 22,
              crossAxisSpacing: 22,
              childAspectRatio: context.read<ZoomChecker>().isZoomed ? 0.9 : 1.2),
          itemBuilder: (context, index) {
            return StatisticsNumericalComponent(numbers[index], descriptions[index]);
          },
          itemCount: descriptions.length),
    );
  }

  // TODO(sergei): Figure out do we need this code or not
  // ignore: unused_element
  Widget _streakSection(int weekCount) {
    return LumoralAppBox(
        "Streak",
        false,
        Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${weekCount.toString()} weeks",
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                const SizedBox(height: 11),
                Text("At least $weekCount treatments a week",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray3))
              ],
            ),
          ),
        ));
  }
}

class WeeksUse extends StatelessWidget {
  final List<Query$Stats$customer$stats$sessionsPerWeek>? sessionsPerWeek;
  final Color? textColor;

  const WeeksUse(this.sessionsPerWeek, {super.key, this.textColor});
  @override
  Widget build(BuildContext context) {
    final usage = sessionsPerWeek ?? List.empty();
    usage.sort((a, b) => a.year != b.year ? a.year.compareTo(b.year) : a.week.compareTo(b.week));
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (int i = 0; i < usage.length; i++)
              Column(
                children: [
                  _filledUsage(usage[i].totalSessions),
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: SizedBox(
                      width: 18,
                      child: Text(
                        usage[i].week.toString(),
                        textAlign: TextAlign.center,
                        style: TextStyle(color: textColor),
                      ),
                    ),
                  ),
                ],
              ),
            Column(
              children: [
                Opacity(
                  opacity: 0,
                  child: _filledUsage(0),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    getAppLocalizations(context).wk,
                    style: TextStyle(color: AppColors.gray3),
                  ),
                ),
              ],
            ),
          ]),
        ],
      ),
    );
  }

  int get _perWeekUsage => (sessionsPerWeek ?? List.empty()).map((value) => value.totalSessions).reduce(max);

  Widget _filledUsage(int usage) {
    int maxVal = max(usage, _perWeekUsage);
    return Column(children: [
      for (int i = 0; i < maxVal; i++)
        Container(
          margin: const EdgeInsets.symmetric(vertical: 1),
          width: 6,
          height: 100 / maxVal,
          decoration: BoxDecoration(
              color: AppColors.lightPurple.withAlpha(i >= maxVal - usage ? 255 : 64),
              borderRadius: const BorderRadius.all(Radius.circular(3))),
        )
    ]);
  }
}
