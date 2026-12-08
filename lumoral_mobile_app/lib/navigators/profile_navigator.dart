import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/lumoral_web_view.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_delivery_info.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_my_subscription_page.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_page.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_personal_info_page.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_settings_page.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/utils/web_resources.dart';
import 'package:provider/provider.dart';

class ProfileNavigator extends StatefulWidget {
  const ProfileNavigator({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ProfileNavigatorState();
  }
}

class _ProfileNavigatorState extends State<ProfileNavigator> {
  MaterialPage? _presentPage;
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    context.read<EventStream>().on(EventType.popToRoot, (event) {
      if (event.metadata == "Profile") {
        _presentPage = null;
        _navigatorKey.currentState?.popUntil((route) => route.settings.name == "ProfilePage");
      }
    });
    context.read<EventStream>().on(EventType.popToParentScreen, (event) {
      if (event.metadata == "Profile" && _navigatorKey.currentState?.canPop() == true) {
        _navigatorKey.currentState!.pop();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Navigator(
        key: _navigatorKey,
        pages: [
          MaterialPage(
              name: "ProfilePage",
              child: ProfilePage(onMySubscription: () {
                setState(() {
                  _presentPage =
                      const MaterialPage(child: ProfileMySubscriptionPage(), key: ValueKey("MySubscriptionPage"));
                });
              }, onPersonalInfo: () {
                setState(() {
                  _presentPage =
                      const MaterialPage(child: ProfilePersonalInfoPage(), key: ValueKey("PersonalDetailsPage"));
                });
              }, onDeliveryAndPayment: () {
                setState(() {
                  _presentPage =
                      MaterialPage(child: ProfileDeliveryInfo(() {}), key: const ValueKey("ProfileDeliveryInfo"));
                });
              }, onSettings: () {
                setState(() {
                  _presentPage = const MaterialPage(child: ProfileSettingsPage(), key: ValueKey("ProfileSettingsPage"));
                });
              }, onBlog: () {
                setState(() {
                  _presentPage = MaterialPage(
                      child: LumoralWebView(getBlogUrl(context)), key: const ValueKey("LumoralWebView"));
                });
              }, onFrequentlyAsked: () {
                setState(() {
                  _presentPage = MaterialPage(
                      child: LumoralWebView(getFrequentlyAskedUrl(context)), key: const ValueKey("LumoralWebView"));
                });
              }, onForProfessionals: () {
                setState(() {
                  _presentPage = const MaterialPage(
                      child: LumoralWebView("https://lumoralpro.com"), key: ValueKey("LumoralWebView"));
                });
              }),
              key: const ValueKey("ProfilePage")),
          if (_presentPage != null) _presentPage!
        ],
        onDidRemovePage: (Page page) {
          if (_presentPage != null) {
            _presentPage = null;
          }
        },
      ),
    ]);
  }
}
