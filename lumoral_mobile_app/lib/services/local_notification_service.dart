import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:open_settings_plus/open_settings_plus.dart';

class LocalNotificationService {
  /// Factory for a singleton instance of [LocalNotificationService].
  factory LocalNotificationService() => _instance;
  static final LocalNotificationService _instance = LocalNotificationService._();
  LocalNotificationService._();

  late final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
	late final IOSFlutterLocalNotificationsPlugin? _iosFlutterLocalNotificationsPlugin;
	late final AndroidFlutterLocalNotificationsPlugin? _androidFlutterLocalNotificationsPlugin;

  Future<void> init() async {
    _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    const initializationSettingsAndroid = AndroidInitializationSettings('ic_launcher');
    const initializationSettingsDarwin = DarwinInitializationSettings(
      requestSoundPermission: false,
      requestBadgePermission: false,
      requestAlertPermission: false,
    );
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);

		
    if (Platform.isIOS) {
      _iosFlutterLocalNotificationsPlugin = _flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    } else if (Platform.isAndroid) {
      _androidFlutterLocalNotificationsPlugin = _flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    }
  }

  Future<bool?> authorizeNotifications() async {
    bool? permissions;

    if (Platform.isIOS) {
      permissions = await _iosFlutterLocalNotificationsPlugin?.requestPermissions(
				alert: true,
				badge: true,
				sound: true,
			);
    } else if (Platform.isAndroid) {
      permissions = await _androidFlutterLocalNotificationsPlugin?.requestExactAlarmsPermission();
			if (permissions == true) {
      	permissions = await _androidFlutterLocalNotificationsPlugin?.requestNotificationsPermission();
			}
    }
    return permissions;
  }

  Future<bool?> notificationsGranted() async {
    bool? determined;
    if (Platform.isIOS) {
      final iosNotifications = await _iosFlutterLocalNotificationsPlugin?.checkPermissions();
      determined = iosNotifications?.isEnabled;
    } else if (Platform.isAndroid) {
      determined = await _androidFlutterLocalNotificationsPlugin?.canScheduleExactNotifications();
			if (determined == true) {
      	determined = await _androidFlutterLocalNotificationsPlugin?.areNotificationsEnabled();
			}
    }
    return determined;
  }

  Future<void> setNotifications(List<String> treatments, String title, String body) async {
    _flutterLocalNotificationsPlugin.cancelAll();

    for (final (index, treatment) in treatments.indexed) {
      var time = tz.TZDateTime.parse(tz.local, treatment);

      if (time.isAfter(tz.TZDateTime.now(tz.local))) {
        await _flutterLocalNotificationsPlugin.zonedSchedule(
            index,
            title,
            body,
            time,
            const NotificationDetails(
              android: AndroidNotificationDetails(
								'lumoral_notifications',
								'Treatment notifications',
              	channelDescription: 'Lumoral notifications about your schedule',
							),
						),
            androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
				);
      }
    }
  }

  static void openNotificationSettings() {
    final settings = OpenSettingsPlus.shared;
    if (settings is OpenSettingsPlusAndroid) {
      settings.appNotification();
    } else if (settings is OpenSettingsPlusIOS) {
      settings.appSettings();
    }
  }
}