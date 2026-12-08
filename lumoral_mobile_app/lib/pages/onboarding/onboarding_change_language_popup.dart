import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class OnboardingChangeLanguagePopup extends StatefulWidget {
  final BuildContext rootContext;

  const OnboardingChangeLanguagePopup(this.rootContext, {super.key});
  @override
  State<StatefulWidget> createState() {
    return _OnboardingChangeLanguagePopupState();
  }
}

class _OnboardingChangeLanguagePopupState extends State<OnboardingChangeLanguagePopup> {
  Map<Enum$LanguageCode, String> supportedLanguages = {};
  Enum$LanguageCode selectedLanguage = Enum$LanguageCode.EN;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _setSupportedLanguages();
  }

  void _setSupportedLanguages() {
    context.read<AppLocale>().getLocale().then((value) {
      if (mounted) {
        setState(() {
          selectedLanguage = Enum$LanguageCode.values.byName(value.languageCode.toUpperCase());
        });
      }
    });
    final localize = getAppLocalizations(context);
    supportedLanguages = {
      Enum$LanguageCode.EN: localize.english,
      Enum$LanguageCode.FI: localize.finnish,
      Enum$LanguageCode.SV: localize.swedish,
    };
  }

  @override
  Widget build(BuildContext context) {
    return _languageWidget(widget.rootContext);
  }

  Widget _languageWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: SizedBox(
        height: 40,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: GestureDetector(
            onTap: () {
              context.read<EventStream>().emit(Event(EventType.presentPopup, metadata: _changeLanguagePopup(context)));
            },
            child: Row(children: [
              SvgPicture.asset("assets/images/globe.svg", height: 32),
              const SizedBox(width: 4),
              Text(
                selectedLanguage.name.toLowerCase(),
                style: TextStyle(fontSize: 14.pixelScale(context), fontWeight: FontWeight.w500, color: Colors.black),
              )
            ]),
          ),
        ),
      ),
    );
  }

  Widget _changeLanguagePopup(BuildContext context) {
    return PopupContainerView(
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Container(
                decoration:
                    const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(getAppLocalizations(context).changeLanguage,
                        softWrap: true, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 20),
                    Row(children: [
                      Wrap(
                        direction: Axis.vertical,
                        spacing: 20,
                        children: [
                          for (Enum$LanguageCode language in supportedLanguages.keys)
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedLanguage = language;
                                });
                                final appLocale = context.read<AppLocale>();
                                appLocale.setLocaleFromLanguageCode(language);
                                appLocale.setShouldUpdateUser(true);
                                context.read<EventStream>().emit(const Event(EventType.dismissPopup));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: language == selectedLanguage ? AppColors.lightPurple : Colors.white,
                                    border: Border.fromBorderSide(BorderSide(color: AppColors.lightPurple, width: 2)),
                                    borderRadius: const BorderRadius.all(Radius.circular(36))),
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                                    child: Wrap(spacing: 8, children: [
                                      Text(
                                        supportedLanguages[language] ?? "",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: selectedLanguage == language ? Colors.white : AppColors.lightPurple),
                                      ),
                                      if (selectedLanguage == language)
                                        SvgPicture.asset("assets/images/white_checkmark.svg")
                                    ])),
                              ),
                            )
                        ],
                      ),
                      const Spacer()
                    ])
                  ]),
                ))),
        Colors.black.withAlpha(100),
        MainAxisAlignment.center);
  }
}
