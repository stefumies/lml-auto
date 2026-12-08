import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/app_tour/app_tour.dart';
import 'package:lumoral_mobile_app/common/app_tour/painter.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/common/timer_indicator/timer_indicator.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/schedule_upsert.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/navigators/home_navigator.dart';
import 'package:lumoral_mobile_app/navigators/login_navigator.dart';
import 'package:lumoral_mobile_app/navigators/profile_navigator.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_page.dart';
import 'package:lumoral_mobile_app/pages/stats/statistics_page.dart';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/providers/treatments_date_range.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:lumoral_mobile_app/services/shopify_services/shopify_api.dart';
import 'package:lumoral_mobile_app/services/shopify_storefront_services/storefront_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/widget.dart';
import 'package:provider/provider.dart';
import '../pages/store/store_listing_page.dart';

class RootNavigator extends StatefulWidget {
  const RootNavigator({super.key});

  @override
  State<StatefulWidget> createState() {
    return _RootNavigatorState();
  }
}

class _RootNavigatorState extends State<RootNavigator> with WidgetsBindingObserver {
  final timerKey = GlobalKey(debugLabel: "timer_button");
  final bottomBarKey = GlobalKey(debugLabel: "bottom_bar");
  final List<ToastConfiguration?> _toasts = [];

  late final List<Widget> _screens;
  late TimerIndicator timerIndicator;
  late TimerNavigatorObserver timerNavigatorObserver;

  StreamSubscription<User?>? _sub;
  Widget? _popup;
  bool _isLoggedIn = false;
  bool _showTimer = false;
  String _selectedTab = "Home";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _handleEvents();
    // Listen for authentication changes
    _handleAuthChanges();
    // set the clients based on country code
    context.read<ShopifyStore>().addListener(_storeListener);
    // Handle the visibility of the timer indicator
    timerIndicator = TimerIndicator(timerKey, context);
    timerNavigatorObserver =
        TimerNavigatorObserver(onPush: timerIndicator.removeTimerOverlay, onPop: timerIndicator.handleTimerOverlay);
    // Set content screens
    _screens = [
      const HomeNavigator(),
      const StatisticsPage(),
      const ProfileNavigator(),
      const LumoralStorePage(),
    ];
  }

  @override
  void dispose() {
    context.read<ShopifyStore>().removeListener(_storeListener);
    _sub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<TreatmentsDateRange>().reset();
      context.read<TreatmentTimerController>().resume();
      context.read<EventStream>().emit(const Event(EventType.refetchTreatments));
    }
    if (state == AppLifecycleState.inactive) {
      context.read<TreatmentTimerController>().pause();
    }
  }

  void _handleAuthChanges() {
    final store = context.read<ShopifyStore>();
    final cart = context.read<Cart>();
    final subscriptionsController = context.read<SubscriptionsController>();

    _sub = FirebaseAuth.instance.authStateChanges().listen((user) async {
      if (user == null) {
        await HiveStore().box.clear();
        _selectedTab = "Home";
      } else {
        AnalyticsService.shared.track("signed_in", null);
        subscriptionsController.fetchSubscriptions();
        cart.config(store.selectedCountryCode ?? "");
        AnalyticsService.shared.setUserId();
      }
      setState(() {
        _isLoggedIn = user != null;
      });
    });
  }

  void _storeListener() {
    final store = context.read<ShopifyStore>();
    final cart = context.read<Cart>();
    final subscriptionsController = context.read<SubscriptionsController>();
    updateAdminClient(store.selectedCountryCode);
    updateStorefrontClient(store.selectedCountryCode);
    subscriptionsController.fetchSubscriptions();
    cart.config(store.selectedCountryCode ?? "");
  }

  void _handleEvents() {
    final stream = context.read<EventStream>();
    // App tour
    stream.on(
        EventType.showAppTour,
        (event) => Future.delayed(const Duration(milliseconds: 200))
            // ignore: use_build_context_synchronously
            .then((value) => _startGuide(context, bottomBarKey, timerKey)));
    // Toast
    stream.on(EventType.presentToast, (event) => _showToast(event.metadata));
    stream.on(
      EventType.presentPopup,
      (event) => setState(() {
        timerIndicator.removeTimerOverlay();
        _popup = event.metadata;
      }),
    );
    stream.on(
      EventType.dismissPopup,
      (event) => setState(() {
        timerIndicator.handleTimerOverlay();
        _popup = null;
      }),
    );
    // Timer Page
    stream.on(EventType.showTimer, (event) => setState(() => _showTimer = true));
    // Store
    stream.on(EventType.goToStore, (event) => setState(() => _selectedTab = "Store"));
    // jump to stats
    stream.on(
        EventType.showStats,
        (event) =>
            Future.delayed(const Duration(milliseconds: 200)).then((value) => setState(() => _selectedTab = "Stats")));
    // Timer indicator
    stream.on(EventType.timerIndicator,
        (event) => event.metadata as bool ? timerIndicator.handleTimerOverlay() : timerIndicator.removeTimerOverlay());
    // Android back handler
    stream.on(EventType.androidBackTapped, (event) {
      if (_popup != null) {
        setState(() => _popup = null);
        return;
      }
      if (_isLoggedIn == false) {
        stream.emit(const Event(EventType.popToParentScreen, metadata: "auth"));
        return;
      }
      if (_showTimer) {
        stream.emit(const Event(EventType.popToParentScreen, metadata: "Timer"));
      } else {
        stream.emit(Event(EventType.popToParentScreen, metadata: _selectedTab));
      }
    });
  }

  void _showToast(ToastConfiguration config) {
    AnalyticsService.shared.track(
        "toast_appeared", {"test": config.text, "is_error": config.state == ToastState.error ? "true" : "false"});
    setState(() {
      _toasts.insert(0, config);
    });
    Future.delayed(const Duration(seconds: 5), () {
      setState(() {
        if (_toasts.isNotEmpty) {
          _toasts.removeLast();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final shouldUpdateUser = context.select<AppLocale?, bool>((value) => value?.shouldUpdateUser ?? false);
    return Scaffold(
      body: Stack(children: [
        Navigator(
            observers: [
              timerNavigatorObserver
            ],
            pages: [
              MaterialPage(
                  child: _isLoggedIn && !shouldUpdateUser ? _content : _onboarding, key: const ValueKey("RootPage")),
              if (_showTimer) const MaterialPage(child: TimerPage(), key: ValueKey("TimerPage"))
            ],
            onDidRemovePage: (Page page) {
              if (_showTimer) {
                _showTimer = false;
              }
            }),
        if (_popup != null) _popup!,
        if (_toasts.isNotEmpty)
          SafeArea(
            child: Column(
              children: [
                ..._toasts
                    .asMap()
                    .entries
                    .map((entry) => PopupContainerView(
                        Toast(entry.value!, () {
                          setState(() {
                            _toasts.removeAt(entry.key);
                          });
                        }),
                        Colors.transparent,
                        MainAxisAlignment.start))
                    .toList()
              ],
            ),
          ),
      ]),
    );
  }

  Widget get _onboarding => const OnboardingNavigator();

  Widget get _content => Scaffold(
        extendBody: true,
        body: NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              final percentage = notification.metrics.pixels / notification.metrics.maxScrollExtent * 100;
              if (percentage > 90) {
                timerIndicator.removeTimerOverlay();
              } else {
                timerIndicator.handleTimerOverlay();
              }
              return true;
            },
            child: _selectedScreen),
        floatingActionButton: Transform.scale(
          key: timerKey,
          scale: 1.3,
          child: FloatingActionButton(
              shape: const CircleBorder(),
              backgroundColor: AppColors.lightPurple,
              onPressed: () {
                setState(() {
                  _showTimer = true;
                });
              },
              child: Padding(
                  padding: const EdgeInsets.all(16), child: SvgPicture.asset("assets/images/timer_tab_bar_icon.svg"))),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: _bottomBar,
      );

  Widget get _selectedScreen {
    List<String> tabs = ["Home", "Stats", "Profile", "Store"];
    return IndexedStack(
      index: tabs.indexOf(_selectedTab),
      children: _screens,
    );
  }

  Widget get _bottomBar => BottomAppBar(
        key: bottomBarKey,
        color: Colors.white,
        surfaceTintColor: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 15,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var item in ["Home", "Stats", "Timer", "Profile", "Store"])
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        if (item != "Timer") {
                          if (_selectedTab == item) {
                            context.read<EventStream>().emit(Event(EventType.popToRoot, metadata: item));
                          }
                          setState(() {
                            _selectedTab = item;
                          });
                        }
                      },
                      child: _bottomBarItem(
                        item,
                        item == "Timer" ? null : "${item.toLowerCase()}_tab_bar_icon",
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );

  Color _getBarItemColor(String text) {
    if (text == "Timer") {
      return AppColors.lightPurple;
    }
    if (_selectedTab == text) {
      return Colors.black;
    }
    return AppColors.gray3;
  }

  String _getBarItemText(String text) {
    final localize = getAppLocalizations(context);
    return {
          "Home": localize.home,
          "Stats": localize.stats,
          "Timer": localize.timer,
          "Profile": localize.profile,
          "Store": localize.store
        }[text] ??
        "";
  }

  Widget _bottomBarItem(String text, String? assetName) {
    final color = _getBarItemColor(text);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (assetName != null)
          Opacity(
            opacity: _selectedTab == text ? 1 : 0.3,
            child: SvgPicture.asset(
              "assets/images/$assetName.svg",
            ),
          ),
        if (assetName == null) const SizedBox(height: 32),
        const SizedBox(height: 4),
        Text(_getBarItemText(text), style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13, color: color)),
      ],
    );
  }
}

_startGuide(BuildContext context, GlobalKey bottomBarKey, GlobalKey timerKey) {
  final localize = getAppLocalizations(context);
  late AppTour appTour;
  List<AppTourItem> items = [
    AppTourItem(
        shapeFocus: ShapeFocus.roundedSquare,
        hint: AppTourItemHint(actions: [
          HintActionButton(
              text: localize.getStarted,
              onPressed: () {
                appTour.nextItem();
              })
        ], position: HintPosition.center, text: localize.welcomeNowWellShowYouAround)),
    AppTourItem(
        globalKey: bottomBarKey,
        shapeFocus: ShapeFocus.roundedSquare,
        hint: AppTourItemHint(position: HintPosition.componentTop, text: localize.fromTheBottomNavigationBar)),
    AppTourItem(
        globalKey: timerKey,
        shapeFocus: ShapeFocus.oval,
        radius: WidgetUtils.getSize(timerKey).width - 16,
        hint: AppTourItemHint(position: HintPosition.componentTop, text: localize.theTimerIconIsYourBestAlly)),
    AppTourItem(
        shapeFocus: ShapeFocus.roundedSquare,
        hint: AppTourItemHint(actions: [
          GraphQLProvider(
            client: client,
            child: Mutation$ScheduleUpsert$Widget(
              options: WidgetOptions$Mutation$ScheduleUpsert(
                onCompleted: (_, result) {
                  context.read<EventStream>().emit(const Event(EventType.refetchTreatments));
                  appTour.skipAll();
                },
                onError: (_) => context.read<EventStream>().emit(Event(EventType.presentToast,
                    metadata: ToastConfiguration(ToastState.error, localize.errorCreatingSchedule))),
              ),
              builder: (mutate, result) {
                return HintActionButton(
                  text: localize.setUpSchedule,
                  onPressed: () {
                    mutate(Variables$Mutation$ScheduleUpsert(
                        input: Input$ScheduleUpsertInput(schedule: [
                      Input$ScheduleDayWithTimeInput(dayOfWeek: 1, hour: 19, minute: 30),
                      Input$ScheduleDayWithTimeInput(dayOfWeek: 3, hour: 19, minute: 30)
                    ])));
                  },
                  isLoading: result?.isLoading,
                );
              },
            ),
          ),
          HintActionButton(
              text: localize.editSchedule,
              onPressed: () {
                appTour.skipAll();
                context.read<EventStream>().emit(const Event(EventType.showSchedule));
              })
        ], position: HintPosition.center, text: localize.dentistsAndDentalHygienistsRecommend))
  ];
  appTour = AppTour(context, items);
  appTour.start();
}
