import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/pages/store/order_proccessed_page.dart';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:provider/provider.dart';

class CheckoutPage extends StatefulWidget {
  final String checkouturl;
  const CheckoutPage(this.checkouturl, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _CheckoutPageState();
  }
}

// ignore: must_be_immutable
class _CheckoutPageState extends State<CheckoutPage> {
  Widget? _resultPopup;
  @override
  Widget build(BuildContext context) {
    final cart = context.read<Cart>();
    final store = context.read<ShopifyStore>();
    final subscriptionsController = context.read<SubscriptionsController>();

    return Stack(children: [
      Scaffold(
        appBar: lumoralAppBar(),
        body: InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(widget.checkouturl)),
          onTitleChanged: (page, string) async {
            WebUri? url = await page.getUrl();
            if (url.toString().contains("thank_you")) {
              AnalyticsService.shared.track("placed_order", null);
              setState(() {
                cart.setLineItemCount(0);
                cart.reset(store.selectedCountryCode ?? "");
                subscriptionsController.cacheSubscriptionsAndRefetch(store.url);
                _resultPopup = OrderProccessedPage(true, () {
                  Navigator.pop(context);
                });
              });
            } else if (url.toString().contains("error") == true) {
              setState(() {
                _resultPopup = OrderProccessedPage(false, () {
                  Navigator.pop(context);
                });
              });
            }
          },
        ),
      ),
      if (_resultPopup != null)
        PopupContainerView(
            _resultPopup!, Colors.black.withAlpha(100), MainAxisAlignment.end)
    ]);
  }
}
