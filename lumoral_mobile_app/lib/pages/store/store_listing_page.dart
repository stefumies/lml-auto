import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_web_view.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/graphql/shopify/store_listing/store_listing.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/subscription.graphql.dart';
import 'package:lumoral_mobile_app/pages/home/home_bottom_components.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_my_subscription_page.dart';
import 'package:lumoral_mobile_app/pages/store/subscribtion_window.dart';
import 'package:lumoral_mobile_app/pages/store/cart_page.dart';
import 'package:lumoral_mobile_app/pages/store/shopify_app_bar.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';
import '../../utils/formatter.dart';
import './pdp_page.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import '../../services/shopify_services/shopify_api.dart';
import 'package:collection/collection.dart';

class LumoralStorePage extends StatefulWidget {
  const LumoralStorePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LumoralStorePageState createState() => _LumoralStorePageState();
}

class _LumoralStorePageState extends State<LumoralStorePage> {
  List<Query$Subscription> _subscriptions = [];
  StreamSubscription<Event?>? _popToParentSubscription;
  VoidCallback? _subscriptionsListener;

  @override
  void initState() {
    _loadSubscriptions();
    _popToParentSubscription = context.read<EventStream>().on(EventType.popToParentScreen, (event) {
      if (event.metadata == "Store" && Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    });
    super.initState();
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  _loadSubscriptions() {
    final subscriptionsController = context.read<SubscriptionsController>();

    _subscriptionsListener = () {
      if (mounted) {
        setState(() {
          _subscriptions = subscriptionsController.subscriptionDetails;
        });
        _updateUserSubscriptionActivites(subscriptionsController.isLoading);
      }
    };
    subscriptionsController.addListener(_subscriptionsListener!);
  }

  @override
  void dispose() {
    _popToParentSubscription?.cancel();
    if (_subscriptionsListener != null) {
      context.read<SubscriptionsController>().removeListener(_subscriptionsListener!);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<ShopifyStore>(context);
    bool storeAvailable = store.availableCountryCodes.contains(store.selectedCountryCode);

    return Scaffold(
        appBar: shopifyAppBar(context, showsCart: storeAvailable, onCartTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CartPage(),
            ),
          );
        }),
        body: storeAvailable ? _storeListingWidget(context) : _storeNotAvailableWidget(context));
  }

  Widget _changeStoreButton(BuildContext context) {
    final store = Provider.of<ShopifyStore>(context);

    return GestureDetector(
      onTap: () {
        context.read<EventStream>().emit(Event(EventType.presentPopup, metadata: _changeStorePopup(context)));
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 20),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
              border: Border.all(color: AppColors.gray2, width: 1),
              borderRadius: const BorderRadius.all(Radius.circular(19))),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(children: [
              if (store.availableCountryCodes.contains(store.selectedCountryCode) == true)
                SvgPicture.asset("assets/images/flag_${store.selectedCountryCode ?? ""}.svg", height: 18),
              if (store.availableCountryCodes.contains(store.selectedCountryCode) == true) const SizedBox(width: 10),
              Text(
                getAppLocalizations(context).changeStore,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
              )
            ]),
          ),
        ),
      ),
    );
  }

  Widget _changeStorePopup(BuildContext context) {
    final store = context.read<ShopifyStore>();
    final selectedCountryCode = store.selectedCountryCode;

    return PopupContainerView(
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Container(
                decoration:
                    const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(getAppLocalizations(context).changeStore,
                        softWrap: true, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 20),
                    Row(children: [
                      Wrap(
                        direction: Axis.vertical,
                        spacing: 20,
                        children: [
                          for (String countryCode in store.displayCountries(context).keys)
                            GestureDetector(
                              onTap: () {
                                store.update(countryCode);
                                context.read<EventStream>().emit(const Event(EventType.dismissPopup));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: selectedCountryCode == countryCode ? AppColors.lightPurple : Colors.white,
                                    border: Border.fromBorderSide(BorderSide(color: AppColors.lightPurple, width: 2)),
                                    borderRadius: const BorderRadius.all(Radius.circular(36))),
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                                    child: Wrap(spacing: 8, children: [
                                      Text(
                                        store.displayCountries(context)[countryCode] ?? "",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: selectedCountryCode == countryCode
                                                ? Colors.white
                                                : AppColors.lightPurple),
                                      ),
                                      if (countryCode == selectedCountryCode)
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

  Widget _storeBar(BuildContext context) {
    return lumoralSilverAppBar(getAppLocalizations(context).store, trailingWidget: _changeStoreButton(context));
  }

  Widget _storeNotAvailableWidget(BuildContext context) {
    final localize = getAppLocalizations(context);
    final svgSize = MediaQuery.sizeOf(context).height * 0.25;
    return CustomScrollView(
      slivers: [
        _storeBar(context),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 22),
                SvgPicture.asset(
                  "assets/images/cart_empty.svg",
                  height: svgSize,
                  width: svgSize,
                ),
                const SizedBox(height: 22),
                Text(
                    textAlign: TextAlign.center,
                    localize.sorryOurInAppStoreIsNotYetAvailableInYourRegion,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 22)),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                      textAlign: TextAlign.center,
                      localize.thisStoreIsCurrentlyOpenIn,
                      style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
                      return const LumoralWebView("https://www.lumoral.com");
                    }));
                  },
                  child: Center(
                    child: Text(
                      localize.goToLumoralcom,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          decorationColor: AppColors.lightPurple,
                          shadows: [Shadow(color: AppColors.lightPurple, offset: const Offset(0, -6))],
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline,
                          decorationThickness: 2,
                          color: Colors.transparent),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
        const SliverBottomPadding()
      ],
    );
  }

  Widget _storeListingWidget(BuildContext context) {
    final store = Provider.of<ShopifyStore>(context);
    return GraphQLProvider(
      client: adminClient,
      child: Query$collection$Widget(
          options: Options$Query$collection(
              variables:
                  Variables$Query$collection(id: store.collectionIdsForStores[store.selectedCountryCode ?? ""] ?? "")),
          builder: (result, {fetchMore, refetch}) {
            List<Query$collection$collection$products$nodes>? products = result.parsedData?.collection?.products.nodes;
            Query$collection$collection$products$nodes? productToSubscribeTo = (products ?? []).firstWhereOrNull(
                (element) => element.id == store.subscriptionProductIdsForStores[store.selectedCountryCode ?? ""]);
            return CustomScrollView(slivers: [
              _storeBar(context),
              if (result.isLoading)
                const SliverToBoxAdapter(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 22),
                      child: CupertinoActivityIndicator(),
                    ),
                  ),
                ),
              if (products?.isEmpty == true && result.isConcrete)
                const SliverToBoxAdapter(child: Text('No products found')),
              if (result.isConcrete == true && productToSubscribeTo != null)
                SliverToBoxAdapter(child: _subscription(productToSubscribeTo)),
              if (result.isConcrete == true && products?.isNotEmpty == true)
                SliverPadding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return _productCard(products[index]);
                      }, childCount: products!.length),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          mainAxisExtent: _productCardHeight(context))),
                ),
              const SliverBottomPadding()
            ]);
          }),
    );
  }

  Widget _subscription(Query$collection$collection$products$nodes productToSubscribeTo) {
    if (_subscriptions.isNotEmpty) {
      return GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
            return const ProfileMySubscriptionPage();
          }));
        },
        child: SubscriptionWindow.fromContracts(_subscriptions),
      );
    } else {
      return GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
            return ProductDetailPage(id: productToSubscribeTo.id);
          }));
        },
        child: SubscriptionWindow.fromProductToSubcribeTo(productToSubscribeTo),
      );
    }
  }

  Widget _productCard(Query$collection$collection$products$nodes product) {
    return GestureDetector(
        onTap: () => {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(id: product.id),
                ),
              )
            },
        child: Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 1, // Ensures a square aspect ratio
                    child: product.featuredImage?.url != null
                        ? CachedNetworkImage(imageUrl: product.featuredImage!.url, fit: BoxFit.cover)
                        : Container(), // Displays the product image if available
                  )),
              const SizedBox(height: 12),
              Text(
                product.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              SizedBox(
                child: Text(
                  formatShopifyAmount(product.priceRangeV2.minVariantPrice.amount,
                      product.priceRangeV2.minVariantPrice.currencyCode.name),
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  double _productCardHeight(BuildContext context) {
    final itemWidth = (MediaQuery.sizeOf(context).width - 56) / 2;
    return itemWidth + 88.pixelScale(context);
  }

  _updateUserSubscriptionActivites(bool isLoading) {
    // adminClient != null is the check to see if there's a store with selected country code
    if (!isLoading) {
      context.read<EventStream>().emit(Event(EventType.updateAccountActivities,
          metadata:
              AccountActivity(AccountActivityType.subscribe, _subscriptions.isEmpty && adminClient != null, null)));
      List<String?> trackingLinks = [];
      for (var element in _subscriptions) {
        String? trackingLink = element.subscriptionContract?.orders.nodes.first.fulfillments
            .firstWhereOrNull((element) => element.trackingInfo.where((tracking) => tracking.url != null).isNotEmpty)
            ?.trackingInfo
            .firstWhereOrNull((element) => element.number != null)
            ?.number;
        trackingLinks.add(trackingLink);
      }

      context.read<EventStream>().emit(Event(EventType.updateAccountActivities,
          metadata: AccountActivity(
              AccountActivityType.subscribed, _subscriptions.isEmpty == false && adminClient != null, _subscriptions)));

      for (String? link in trackingLinks) {
        context.read<EventStream>().emit(Event(EventType.updateAccountActivities,
            metadata:
                AccountActivity(AccountActivityType.subscriptionTracking, link != null && adminClient != null, link)));
      }
    }
  }
}
