import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/timer_indicator/timer_indicator.dart';
import 'package:lumoral_mobile_app/firebase_options.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/providers/treatments_date_range.dart';
import 'package:lumoral_mobile_app/providers/zoom_checker.dart';
import 'package:lumoral_mobile_app/services/local_notification_service.dart';
import 'package:provider/provider.dart';
import 'navigators/root_navigator.dart';
import 'package:lumoral_mobile_app/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:timezone/data/latest_all.dart' as tz_init;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  tz_init.initializeTimeZones();
  final TimezoneInfo timeZoneInfo = await FlutterTimezone.getLocalTimezone();
  final String timeZoneName = timeZoneInfo.identifier;  
  tz.setLocalLocation(tz.getLocation(timeZoneName));
  await LocalNotificationService().init();  
  await initHiveForFlutter();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => TreatmentsDateRange()),
      ChangeNotifierProvider(create: (_) => TreatmentTimerController()),
      ChangeNotifierProvider(create: (_) => SubscriptionsController()),
      ChangeNotifierProvider(create: (_) => AppLocale()),
      ChangeNotifierProvider(create: (_) => ZoomChecker()),
      Provider(create: (_) => EventStream(), dispose: (_, stream) => stream.dispose()),
      ChangeNotifierProvider(create: (_) => Cart()),
      ChangeNotifierProvider(create: (_) => ShopifyStore())
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  late TimerNavigatorObserver timerNavigatorObserver;

  @override
  void initState() {
    context.read<AppLocale>().init();
    context.read<ZoomChecker>().init();
    _initTimerNavigatorObserver();
    super.initState();
  }

  // Some of the routes are pushed in the root, we need to handle those too.
  _initTimerNavigatorObserver() {
    final emit = context.read<EventStream>().emit;
    timerNavigatorObserver = TimerNavigatorObserver(
        onPush: () => emit(const Event(EventType.timerIndicator, metadata: false)),
        onPop: () => emit(const Event(EventType.timerIndicator, metadata: true)));
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.select<AppLocale?, Locale>((value) => value?.locale ?? const Locale('en'));

    return MaterialApp(
      title: 'Lumoral',
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('fi'),
        Locale('sv'),
      ],
      locale: locale,
      navigatorObservers: [timerNavigatorObserver],
      theme: ThemeData(
          colorScheme:
              ColorScheme.light(primary: AppColors.lightPurple, onSurface: Colors.black, surfaceTint: Colors.white),
          timePickerTheme: TimePickerThemeData(
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              entryModeIconColor: AppColors.purple,
              backgroundColor: Colors.white,
              hourMinuteTextColor: WidgetStateColor.resolveWith(
                  (states) => states.contains(WidgetState.selected) ? Colors.white : Colors.black),
              hourMinuteColor: WidgetStateColor.resolveWith(
                  (states) => states.contains(WidgetState.selected) ? AppColors.lightPurple : AppColors.lightPurple2),
              dialBackgroundColor: AppColors.lightPurple2,
              dialHandColor: AppColors.lightPurple,
              dialTextColor: Colors.black),
          scaffoldBackgroundColor: const Color.fromARGB(255, 242, 242, 242),
          primaryColor: AppColors.lightPurple,
          fontFamily: "Helvetica Neue"
        ),
      home: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) {
          if (didPop) {
            return;
          }
          context.read<EventStream>().emit(const Event(EventType.androidBackTapped));
        },        
        child: const RootNavigator(),
      ),
      builder: (context, child) {
        return MediaQuery(
          // We don't handle device settings yet
          data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child!,
        );
      },
    );
  }
}
