import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/pages/login/create_account_page.dart';
import 'package:lumoral_mobile_app/pages/login/login_page.dart';
import 'package:lumoral_mobile_app/pages/onboarding/onboarding_page.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:provider/provider.dart';

class OnboardingNavigator extends StatefulWidget {
  const OnboardingNavigator({super.key});

  @override
  State<StatefulWidget> createState() {
    return _OnboardingNavigatorState();
  }
}

class _OnboardingNavigatorState extends State<OnboardingNavigator> {
  bool _onboardingComplete = false;
  bool _createAccount = false;
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    context.read<EventStream>().on(EventType.popToParentScreen, (event) {
      if (event.metadata == "auth" && _navigatorKey.currentState?.canPop() == true) {
        _navigatorKey.currentState!.pop();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
        key: _navigatorKey,
        pages: [
          MaterialPage(
              child: OnboardingPage(() {
                setState(() {
                  _onboardingComplete = true;
                });
              }),
              key: const ValueKey("OnboardingPage")),
          if (_onboardingComplete)
            MaterialPage(
                child: LoginPage(() {
                  setState(() {
                    _createAccount = true;
                  });
                }, () {
                  setState(() {
                    _createAccount = false;
                  });
                }),
                key: const ValueKey("LoginPage")),
          if (_createAccount)
            const MaterialPage(
              child: CreateAccountPage(),
              key: ValueKey("CreateAccountPage"),
            ),
        ],
        onDidRemovePage: (Page page) {
          if (_createAccount) {
            _createAccount = false;
          }
          if (_onboardingComplete) {
            _onboardingComplete = false;
          }
        });
  }
}
