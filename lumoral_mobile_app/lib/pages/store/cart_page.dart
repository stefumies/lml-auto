import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/cart.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/remove_item.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/update_cart_quantity.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/profile/profile_delivery_info.dart';
import 'package:lumoral_mobile_app/pages/store/checkout_page.dart';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/formatter.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

import '../../services/shopify_storefront_services/storefront_api.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CartPageState();
  }
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final cart = context.read<Cart>();
    final store = context.read<ShopifyStore>();

    return GraphQLProvider(
      client: storefrontClient,
      child: Query$cart$Widget(
          options: Options$Query$cart(
              onComplete: (p0, cartResult) {
                if (cartResult?.cart == null) {
                  // broken cart, reset cart
                  cart.reset(store.selectedCountryCode ?? "");
                  cart.setLineItemCount(0);
                  return;
                }
                final lineItemCount = (cartResult?.cart?.lines.edges ?? [])
                    .fold(
                        0,
                        (int value, Query$cart$cart$lines$edges element) =>
                            value + element.node.quantity);
                cart.setLineItemCount(lineItemCount);
              },
              variables: Variables$Query$cart(
                  cartId: Provider.of<Cart>(context).id ?? "")),
          builder: (result, {fetchMore, refetch}) {
            /* 
In version 1.0, delivery addresses have been removed 
because lumoral.fi utilizes checkout.liquid checkout customization, 
which prevents the ability to cache and refill delivery addresses in the cart.

This logic was used to fetch the delivery address from cart
*/
            // Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress?
            //     deliveryAddress = result.parsedData?.cart?.buyerIdentity
            //                 .deliveryAddressPreferences.isEmpty ==
            //             true
            //         ? null
            //         : result.parsedData?.cart?.buyerIdentity
            //                 .deliveryAddressPreferences.first
            //             as Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress?;
            final cartData = result.parsedData?.cart;
            final cartLines =
                cartData?.lines.edges ?? const <Query$cart$cart$lines$edges>[];
            final bool hasCartData = result.isConcrete && cartData != null;
            final bool emptyCart = hasCartData && cartLines.isEmpty;
            return Scaffold(
              appBar: lumoralAppBar(),
              backgroundColor: Colors.white,
              body: CustomScrollView(
                slivers: [
                  lumoralSilverAppBar(getAppLocalizations(context).myCart,
                      trailingTitle: formatShopifyAmount(
                          cartData?.cost.totalAmount.amount ?? "0",
                          cartData?.cost.totalAmount.currencyCode.name ?? "")),
                  if (hasCartData && emptyCart == false)
                    SliverToBoxAdapter(child: _cartItems(cartLines)),
                  // This logic would show the delivery address fetched above
                  // if (result.isConcrete &&
                  //     emptyCart == false &&
                  //     deliveryAddress != null)
                  //   SliverToBoxAdapter(
                  //       child: _deliveryDetails(deliveryAddress, refetch)),
                  if (hasCartData && emptyCart == true)
                    SliverToBoxAdapter(child: _emptyCart()),
                  // This logic would show the update address button if there was no delivery address
                  // if (result.isConcrete &&
                  //     emptyCart == false &&
                  //     deliveryAddress == null)
                  //   SliverToBoxAdapter(
                  //       child: Center(
                  //     child: Padding(
                  //       padding: const EdgeInsets.only(top: 30),
                  //       child: PrimaryButton.small("Update address", () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (context) => ProfileDeliveryInfo(() {
                  //               Navigator.pop(context);
                  //               refetch!();
                  //             }),
                  //           ),
                  //         );
                  //       }),
                  //     ),
                  //   )),
                  if (hasCartData && emptyCart == false)
                    SliverToBoxAdapter(
                        child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30),
                        child: PrimaryButton.small(
                            getAppLocalizations(context).goToCheckout, () {
                          _sendHitCheckoutAnalytics(result);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CheckoutPage(cartData.checkoutUrl),
                            ),
                          );
                        }),
                      ),
                    ))
                ],
              ),
            );
          }),
    );
  }

  _sendHitCheckoutAnalytics(QueryResult<Query$cart> result) {
    AnalyticsService.shared.track("hit_checkout_on_cart_page", {
      "total": result.parsedData?.cart?.cost.totalAmount.amount,
      "lines": result.parsedData!.cart!.lines.edges
          .map((e) => {
                "title": _title(e),
                "price": _price(e),
                "selling_plan": _sellingPlan(e).toString(),
                "quantity": e.node.quantity.toString()
              })
          .toString()
    });
  }

  // TODO(sergei): Figure out do we need this code or not
  // ignore: unused_element
  Widget _deliveryDetails(
      Query$cart$cart$buyerIdentity$deliveryAddressPreferences$$MailingAddress
          delivery,
      refetch) {
    final localize = getAppLocalizations(context);
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(localize.deliveryInfo,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    "${delivery.address2}, ${delivery.address1}, ${delivery.city}",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w400)),
                Text("${delivery.zip}",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w400)),
              ],
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileDeliveryInfo(() {
                        Navigator.pop(context);
                        refetch!();
                      }),
                    ));
              },
              child: Text(
                localize.edit,
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            )
          ],
        ),
      ]),
    );
  }

  Widget _emptyCart() {
    return Column(
      children: [
        const SizedBox(height: 30),
        SvgPicture.asset("assets/images/cart_empty.svg"),
        const SizedBox(height: 30),
        Text(getAppLocalizations(context).yourCartIsEmpty,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _cartItems(List<Query$cart$cart$lines$edges> items) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          for (final item in items) _cartItem(item),
        ],
      ),
    );
  }

  Widget _cartItem(Query$cart$cart$lines$edges item) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 22),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black.withAlpha(12)),
          color: AppColors.lightGrey,
          borderRadius: const BorderRadius.all(Radius.circular(16))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(padding: const EdgeInsets.all(10), child: _imageWidget(item)),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_titleWidget(item), _priceWidget(item)],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _imageWidget(Query$cart$cart$lines$edges item) {
    Query$cart$cart$lines$edges$node$merchandise merchandise =
        item.node.merchandise;
    if (merchandise
        is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) {
      return ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        child: Image.network(
          merchandise.image?.url ?? "",
          height: 100,
          width: 100,
        ),
      );
    }
    return const Spacer();
  }

  Widget _titleWidget(Query$cart$cart$lines$edges item) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.pixelScale(context)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text.rich(TextSpan(
                style: const TextStyle(
                    fontSize: 14, height: 1.2), //apply style to all
                children: [
                  TextSpan(
                      text: _title(item),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  if (_sellingPlan(item) != null) ...[
                    TextSpan(
                        text: '\n${_sellingPlan(item)}',
                        style: const TextStyle(fontWeight: FontWeight.w500)),
                  ]
                ])),
          ),
          _removeProduct(item)
        ],
      ),
    );
  }

  Widget _priceWidget(Query$cart$cart$lines$edges item) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.spaceBetween,
        runSpacing: 5,
        children: [
          Text(
            _price(item),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          _changeQuantity(item),
        ],
      ),
    );
  }

  Widget _changeQuantity(Query$cart$cart$lines$edges item) {
    var merchandiseId = item.node.id;
    if (item.node.merchandise
        is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) {
      merchandiseId = (item.node.merchandise
              as Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant)
          .id;
    }
    final cart = context.read<Cart>();

    return Mutation$updateQuantity$Widget(
      options: WidgetOptions$Mutation$updateQuantity(onCompleted: (p0, result) {
        if (result?.cartLinesUpdate != null) {
          final lineItemCount = (result?.cartLinesUpdate?.cart?.lines.edges ??
                  [])
              .fold(0, (int value, element) => value + element.node.quantity);
          cart.setLineItemCount(lineItemCount);
          AnalyticsService.shared.track("cart_update_quantity", {
            "title": _title(item),
            "price": _price(item),
            "selling_plan": _sellingPlan(item).toString(),
            "quantity": (result?.cartLinesUpdate?.cart?.lines.edges
                        .firstWhereOrNull(
                            (element) => element.node.id == item.node.id)
                        ?.node
                        .quantity ??
                    0)
                .toString()
          });
        }
      }, onError: (err) {
        context.read<EventStream>().emit(Event(EventType.presentToast,
            metadata: ToastConfiguration(
                ToastState.error, "Error changing item quantity")));
      }),
      builder: (mutate, result) {
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            GestureDetector(
                onTap: () {
                  mutate(Variables$Mutation$updateQuantity(
                      cartId: cart.id ?? "",
                      lines: List<Input$CartLineUpdateInput>.from([
                        Input$CartLineUpdateInput(
                            merchandiseId: merchandiseId,
                            quantity: item.node.quantity - 1,
                            id: item.node.id)
                      ])));
                },
                child: const Icon(Icons.remove_circle_outline,
                    color: Colors.black)),
            Text(item.node.quantity.toString(),
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            GestureDetector(
                onTap: () {
                  mutate(Variables$Mutation$updateQuantity(
                      cartId: cart.id ?? "",
                      lines: List<Input$CartLineUpdateInput>.from([
                        Input$CartLineUpdateInput(
                            merchandiseId: merchandiseId,
                            quantity: item.node.quantity + 1,
                            id: item.node.id)
                      ])));
                },
                child: const Icon(
                  Icons.add_circle_outline,
                  color: Colors.black,
                )),
          ],
        );
      },
    );
  }

  Widget _removeProduct(Query$cart$cart$lines$edges item) {
    final cart = context.read<Cart>();

    return Mutation$removeItemFromCart$Widget(
      options:
          WidgetOptions$Mutation$removeItemFromCart(onCompleted: (p0, result) {
        if (result?.cartLinesRemove != null) {
          final lineItemCount = (result?.cartLinesRemove?.cart?.lines.edges ??
                  [])
              .fold(0, (int value, element) => value + element.node.quantity);
          cart.setLineItemCount(lineItemCount);
          AnalyticsService.shared.track("cart_update_quantity", {
            "title": _title(item),
            "price": _price(item),
            "selling_plan": _sellingPlan(item).toString(),
            "quantity": 0
          });
        }
      }, onError: (err) {
        context.read<EventStream>().emit(Event(EventType.presentToast,
            metadata: ToastConfiguration(
                ToastState.error, "Error removing item from cart")));
      }),
      builder: (mutate, result) {
        return GestureDetector(
          onTap: () {
            mutate(Variables$Mutation$removeItemFromCart(
                cartId: cart.id ?? "", lineIds: [item.node.id]));
          },
          child: SvgPicture.asset("assets/images/trashcan.svg"),
        );
      },
    );
  }
}

String _title(Query$cart$cart$lines$edges item) {
  Query$cart$cart$lines$edges$node$merchandise merchandise =
      item.node.merchandise;
  if (merchandise
      is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) {
    return merchandise.product.title;
  }
  return "";
}

String? _sellingPlan(Query$cart$cart$lines$edges item) {
  Query$cart$cart$lines$edges$node$sellingPlanAllocation?
      sellingPlanAllocation = item.node.sellingPlanAllocation;
  if (sellingPlanAllocation
      is Query$cart$cart$lines$edges$node$$CartLine$sellingPlanAllocation) {
    Query$cart$cart$lines$edges$node$sellingPlanAllocation$sellingPlan?
        // ignore: sdk_version_since
        subscription = item.node.sellingPlanAllocation?.sellingPlan;
    return subscription?.name;
  }
  return null;
}

String _price(Query$cart$cart$lines$edges item) {
  Query$cart$cart$lines$edges$node$merchandise merchandise =
      item.node.merchandise;
  if (merchandise
      is Query$cart$cart$lines$edges$node$$CartLine$merchandise$$ProductVariant) {
    return formatShopifyAmount(
        merchandise.price.amount, merchandise.price.currencyCode.name);
  }
  return "";
}
