import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_box.dart';
import 'package:lumoral_mobile_app/graphql/shopify/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/store_listing/store_listing.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/subscription.graphql.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/formatter.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

class SubscriptionWindow extends StatelessWidget {
  final List<Query$Subscription>? contracts;
  final Query$collection$collection$products$nodes? productToSubscribeTo;

  factory SubscriptionWindow.fromContracts(List<Query$Subscription> contracts) {
    return SubscriptionWindow(contracts, null);
  }

  factory SubscriptionWindow.fromProductToSubcribeTo(Query$collection$collection$products$nodes productToSubscribeTo) {
    return SubscriptionWindow(null, productToSubscribeTo);
  }

  const SubscriptionWindow(this.contracts, this.productToSubscribeTo, {super.key});
  @override
  Widget build(BuildContext context) {
    bool subscriptionExists = contracts?.isNotEmpty == true;
    return subscriptionExists ? _fullWidthActiveSubscriptionWidget(context) : _fullWidthNoSubscriptionWidget(context);
  }

  Widget _fullWidthActiveSubscriptionWidget(BuildContext context) {
    final localize = getAppLocalizations(context);
    return LumoralAppBox(
        null,
        false,
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
          child: Row(
            children: [
              _getSubscriptionWidget(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(localize.mySubscription(contracts?.length ?? 0),
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    if (_multipleSubscription)
                      Text(localize.seeAllSubscriptions,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.gray3)),
                    if (!_multipleSubscription)
                      for (Query$Subscription contract in contracts ?? [])
                        for (Query$Subscription$subscriptionContract$lines$nodes lineItem
                            in contract.subscriptionContract?.lines.nodes ?? [])
                          Column(
                            children: [
                              Text("${lineItem.title}, ${lineItem.sellingPlanName}",
                                  softWrap: true, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                              if (contract.subscriptionContract?.id != (contracts ?? []).last.subscriptionContract?.id)
                                const SizedBox(height: 12)
                            ],
                          ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right)
            ],
          ),
        ));
  }

  bool get _multipleSubscription {
    int count = 0;
    for (Query$Subscription contract in contracts ?? []) {
      count += (contract.subscriptionContract?.lines.nodes ?? []).length;
    }
    return count > 1;
  }

  Widget _getSubscriptionWidget() {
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

  Widget _fullWidthNoSubscriptionWidget(context) {
    final flexScale = 6.pixelScale(context);
    final localize = getAppLocalizations(context);
    if (productToSubscribeTo != null) {
      return LumoralAppBox(
        null,
        false,
        Row(
          children: [
            Expanded(
                flex: flexScale < 5 ? flexScale.floor() : flexScale.ceil(),
                child: ClipRRect(
                    borderRadius:
                        const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
                    child: productToSubscribeTo!.featuredImage?.url != null
                        ? CachedNetworkImage(
                            imageUrl: productToSubscribeTo!.featuredImage!.url,
                            fit: BoxFit.cover,
                            height: MediaQuery.of(context).size.width / 2.1,
                          )
                        : Container())),
            Expanded(
              flex: 6,
              child: SizedBox(
                height: MediaQuery.of(context).size.width / 2.1,
                child: Padding(
                  padding: EdgeInsets.all(20.pixelScale(context)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        productToSubscribeTo!.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          formatShopifyAmount(productToSubscribeTo!.priceRangeV2.minVariantPrice.amount,
                              productToSubscribeTo!.priceRangeV2.minVariantPrice.currencyCode.name),
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(localize.subscribeNow,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                          const Icon(Icons.chevron_right)
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
    return const Text("");
  }
}
