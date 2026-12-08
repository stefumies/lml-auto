import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/lumoral_web_view.dart';
import 'package:lumoral_mobile_app/common/week_sessions.dart';
import 'package:lumoral_mobile_app/graphql/shopify/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/subscription.graphql.dart';
import 'package:lumoral_mobile_app/pages/home/home_reschedule_treatment.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_my_subscription_page.dart';
import 'package:lumoral_mobile_app/pages/store/pdp_page.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/providers/zoom_checker.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

import '../../common/popup_container.dart';

enum AccountActivityType {
  viewOralHealth,
  subscribe,
  subscriptionTracking,
  subscribed,
  treatmentReminder,
  setupSchedule
}

class AccountActivity<T> {
  AccountActivityType type;
  bool show;
  T? metadata;

  AccountActivity(this.type, this.show, this.metadata);

  String get identifier {
    if (type == AccountActivityType.subscriptionTracking) {
      // because multiple subscription tracking links can exist
      return "${type}_$metadata";
    }
    return type.toString();
  }
}

class HomeBottomComponents extends StatefulWidget {
  const HomeBottomComponents({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeBottomComponentsState();
  }
}

class _HomeBottomComponent<T> {
  AccountActivity activity;

  _HomeBottomComponent(this.activity);

  String title(BuildContext context) {
    final localize = getAppLocalizations(context);
    switch (activity.type) {
      case AccountActivityType.viewOralHealth:
        return localize.oralHealthEvolution;
      case AccountActivityType.setupSchedule:
        return localize.scheduleForDailyUse;
      case AccountActivityType.treatmentReminder:
        int daysLeft = (activity.metadata as Map<String, dynamic>)["days_left"];
        return localize.nextTreatmentInDays(daysLeft);
      case AccountActivityType.subscribe:
        return localize.areYourLumorinseTabletsRunningOut;
      case AccountActivityType.subscribed:
        return localize.manageYourSubscriptions;
      case AccountActivityType.subscriptionTracking:
        return localize.yourPackageIsArrivingSoon;
    }
  }

  Widget icon(BuildContext context) {
    final localize = getAppLocalizations(context);
    switch (activity.type) {
      case AccountActivityType.viewOralHealth:
        return SvgPicture.asset("assets/images/stats_activity.svg");
      case AccountActivityType.setupSchedule:
        return SvgPicture.asset("assets/images/schedule_activity.svg");
      case AccountActivityType.treatmentReminder:
        return SvgPicture.asset("assets/images/treatment_activity.svg");
      case AccountActivityType.subscribe:
        return Container(
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.lightGreen),
            height: 52,
            width: 52,
            child: Align(
              alignment: Alignment.center,
              child: Text(localize.pcs30,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white)),
            ));
      case AccountActivityType.subscribed:
        return _getSubscriptionWidget(activity.metadata);
      case AccountActivityType.subscriptionTracking:
        return SvgPicture.asset("assets/images/package_activity.svg");
    }
  }

  String buttonTitle(BuildContext context) {
    final localize = getAppLocalizations(context);
    switch (activity.type) {
      case AccountActivityType.viewOralHealth:
        return localize.myStats;
      case AccountActivityType.setupSchedule:
        return localize.createSchedule;
      case AccountActivityType.treatmentReminder:
        return localize.reschedule;
      case AccountActivityType.subscribe:
        return localize.subscribe;
      case AccountActivityType.subscribed:
        return localize.mySubscription(1);
      case AccountActivityType.subscriptionTracking:
        return localize.shipmentDetails;
    }
  }

  Widget _getSubscriptionWidget(List<Query$Subscription>? contracts) {
    return Stack(
      children: [
        for (var i = 0; i < (contracts?.length ?? 0); i++)
          Padding(
            padding: EdgeInsets.only(left: 6.0 * i),
            child: Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        contracts?[i].subscriptionContract?.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE
                            ? AppColors.lightGreen
                            : AppColors.lightYellow,
                    border: Border.all(color: Colors.white, width: 2)),
                height: 32,
                width: 32),
          ),
      ],
    );
  }

  onButtonTap(BuildContext context) {
    switch (activity.type) {
      case AccountActivityType.viewOralHealth:
        context.read<EventStream>().emit(const Event(EventType.showStats));
        return;
      case AccountActivityType.setupSchedule:
        context.read<EventStream>().emit(const Event(EventType.showSchedule));
        return;
      case AccountActivityType.treatmentReminder:
        List<WeekSession> sessions = (activity.metadata as Map<String, dynamic>)["sessions"];
        Widget popup = PopupContainerView(
            HomeRescheduleTreatment(sessions, () {
              context.read<EventStream>().emit(const Event(EventType.dismissPopup));
            }),
            Colors.black.withAlpha(100),
            MainAxisAlignment.center);
        context.read<EventStream>().emit(Event(EventType.presentPopup, metadata: popup));
        return;
      case AccountActivityType.subscribe:
        final shopifyStore = context.read<ShopifyStore>();

        if (shopifyStore.subscriptionProductIdsForStores[shopifyStore.selectedCountryCode] != null) {
          Navigator.of(context, rootNavigator: true).push(MaterialPageRoute<void>(builder: (BuildContext context) {
            return ProductDetailPage(
                id: shopifyStore.subscriptionProductIdsForStores[shopifyStore.selectedCountryCode]!);
          }));
        }
        return;
      case AccountActivityType.subscribed:
        Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
          return const ProfileMySubscriptionPage();
        }));
        return;
      case AccountActivityType.subscriptionTracking:
        Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
          return LumoralWebView(activity.metadata as String);
        }));
        return;
    }
  }
}

class _HomeBottomComponentsState extends State<HomeBottomComponents> {
  List<_HomeBottomComponent> components = [];

  @override
  initState() {
    super.initState();
    _setupComponents();
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  _setupComponents() {
    context.read<EventStream>().on(
        EventType.updateAccountActivities,
        (event) => setState(() {
              if (event.eventType == EventType.updateAccountActivities && event.metadata is AccountActivity) {
                AccountActivity activity = event.metadata as AccountActivity;
                int? index = components.lastIndexWhere((element) => element.activity.identifier == activity.identifier);

                if (index != -1) {
                  components.removeAt(index);
                }
                if (activity.show) {
                  if (index != -1) {
                    components.insert(index, _HomeBottomComponent(activity));
                  } else {
                    components.add(_HomeBottomComponent(activity));
                  }
                }
              }
            }));
  }

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(top: 20, left: 22, right: 22, bottom: 22),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          return _componentWidget(components[index], context);
        }, childCount: components.length),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 22,
            crossAxisSpacing: 22,
            childAspectRatio: context.read<ZoomChecker>().isZoomed ? 2.5 : 3),
      ),
    );
  }

  Widget _componentWidget(_HomeBottomComponent component, BuildContext context) {
    double fontSize = context.read<ZoomChecker>().isZoomed ? 14 : 16;
    return GestureDetector(
      onTap: () {
        component.onButtonTap(context);
      },
      child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AutoSizeText(component.title(context),
                            softWrap: true,
                            minFontSize: 1,
                            maxLines: 5,
                            textAlign: TextAlign.start,
                            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500)),
                      ),
                      const SizedBox(width: 8),
                      component.icon(context),
                    ]),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(component.buttonTitle(context),
                          style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500), softWrap: true),
                    ),
                    const Icon(Icons.chevron_right)
                  ],
                )
              ],
            ),
          )),
    );
  }
}
