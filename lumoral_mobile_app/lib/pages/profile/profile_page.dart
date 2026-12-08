import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/graphql/shopify/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/subscription.graphql.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_logout_popup.dart';
import 'package:lumoral_mobile_app/pages/store/pdp_page.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/shopify_services/shopify_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:provider/provider.dart';

class ProfileComponent {
  final int id;
  final String title;
  final Widget image;
  final VoidCallback onTap;

  ProfileComponent(this.id, this.title, this.image, this.onTap);
}

class CompanyInfoComponent {
  final String bold;
  final List<String> info;

  CompanyInfoComponent(this.bold, this.info);
}

class ProfilePage extends StatefulWidget {
  final VoidCallback onMySubscription;
  final VoidCallback onPersonalInfo;
  final VoidCallback onDeliveryAndPayment;
  final VoidCallback onSettings;
  final VoidCallback onBlog;
  final VoidCallback onFrequentlyAsked;
  final VoidCallback onForProfessionals;

  const ProfilePage(
      {required this.onMySubscription,
      required this.onPersonalInfo,
      required this.onDeliveryAndPayment,
      required this.onSettings,
      required this.onBlog,
      required this.onFrequentlyAsked,
      required this.onForProfessionals,
      super.key});
  @override
  State<StatefulWidget> createState() {
    return _ProfilePageState();
  }
}

class _ProfilePageState extends State<ProfilePage> {
  List<ProfileComponent> _components = [];
  List<CompanyInfoComponent> _companyInfos = [];
  PackageInfo? _packageInfo;
  Widget _subscriptionWidget = const Text("");

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
  }

  @override
  void didChangeDependencies() {
    final localize = getAppLocalizations(context);
    _components = List<ProfileComponent>.from([
      ProfileComponent(
          2,
          localize.personalInfo,
          SizedBox(height: 26, width: 26, child: SvgPicture.asset("assets/images/profile_account.svg")),
          widget.onPersonalInfo),
      ProfileComponent(
          3,
          localize.settings,
          SizedBox(height: 26, width: 26, child: SvgPicture.asset("assets/images/profile_settings.svg")),
          widget.onSettings),
    ]);
    _companyInfos = [
      CompanyInfoComponent(localize.companyName, [localize.companyAddress, localize.companyPostalCode]),
      CompanyInfoComponent(localize.customerService, [localize.customerServicePhone, localize.customerServiceEmail])
    ];

    _listenToSubscriptionChanges();
    super.didChangeDependencies();
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _packageInfo = info;
      });
    }
  }

  _listenToSubscriptionChanges() {
    final subscriptionsController = context.read<SubscriptionsController>();
    _setSubscriptions();
    subscriptionsController.addListener(() {
      if (mounted) {
        setState(() {
          _setSubscriptions();
        });
      }
    });
  }

  _setSubscriptions() {
    final subscriptionsController = context.read<SubscriptionsController>();
    final shopifyStore = context.read<ShopifyStore>();
    _subscriptionWidget =
        _getSubscriptionWidget(subscriptionsController.subscriptionDetails, subscriptionsController.isLoading);
    _components = _components.where((element) => element.id != 1).toList();
    if (adminClient == null) {
      // the store has changed and there's no support for it (Other)
      return;
    }
    VoidCallback onTap = subscriptionsController.subscriptionDetails.isEmpty
        ? () {
            if (shopifyStore.subscriptionProductIdsForStores[shopifyStore.selectedCountryCode] != null) {
              Navigator.of(context, rootNavigator: true).push(MaterialPageRoute<void>(builder: (BuildContext context) {
                return ProductDetailPage(
                    id: shopifyStore.subscriptionProductIdsForStores[shopifyStore.selectedCountryCode]!);
              }));
            } else {
              widget.onMySubscription();
            }
          }
        : widget.onMySubscription;
    final localize = getAppLocalizations(context);
    _components.insert(
        0,
        ProfileComponent(
            1,
            subscriptionsController.subscriptionDetails.isEmpty
                ? localize.getSubscriptionNow
                : localize.mySubscription(subscriptionsController.subscriptionDetails.length),
            _subscriptionWidget,
            onTap));
  }

  Widget _getSubscriptionWidget(List<Query$Subscription> subscriptions, bool isLoading) {
    return isLoading
        ? const CupertinoActivityIndicator()
        : subscriptions.isEmpty
            ? SizedBox(height: 26, width: 26, child: SvgPicture.asset("assets/images/subscribe_to_product.svg"))
            : Stack(
                children: [
                  for (var i = 0; i < subscriptions.length; i++)
                    Padding(
                      padding: EdgeInsets.only(left: 6.0 * i),
                      child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: subscriptions[i].subscriptionContract?.status ==
                                      Enum$SubscriptionContractSubscriptionStatus.ACTIVE
                                  ? AppColors.lightGreen
                                  : AppColors.lightYellow,
                              border: Border.all(color: Colors.white, width: 2)),
                          height: 26,
                          width: 26),
                    ),
                ],
              );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: lumoralAppBar(),
      body: CustomScrollView(slivers: [
        lumoralSilverAppBar(getAppLocalizations(context).myProfile),
        SliverToBoxAdapter(child: _content(context)),
        SliverToBoxAdapter(child: _companyInfosWidget),
        SliverToBoxAdapter(child: _blog),
        SliverToBoxAdapter(child: _frequentlyAsked),
        SliverToBoxAdapter(child: _forProfessionals),
        if (_packageInfo != null) SliverToBoxAdapter(child: _version),
        SliverToBoxAdapter(child: _logout(context)),
        const SliverBottomPadding()
      ]),
    );
  }

  Widget _content(context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 11),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Column(children: [
          for (ProfileComponent component in _components)
            Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Colors.black,
                ),
                unselectedWidgetColor: Colors.black,
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
              child: _tile(component, _components.last == component),
            )
        ]),
      ),
    );
  }

  Widget _tile(ProfileComponent component, bool isLast) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: component.onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(22),
            child: Row(children: [
              component.image,
              const SizedBox(
                width: 26,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.45,
                child: Text(component.title,
                    softWrap: true,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
              ),
              const Spacer(),
              const Icon(Icons.chevron_right)
            ]),
          ),
          if (!isLast) Container(color: AppColors.dividerGrey, height: 1)
        ],
      ),
    );
  }

  Widget get _companyInfosWidget {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 11, 22, 11),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Padding(
          padding: const EdgeInsets.only(top: 20, right: 20, left: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (CompanyInfoComponent component in _companyInfos)
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  component.bold,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                for (String additional in component.info)
                  Text(
                    additional,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                const SizedBox(height: 20)
              ]),
          ]),
        ),
      ),
    );
  }

  Widget get _blog {
    return GestureDetector(
      onTap: () {
        widget.onBlog();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 11, 22, 22),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(getAppLocalizations(context).blog,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                SvgPicture.asset("assets/images/external_link.svg")
              ])),
        ),
      ),
    );
  }

  Widget get _frequentlyAsked {
    return GestureDetector(
      onTap: () {
        widget.onFrequentlyAsked();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 11, 22, 22),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(getAppLocalizations(context).frequentlyAskedQuestions,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                SvgPicture.asset("assets/images/external_link.svg")
              ])),
        ),
      ),
    );
  }

  Widget get _forProfessionals {
    return GestureDetector(
      onTap: () {
        widget.onForProfessionals();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
          child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(getAppLocalizations(context).forProfessionals,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                SvgPicture.asset("assets/images/external_link.svg")
              ])),
        ),
      ),
    );
  }

  Widget get _version => Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Text(
          "${getAppLocalizations(context).version} ${_packageInfo?.version}",
          textAlign: TextAlign.center,
        ),
      );

  Widget _logout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        PrimaryButton.small(getAppLocalizations(context).logOut, () {
          context.read<EventStream>().emit(Event(EventType.presentPopup,
              metadata: PopupContainerView(ProfileLogoutPopup(() {
                context.read<EventStream>().emit(const Event(EventType.dismissPopup));
              }), Colors.black.withAlpha(100), MainAxisAlignment.end)));
        })
      ]),
    );
  }
}
