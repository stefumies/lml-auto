import 'package:devicelocale/devicelocale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lumoral_mobile_app/env.dart';
import 'package:lumoral_mobile_app/firebase_options.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

class ShopifyStore with ChangeNotifier {
  List<String> availableCountryCodes = ["fi", "se"];
  Map<String, String> availableLocalesToCountryCodes = {"fi": "fi", "se": "se"};
  // ProductIds with selling plans
  Map<String, String> subscriptionProductIdsForStores = {
    "fi":
        "gid://shopify/Product/${DefaultFirebaseOptions.currentPlatform.projectId == "koite-app-dev" ? 8070902579353 : 8801998438725}",
    "se": "gid://shopify/Product/8802437660997"
  };
  // Create a collection in the shopify store, add all the products (including the ones with selling plans)
  Map<String, String> collectionIdsForStores = {
    "fi":
        "gid://shopify/Collection/${DefaultFirebaseOptions.currentPlatform.projectId == "koite-app-dev" ? 330331979929 : 615789789509}",
    "se": "gid://shopify/Collection/615799423301"
  };

  String? selectedCountryCode;
  final _storage = const FlutterSecureStorage();

  String get url => selectedCountryCode == "fi" ? Env.fiShopifyStore : Env.seShopifyStore;

  ShopifyStore() {
    _config();
  }

  _config() async {
    String? countryCode = await _storage.read(key: 'store_country_code');
    if (countryCode != null && countryCode.isEmpty == false) {
      _set(countryCode);
    } else {
      Locale? locale = await Devicelocale.currentAsLocale;
      if (availableLocalesToCountryCodes.keys.contains(locale?.countryCode?.toLowerCase())) {
        _set(availableLocalesToCountryCodes[locale?.countryCode?.toLowerCase()]);
      } else {
        _set("other");
      }
    }
  }

  update(countryCode) {
    _storage.write(key: "store_country_code", value: countryCode);
    _set(countryCode);
  }

  displayCountries(BuildContext context) {
    final localize = getAppLocalizations(context);
    return {"fi": localize.finland, "se": localize.sweden, "other": localize.otherCountry};
  }

  _set(countryCode) {
    selectedCountryCode = countryCode;
    AnalyticsService.shared.track("set_store", {"country_code": countryCode});
    notifyListeners();
  }
}
