import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/shopify/pdp/pdp.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/selling_plans/selling_plans.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/add_item.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/store/cart_page.dart';
import 'package:lumoral_mobile_app/pages/store/shopify_app_bar.dart';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/shopify_store.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

import '../../services/shopify_services/shopify_api.dart';
import '../../services/shopify_storefront_services/storefront_api.dart';
import '../../utils/formatter.dart';

class ProductDetailPage extends StatefulWidget {
  final String id;

  const ProductDetailPage({required this.id, Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _currentImage = 0;
  Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes? _sellingPlan;
  final TextEditingController _dropdownController = TextEditingController();

  @override
  void didChangeDependencies() {
    _dropdownController.text = getAppLocalizations(context).choosePlan;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return GraphQLProvider(
        client: adminClient,
        child: MaterialApp(
            home: Scaffold(
                backgroundColor: const Color(0xffffffff),
                appBar: shopifyAppBar(context,
                    leadingWidget: GestureDetector(
                      onTap: () => {Navigator.pop(context)},
                      child: const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Icon(Icons.arrow_back_ios, color: Colors.black),
                      ),
                    ), onCartTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartPage(),
                    ),
                  );
                }),
                body: Query$product$Widget(
                  options: Options$Query$product(
                      onComplete: (p0, p1) {
                        AnalyticsService.shared.track("viewed_pdp", {
                          "id": widget.id,
                          "title": p1?.product?.title,
                          "price":
                              p1?.product?.priceRangeV2.minVariantPrice.amount
                        });
                      },
                      variables: Variables$Query$product(id: widget.id)),
                  builder: (result, {fetchMore, refetch}) {
                    if (result.hasException) {
                      return Text(result.exception.toString());
                    }

                    if (result.isLoading) {
                      return const Center(child: CupertinoActivityIndicator());
                    }

                    if (result.parsedData == null) {
                      return Text(localize.noProductFound);
                    }

                    var product = result.parsedData!.product!;

                    // preload all images
                    for (var imageNode in product.images.nodes) {
                      precacheImage(NetworkImage(imageNode.url), context);
                    }

                    return GraphQLProvider(
                      client: storefrontClient,
                      child: Stack(children: [
                        SingleChildScrollView(
                            padding: const EdgeInsets.only(
                              left: 16,
                              right: 16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                        child: Text(product.title,
                                            style: TextStyle(
                                              fontSize: 32.pixelScale(context),
                                              fontWeight: FontWeight.bold,
                                            ))),
                                    const SizedBox(width: 25),
                                    Text(
                                      formatShopifyAmount(
                                          product.priceRangeV2.minVariantPrice
                                              .amount,
                                          product.priceRangeV2.minVariantPrice
                                              .currencyCode.name),
                                      style: TextStyle(
                                          fontSize: 28.pixelScale(context),
                                          color: const Color(0xff999999)),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  height: 30,
                                ),
                                LayoutBuilder(builder: (BuildContext context,
                                    BoxConstraints constraints) {
                                  var maxWidth = constraints.maxWidth;
                                  return SizedBox(
                                    width: maxWidth,
                                    height: maxWidth,
                                    child: PageView.builder(
                                      onPageChanged: (int index) {
                                        setState(() {
                                          _currentImage = index;
                                        });
                                      },
                                      itemCount: product.images.nodes.length,
                                      itemBuilder: (context, index) =>
                                          ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              child: AspectRatio(
                                                  aspectRatio: 1,
                                                  child: Image.network(
                                                      product.images
                                                          .nodes[index].url,
                                                      fit: BoxFit.cover))),
                                    ),
                                  );
                                }),
                                product.images.nodes.length > 1
                                    ? SizedBox(
                                        height: 40,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: List.generate(
                                            product.images.nodes.length,
                                            (index) => AnimatedContainer(
                                              duration: const Duration(
                                                  milliseconds: 300),
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 5.0),
                                              height: 10,
                                              width: 10,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: _currentImage == index
                                                    ? Theme.of(context)
                                                        .primaryColor
                                                    : Colors.grey,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                                const SizedBox(
                                  height: 20,
                                ),
                                if (Provider.of<ShopifyStore>(context)
                                    .subscriptionProductIdsForStores
                                    .values
                                    .contains(product.id)) ...[
                                  _sellingPlans(),
                                  const SizedBox(height: 20)
                                ],
                                HtmlWidget(product.descriptionHtml),
                                const SizedBox(
                                  height: 120,
                                ),
                              ],
                            )),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                            color: Colors.transparent,
                            child: SafeArea(
                                child: Center(
                              child: _addToCart(product),
                            )),
                          ),
                        ),
                      ]),
                    );
                  },
                ))));
  }

  Widget _addToCart(product) {
    final localize = getAppLocalizations(context);
    return Mutation$addItemToCart$Widget(
        options: WidgetOptions$Mutation$addItemToCart(
            onCompleted: (p0, mutationResult) {
          if (mutationResult?.cartLinesAdd != null) {
            final lineItemCount =
                (mutationResult?.cartLinesAdd?.cart?.lines.edges ?? []).fold(
                    0, (int value, element) => value + element.node.quantity);
            context.read<Cart>().setLineItemCount(lineItemCount);
            AnalyticsService.shared.track("added_to_cart", {
              "id": product.id,
              "title": product.title,
              "selling_plan": _dropdownController.text,
              "price": product.priceRangeV2.minVariantPrice.amount,
              "quantity": 1
            });
          }
        }, onError: (error) {
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(
                  ToastState.error, localize.errorAddingItemToCart)));
        }),
        builder: (mutate, result) {
          return PrimaryButton.small(
            localize.addToCart,
            (Provider.of<ShopifyStore>(context)
                        .subscriptionProductIdsForStores
                        .values
                        .contains(product.id) &&
                    _sellingPlan == null)
                ? null
                : () {
                    mutate(Variables$Mutation$addItemToCart(
                        cartId: context.read<Cart>().id ?? "",
                        lines: List<Input$CartLineInput>.from([
                          Input$CartLineInput(
                              sellingPlanId: _sellingPlan?.id,
                              merchandiseId: product.variants.nodes.first.id,
                              quantity: 1)
                        ])));
                  },
            isLoading: result?.isLoading,
          );
        });
  }

  Widget _sellingPlans() {
    return GraphQLProvider(
      client: adminClient,
      child: Query$sellingPlans$Widget(
          options: Options$Query$sellingPlans(),
          builder: (sellingPlansResult, {fetchMore, refetch}) {
            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(getAppLocalizations(context).chooseYourDeliveryFrequency,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 16),
                  DropdownMenu(
                      controller: _dropdownController,
                      onSelected: (val) {
                        setState(() {
                          _sellingPlan = val
                              as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes;
                        });
                      },
                      width: MediaQuery.of(context).size.width - 36,
                      inputDecorationTheme: InputDecorationTheme(
                          enabledBorder: OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.gray2, width: 1)),
                          filled: true,
                          labelStyle: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                          fillColor: AppColors.gray1),
                      dropdownMenuEntries: List<DropdownMenuEntry<Object>>.from(
                          sellingPlansResult.parsedData?.sellingPlanGroups.nodes
                                  .first.sellingPlans.nodes
                                  .map((e) => DropdownMenuEntry(
                                      value: e, label: e.name)) ??
                              [])),
                ]);
          }),
    );
  }
}
