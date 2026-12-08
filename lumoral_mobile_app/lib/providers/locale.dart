import 'package:devicelocale/devicelocale.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';

class AppLocale with ChangeNotifier {
  Locale _locale = const Locale('en');
  List<Locale> _preferredLocales = [];
  // shouldUpdateUser controls whether or not to update the user before logging in.
  bool _shouldUpdateUser = false;

  Locale get locale => _locale;

  bool get shouldUpdateUser => _shouldUpdateUser;

  List<Locale> get preferredLocales => _preferredLocales;

  Future<void> init() async {
    _locale = await getLocale();
    _preferredLocales = await Devicelocale.preferredLanguagesAsLocales;
    notifyListeners();
  }

  void setShouldUpdateUser(bool value) {
    _shouldUpdateUser = value;
    notifyListeners();
  }

  Locale languageCodeToLocale(Enum$LanguageCode? languageCode) {
    return {
          Enum$LanguageCode.EN: const Locale('en'),
          Enum$LanguageCode.FI: const Locale('fi'),
          Enum$LanguageCode.SV: const Locale('sv')
        }[languageCode] ??
        const Locale('en');
  }

  Future<void> setLocaleFromLanguageCode(Enum$LanguageCode languageCode) async {
    await const FlutterSecureStorage().write(key: 'language_code', value: languageCode.name);
    _locale = languageCodeToLocale(languageCode);
    AnalyticsService.shared.track("set_app_language", {"language": languageCode.name});
    notifyListeners();
  }

  Future<Locale> getLocale() async {
    final languageCode = await const FlutterSecureStorage().read(key: 'language_code');
    if (languageCode != null) {
      return languageCodeToLocale(Enum$LanguageCode.values.byName(languageCode));
    }
    // We use the device locale only the first time
    // After that it will keep the user preference
    final locales = await Devicelocale.preferredLanguagesAsLocales;
    final preferredLanguageCode =
        locales.isNotEmpty ? locales[0].languageCode.toUpperCase() : Enum$LanguageCode.EN.name;
    await setLocaleFromLanguageCode(Enum$LanguageCode.values.byName(preferredLanguageCode));
    return languageCodeToLocale(Enum$LanguageCode.values.byName(preferredLanguageCode));
  }

  Future<Enum$LanguageCode> getLanguageCode() async {
    final languageCode = await const FlutterSecureStorage().read(key: 'language_code');
    if (languageCode == null) {
      return Enum$LanguageCode.EN;
    }
    return Enum$LanguageCode.values.byName(languageCode);
  }
}
