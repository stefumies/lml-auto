import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_web_view.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_update.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_delete_account_popup.dart';
import 'package:lumoral_mobile_app/pages/terms/terms_and_conditions.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/local_notification_service.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/web_resources.dart';
import 'package:provider/provider.dart';

import '../../common/app_colors.dart';

class _ProfileSettingsItem {
  final String title;
  final Function? onTap;
  final Widget? expandWidget;

  _ProfileSettingsItem(this.title, this.expandWidget, this.onTap);
}

class ProfileSettingsPage extends StatefulWidget {
  const ProfileSettingsPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ProfileSettingsPageState();
  }
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
  final localNotificationsService = LocalNotificationService();
  Enum$LanguageCode selectedLanguage = Enum$LanguageCode.EN;
  Map<Enum$LanguageCode, String> supportedLanguages = {};

  void _setSupportedLanguages() {
    final localize = getAppLocalizations(context);
    supportedLanguages = {
      Enum$LanguageCode.EN: localize.english,
      Enum$LanguageCode.FI: localize.finnish,
      Enum$LanguageCode.SV: localize.swedish,
    };
  }

  @override
  void initState() {
    context.read<AppLocale>().getLanguageCode().then((value) => selectedLanguage = value);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _setSupportedLanguages();
    return Scaffold(
      appBar: lumoralAppBar(),
      body: CustomScrollView(
        slivers: [
          lumoralSilverAppBar(getAppLocalizations(context).settings),
          SliverToBoxAdapter(
              child: GraphQLProvider(
            client: client,
            child: Padding(padding: const EdgeInsets.all(22), child: _body()),
          )),
          SliverToBoxAdapter(child: _notifications),
          SliverToBoxAdapter(child: _privacyPolicy),
          const SliverBottomPadding()
        ],
      ),
    );
  }

  Widget get _privacyPolicy => GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
            return LumoralWebView(getPrivacyPolicyUrl(context));
          }));
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
          child: Container(
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
            child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(getAppLocalizations(context).privacy,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                  SvgPicture.asset("assets/images/external_link.svg")
                ])),
          ),
        ),
      );

  Widget get _notifications => Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(getAppLocalizations(context).notifications,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                const SizedBox(height: 10),
                Text(getAppLocalizations(context).turnOffAllNotificationsFromYourPhoneSettings,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray3)),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => LocalNotificationService.openNotificationSettings(),
                  child: Text(
                    getAppLocalizations(context).goToSettings,
                    style: const TextStyle(
                        decorationColor: Colors.white,
                        shadows: [Shadow(color: Colors.white, offset: Offset(0, -6))],
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                        decorationThickness: 2,
                        color: Colors.transparent),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Widget get _languages => Mutation$CustomerUpdate$Widget(
      options: WidgetOptions$Mutation$CustomerUpdate(
        onError: (error) {
          context.read<EventStream>().emit(
              Event(EventType.presentToast, metadata: ToastConfiguration(ToastState.error, "Error updating language")));
        },
        onCompleted: (_, result) {
          final languageCode = result?.customerUpdate.customer.languageCode;
          if (languageCode != null) {
            context.read<EventStream>().emit(const Event(EventType.localeChange));
            context.read<AppLocale>().setLocaleFromLanguageCode(languageCode);
          }
        },
      ),
      builder: (mutate, result) {
        final isLoading = result?.isLoading ?? false;
        return Wrap(
          direction: Axis.vertical,
          spacing: 20,
          children: [
            for (MapEntry<Enum$LanguageCode, String> language in supportedLanguages.entries)
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedLanguage = language.key;
                  });
                  mutate(
                      Variables$Mutation$CustomerUpdate(input: Input$CustomerUpdateInput(languageCode: language.key)));
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: selectedLanguage == language.key ? AppColors.lightPurple : Colors.white,
                      border: Border.fromBorderSide(BorderSide(color: AppColors.lightPurple, width: 2)),
                      borderRadius: const BorderRadius.all(Radius.circular(36))),
                  child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      child: Wrap(spacing: 8, children: [
                        Text(
                          language.value,
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: selectedLanguage == language.key ? Colors.white : AppColors.lightPurple),
                        ),
                        if (language.key == selectedLanguage)
                          isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(color: Colors.white),
                                )
                              : SvgPicture.asset("assets/images/white_checkmark.svg")
                      ])),
                ),
              )
          ],
        );
      });

  Widget _body() {
    final localize = getAppLocalizations(context);
    List<_ProfileSettingsItem> items = [
      _ProfileSettingsItem(localize.changeLanguage, _languages, null),
      _ProfileSettingsItem(localize.termsOfUse, null, () {
        Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
          return const TermsAndConditionsPage();
        }));
      }),
      _ProfileSettingsItem(localize.deleteAccount, null, () {
        context.read<EventStream>().emit(Event(EventType.presentPopup,
            metadata: PopupContainerView(ProfileDeleteAccountPopup(() {
              context.read<EventStream>().emit(const Event(EventType.dismissPopup));
            }), Colors.black.withAlpha(100), MainAxisAlignment.end)));
      })
    ];
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
      child: Column(children: [
        for (_ProfileSettingsItem item in items)
          Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.black,
              ),
              unselectedWidgetColor: Colors.black,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
            ),
            child: _tile(item == items.last, item),
          )
      ]),
    );
  }

  Widget _tile(bool isLast, _ProfileSettingsItem item) {
    ShapeBorder border = isLast ? const Border() : Border(bottom: BorderSide(color: AppColors.dividerGrey));
    if (item.expandWidget == null) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (item.onTap != null) {
            item.onTap!();
          }
        },
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(item.title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                const Spacer(),
                const Icon(Icons.chevron_right)
              ],
            ),
          ),
          if (!isLast) Container(height: 1, color: AppColors.dividerGrey)
        ]),
      );
    } else {
      return ExpansionTile(
          collapsedShape: border,
          shape: border,
          tilePadding: const EdgeInsets.symmetric(horizontal: 20),
          title:
              Text(item.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Align(alignment: Alignment.bottomLeft, child: item.expandWidget),
            )
          ]);
    }
  }
}
