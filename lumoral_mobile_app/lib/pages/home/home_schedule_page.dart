import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_box.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/common/week_sessions.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_data.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_schedule.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/schedule_upsert.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/home/notifications_page.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/services/local_notification_service.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class HomeSchedulePage extends StatefulWidget {
  const HomeSchedulePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeSchedulePageState();
  }
}

class _HomeSchedulePageState extends State<HomeSchedulePage> {
  final _dropdownController = TextEditingController();
  final _notificationService = LocalNotificationService();
  late WeekSessionsController _weekSessionsController;
  List<Query$CustomerSchedule$scheduleRecommendations>? _templates;
  Function()? _refetch;
  bool _userScheduleLoaded = false;

  @override
  void initState() {
    super.initState();
    _weekSessionsController = WeekSessionsController(null, false, _onWeekSessionsComponentChange);
    context.read<EventStream>().on(EventType.localeChange, (event) {
      if (mounted && _refetch != null) {
        _userScheduleLoaded = false;
        _refetch!();
      }
    });
  }

  DropdownMenuEntry get _defaultMenuEntry => DropdownMenuEntry(
      value: Week.values.map((v) => WeekSession(v, null, WeekSessionStatus.enabled)).toList(),
      label: getAppLocalizations(context).manualSelection);

  void _onCustomerSchedule(QueryResult<Query$CustomerSchedule> result) {
    if (result.parsedData != null) {
      _templates = result.parsedData!.scheduleRecommendations;
      final schedule = result.parsedData!.customer.schedule;
      if (schedule != null) {
        final current = _userScheduleLoaded ? _weekSessionsController.graphQlInput : schedule.daysWithTime;
        _weekSessionsController.data =
            List<WeekSession>.from(Week.values.map((e) => WeekSession.fromTemplate((current), e)));
        _userScheduleLoaded = true;
        _onWeekSessionsComponentChange();
      }
    }
  }

  void _onScheduleUpsertComplete(Mutation$ScheduleUpsert? result) {
    final customer = client.value.readQuery$Customer()?.customer;
    final schedule = result?.scheduleUpsert.schedule;
    // update cache
    if (customer != null && schedule != null) {
      client.value.writeQuery$Customer(
        data: Query$Customer(
          customer: customer.copyWith(
              schedule: Query$Customer$customer$schedule(
                  daysWithTime: schedule.daysWithTime
                      .map((s) => Query$Customer$customer$schedule$daysWithTime(
                          dayOfWeek: s.dayOfWeek, minute: s.minute, hour: s.hour))
                      .toList())),
        ),
      );
    }
    Navigator.of(context).pop();
    context.read<EventStream>().emit(const Event(EventType.scheduleChange));
    final days = _weekSessionsController.data
        .where((e) {
          return e.status == WeekSessionStatus.selected && e.time != null;
        })
        .toList()
        .map((e) {
          return e.week.name;
        })
        .toString();
    AnalyticsService.shared.track("set_up_schedule", {"type": _dropdownController.text, "days": days});
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return GraphQLProvider(
      client: client,
      child: Query$CustomerSchedule$Widget(
          options: Options$Query$CustomerSchedule(fetchPolicy: FetchPolicy.cacheAndNetwork),
          builder: (result, {fetchMore, refetch}) {
            _refetch ??= refetch;
            _onCustomerSchedule(result);
            return Mutation$ScheduleUpsert$Widget(
                options: WidgetOptions$Mutation$ScheduleUpsert(
                    onError: (error) {
                      context.read<EventStream>().emit(Event(EventType.presentToast,
                          metadata: ToastConfiguration(ToastState.error, localize.errorSettingUpSchedule)));
                    },
                    onCompleted: (p0, result) => _onScheduleUpsertComplete(result)),
                builder: (mutate, mutateResult) {
                  return Scaffold(
                    appBar: lumoralAppBar(),
                    body: CustomScrollView(
                      slivers: [
                        lumoralSilverAppBar(localize.mySchedule),
                        SliverToBoxAdapter(child: _content(result.isLoading)),
                        SliverToBoxAdapter(child: _text),
                        SliverToBoxAdapter(
                            child: _button(
                                result.isLoading
                                    ? null
                                    : () {
                                        _setNotifications(() {
                                          mutate(Variables$Mutation$ScheduleUpsert(
                                              input: Input$ScheduleUpsertInput(
                                                  schedule: _weekSessionsController.graphQlInput)));
                                        });
                                      },
                                mutateResult?.isLoading == true)),
                        const SliverBottomPadding()
                      ],
                    ),
                  );
                });
          }),
    );
  }

  Widget _content(bool loading) {
    return LumoralAppBox(
      null,
      loading,
      !loading
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                _templateDropdown(),
                const SizedBox(height: 20),
                WeekSessionsComponent(_weekSessionsController)
              ]),
            )
          : const Text(""),
    );
  }

  Widget _templateDropdown() {
    return DropdownMenu(
        width: MediaQuery.of(context).size.width - 84,
        inputDecorationTheme: InputDecorationTheme(
            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray2, width: 1)),
            filled: true,
            labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            fillColor: AppColors.gray1),
        controller: _dropdownController,
        dropdownMenuEntries: _dropdownEntries(),
        onSelected: (value) {
          setState(() {
            _weekSessionsController.data = value ?? _weekSessionsController.data;
          });
        });
  }

  _onWeekSessionsComponentChange() {
    final selectedSessions =
        _weekSessionsController.data.where((element) => element.status == WeekSessionStatus.selected).toList();

    final index = (_templates ?? []).indexWhere((element) => element.daysWithTime.length == selectedSessions.length);

    _dropdownController.text = index != -1 && _templates != null ? _templates![index].title : _defaultMenuEntry.label;
  }

  List<DropdownMenuEntry> _dropdownEntries() {
    List<DropdownMenuEntry<List<WeekSession>?>> items = (_templates ?? [])
        .map((entry) => DropdownMenuEntry(
            value: List<WeekSession>.from(Week.values.map((e) => WeekSession.fromTemplate((entry.daysWithTime), e))),
            label: entry.title))
        .toList();
    return [_defaultMenuEntry, ...items];
  }

  Widget get _text => Padding(
        padding: const EdgeInsets.only(top: 30, left: 46, right: 46, bottom: 48),
        child: Text(getAppLocalizations(context).howOftenShouldIUseLumoral,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontStyle: FontStyle.italic)),
      );

  Widget _button(mutate, isLoading) {
    return Padding(
      padding: EdgeInsets.only(bottom: 22.pixelScale(context)),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [PrimaryButton.small(getAppLocalizations(context).setUpSchedule, mutate, isLoading: isLoading)]),
    );
  }

  _setNotifications(VoidCallback onComplete) async {
    final granted = await _notificationService.notificationsGranted();
    if (granted == true) {
      onComplete();
    } else {
      // ignore: use_build_context_synchronously
      context.read<EventStream>().emit(
            Event(
              EventType.presentPopup,
              metadata: NotificationsPage(
                () async {
                  final authorized = await _notificationService.authorizeNotifications();
                  AnalyticsService.shared.track("granted_notification_permission", {"granted": authorized.toString()});
                  // ignore: use_build_context_synchronously
                  context.read<EventStream>().emit(const Event(EventType.dismissPopup));
                  onComplete();
                },
              ),
            ),
          );
    }
  }
}
