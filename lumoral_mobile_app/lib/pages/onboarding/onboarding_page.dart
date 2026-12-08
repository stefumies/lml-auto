import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/pages/onboarding/onboarding_change_language_popup.dart';
import 'package:lumoral_mobile_app/pages/onboarding/onboarding_component.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

import '../../common/lumoral_app_bar.dart';

class OnboardingPage extends StatefulWidget {
  final Function onReachEnd;
  const OnboardingPage(this.onReachEnd, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _OnboardingPageState();
  }
}

class _OnboardingPageState extends State<OnboardingPage> {
  final double _horizontalPadding = 35;
  final _controller = PageController();
  int _index = 0;
  List<OnboardingItem> _items = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final localize = getAppLocalizations(context);
    _items = [
      OnboardingItem(
        localize.welcomeToUseLumoral,
        localize.insideTheBox,
        "onboarding_1",
      ),
      OnboardingItem(localize.firstTheresALumoralDevice, "", "onboarding_2"),
      OnboardingItem(localize.youllAlsoFindAPowerSource, "", "onboarding_3"),
      OnboardingItem(localize.someLumorinseTabletsToStartWith, "", "onboarding_4"),
      OnboardingItem(localize.andAMeasurementCup, "", "onboarding_5"),
      OnboardingItem(localize.lastlyWePackedAManual, localize.nextPleaseLogInOrCreateAnAccount, "onboarding_6")
    ];
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    final textsHeight = MediaQuery.of(context).size.height * 0.2;
    final componentHeight = MediaQuery.of(context).size.width -
        _horizontalPadding * 2 +
        textsHeight +
        32; // 32 for vertical padding of 16 for center image
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _appbar,
      body: SafeArea(
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const SizedBox(height: 1),
          Column(children: [
            SizedBox(
              height: componentHeight,
              child: PageView.builder(
                  controller: _controller,
                  itemBuilder: (item, index) {
                    return Padding(
                        padding: EdgeInsets.symmetric(horizontal: _horizontalPadding),
                        child: OnboardingComponent(
                          _items[index],
                          textsHeight,
                          key: Key(index.toString()),
                        ));
                  },
                  onPageChanged: (value) {
                    setState(() {
                      _index = value;
                    });
                  },
                  itemCount: _items.length),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: _buildPageIndicator())
          ]),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: PrimaryButton.large(localize.next, () {
              if (_index == _items.length - 1) {
                widget.onReachEnd();
              } else {
                setState(() {
                  _index += 1;
                });
                _controller.animateToPage(_index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
              }
            }),
          )
        ]),
      ),
    );
  }

  AppBar get _appbar => lumoralAppBar(
      leadingWidget: _index == 0
          ? const Text("")
          : IconButton(
              onPressed: () {
                setState(() {
                  setState(() {
                    _index -= 1;
                  });
                  _controller.animateToPage(_index,
                      duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                });
              },
              icon: const Icon(Icons.arrow_back_ios, color: Colors.black)),
      actions: [OnboardingChangeLanguagePopup(context)]);

  List<Widget> _buildPageIndicator() {
    List<Widget> list = [];
    for (int i = 0; i < _items.length; i++) {
      list.add(i == _index
          ? ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(6)),
              child: Container(height: 12, width: 18, color: Colors.black))
          : ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(6)),
              child: Container(height: 12, width: 12, color: AppColors.lightGrey)));
      list.add(const SizedBox(width: 10));
    }
    return list;
  }
}
