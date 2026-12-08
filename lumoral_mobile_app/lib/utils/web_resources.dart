import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:provider/provider.dart';

/// @TODO remove static links
/// Maybe move to the backend?

List<String?> getCountryCodes(BuildContext context) =>
    context.read<AppLocale>().preferredLocales.map((e) => e.countryCode).toList();

/// Privacy policy uses country
String getPrivacyPolicyUrl(BuildContext context) {
  final countryCodes = getCountryCodes(context);
  if (countryCodes.contains('FI')) {
    return 'https://www.lumoral.fi/policies/privacy-policy';
  }
  if (countryCodes.contains('SE')) {
    return 'https://lumoral.se/policies/privacy-policy';
  }

  return 'https://www.lumoral.com/policies/privacy-policy';
}

/// FAQ uses locale
String getFrequentlyAskedUrl(BuildContext context) {
  final locale = context.read<AppLocale>().locale;
  if (locale == const Locale('fi')) {
    return 'https://www.lumoral.fi/pages/usein-kysyttyja-kysymyksia';
  }
  if (locale == const Locale('sv')) {
    return 'https://lumoral.se/pages/vanliga-fragor';
  }
  return 'https://www.lumoral.com/pages/faq';
}

String getBlogUrl(BuildContext context) {
  final locale = context.read<AppLocale>().locale;
  if (locale == const Locale('fi')) {
    return 'https://www.lumoral.fi/blogs/uutiset';
  }
  if (locale == const Locale('sv')) {
    return 'https://lumoral.se/blogs/nyheter';
  }
  return 'https://www.lumoral.com/blogs/news';
}
