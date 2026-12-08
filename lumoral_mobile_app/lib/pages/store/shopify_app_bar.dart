import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/cart.graphql.dart';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/services/shopify_storefront_services/storefront_api.dart';
import 'package:provider/provider.dart';

AppBar shopifyAppBar(BuildContext context, {Widget? leadingWidget, bool showsCart = true, VoidCallback? onCartTap}) {
  Widget cartWidget(int lineItemCount) {
    return SizedBox(
      height: 40,
      width: 48,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Align(alignment: Alignment.centerLeft, child: SvgPicture.asset("assets/images/cart.svg")),
          ),
          if (lineItemCount > 0)
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Align(
                  alignment: Alignment.topLeft,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return ScaleTransition(
                        scale: Tween<double>(begin: 1.3, end: 1).animate(animation),
                        child: child,
                      );
                    },
                    child: Container(
                        key: ValueKey<String>(lineItemCount.toString()),
                        decoration: BoxDecoration(
                            color: AppColors.lightPurple,
                            borderRadius: const BorderRadius.all(Radius.circular(16)),
                            border: Border.all(color: Colors.white, width: 2)),
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.5),
                            child: Text(
                              lineItemCount.toString(),
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white),
                            ))),
                  )),
            )
        ],
      ),
    );
  }

  return AppBar(
    leading: leadingWidget,
    surfaceTintColor: Colors.white,
    iconTheme: const IconThemeData(
      color: Colors.black,
    ),
    centerTitle: true,
    title: SvgPicture.asset("assets/images/lumoral_logo.svg"),
    shadowColor: Colors.transparent,
    backgroundColor: Colors.white,
    actions: [
      if (showsCart)
        GraphQLProvider(
          client: storefrontClient,
          child: Query$cart$Widget(
              options: Options$Query$cart(
                  variables: Variables$Query$cart(cartId: Provider.of<Cart>(context).id ?? ""),
                  onComplete: (p0, cartResult) {
                    final lineItemCount = (cartResult?.cart?.lines.edges ?? [])
                        .fold(0, (int value, Query$cart$cart$lines$edges element) => value + element.node.quantity);
                    context.read<Cart>().setLineItemCount(lineItemCount);
                  }),
              builder: (result, {fetchMore, refetch}) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: GestureDetector(
                    onTap: onCartTap,
                    child: cartWidget(context.watch<Cart>().lineItemCount),
                  ),
                );
              }),
        )
    ],
  );
}
