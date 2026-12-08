import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:intl/intl.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_box.dart';
import 'package:lumoral_mobile_app/common/lumoral_web_view.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/shopify/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/selling_plans/selling_plans.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/subscription.graphql.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/services/shopify_services/shopify_api.dart';
import 'package:lumoral_mobile_app/utils/date.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';

class ProfileMySubscriptionPage extends StatefulWidget {
  const ProfileMySubscriptionPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ProfileMySubscriptionPageState();
  }
}

class _ProfileMySubscriptionPageState extends State<ProfileMySubscriptionPage> {
  List<Query$Subscription$subscriptionContract> _subscriptionResult = [];
  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
        client: adminClient,
        child: Query$sellingPlans$Widget(
          options: Options$Query$sellingPlans(),
          builder: (sellingPlansResult, {fetchMore, refetch}) {
            return Scaffold(
              appBar: lumoralAppBar(),
              body: CustomScrollView(
                slivers: [
                  lumoralSilverAppBar(getAppLocalizations(context).mySubscription(2)),
                  SliverToBoxAdapter(child: _subscriptions(sellingPlansResult)),
                  const SliverPadding(padding: EdgeInsets.only(bottom: 22)),
                  const SliverBottomPadding()
                ],
              ),
            );
          },
        ));
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  void initState() {
    super.initState();
    _subscriptionResult =
        context.read<SubscriptionsController>().subscriptionDetails.map((e) => e.subscriptionContract!).toList();
    context.read<SubscriptionsController>().addListener(() {
      setState(() {
        _subscriptionResult =
            context.read<SubscriptionsController>().subscriptionDetails.map((e) => e.subscriptionContract!).toList();
      });
    });
  }

  Widget _subscriptions(sellingPlansResult) {
    if (_subscriptionResult.isNotEmpty) {
      return Column(
        children: [
          for (Query$Subscription$subscriptionContract node in _subscriptionResult)
            _SubscriptionWidget(node, sellingPlansResult),
        ],
      );
    } else {
      return Padding(
        padding: const EdgeInsets.only(top: 30, left: 46, right: 46),
        child: Text(
            textAlign: TextAlign.center,
            getAppLocalizations(context).mySubscription(0),
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, fontStyle: FontStyle.italic)),
      );
    }
  }
}

class _SubscriptionWidget extends StatefulWidget {
  final Query$Subscription$subscriptionContract node;
  final QueryResult<Query$sellingPlans> sellingPlans;

  const _SubscriptionWidget(this.node, this.sellingPlans);

  @override
  State<StatefulWidget> createState() {
    return _SubscriptionWidgetState();
  }
}

class _SubscriptionWidgetState extends State<_SubscriptionWidget> {
  bool _pauseResumeButtonIsLoading = false;
  bool _cancelButtonIsLoading = false;
  final _datePickerInitialDate = DateTime.now();
  final _datePickerEndDate = DateTime(2030);
  bool _wantToChangeRenewalDate = false;

  @override
  Widget build(BuildContext context) {
    return LumoralAppBox(
      null,
      false,
      Column(children: [
        Padding(padding: const EdgeInsets.only(top: 20, left: 20, right: 20), child: _statusWidget()),
        const SizedBox(height: 16),
        if (widget.node.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE)
          Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _deliveryInfo()),
        Container(color: AppColors.dividerGrey, height: 1),
        for (Query$Subscription$subscriptionContract$lines$nodes nodeItem in widget.node.lines.nodes)
          Padding(
            padding: const EdgeInsets.all(22),
            child: _SubscriptionItemView(nodeItem, widget.node.id, widget.sellingPlans, widget.node.status),
          ),
        if (widget.node.nextBillingDate != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 16, left: 22, right: 22),
            child: AbsorbPointer(
              absorbing: widget.node.status != Enum$SubscriptionContractSubscriptionStatus.ACTIVE,
              child: Opacity(
                  opacity: widget.node.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE ? 1 : 0.5,
                  child: _renewalDate),
            ),
          ),
        Container(color: AppColors.dividerGrey, height: 1),
        const SizedBox(height: 20),
        if (widget.node.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE)
          _pauseSubscription(widget.node.id),
        if (widget.node.status == Enum$SubscriptionContractSubscriptionStatus.PAUSED)
          _resumeSubscription(widget.node.id),
        const SizedBox(height: 20),
        _cancelSubscription(widget.node.id),
        const SizedBox(height: 20)
      ]),
      padding: const EdgeInsets.only(top: 22, left: 22, right: 22),
    );
  }

  Widget _deliveryInfo() {
    final localize = getAppLocalizations(context);
    final order = widget.node.orders.nodes.first;
    String? trackingLink = order.fulfillments
        .firstWhereOrNull((element) => element.trackingInfo.where((tracking) => tracking.url != null).isNotEmpty)
        ?.trackingInfo
        .firstWhereOrNull((element) => element.url != null)
        ?.url;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        SvgPicture.asset(
          "assets/images/subscribe.svg",
          height: 26.pixelScale(context),
          width: 26.pixelScale(context),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Text.rich(TextSpan(
                style: const TextStyle(fontSize: 16), //apply style to all
                children: [
              TextSpan(text: localize.nextDeliveryWillBeShipped, style: const TextStyle(fontWeight: FontWeight.w500)),
              _deliveryAddress,
              if (trackingLink != null) ...[
                const TextSpan(text: '\n'),
                const WidgetSpan(child: SizedBox(height: 24)),
                TextSpan(
                    text: localize.trackShipment,
                    style: const TextStyle(
                        decorationColor: Colors.black,
                        shadows: [Shadow(color: Colors.black, offset: Offset(0, -6))],
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                        decorationThickness: 2,
                        color: Colors.transparent),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.push(context, MaterialPageRoute<void>(builder: (BuildContext context) {
                          return LumoralWebView(trackingLink);
                        }));
                      }),
              ]
            ]))),
      ]),
      const SizedBox(height: 20),
      if (trackingLink == null)
        Text(localize.deliveryInfoUpdate, style: TextStyle(color: AppColors.gray3, fontWeight: FontWeight.w500)),
      Text(localize.toChangeTheDeliveryAddress, style: TextStyle(color: AppColors.gray3, fontWeight: FontWeight.w500)),
      const SizedBox(height: 22),
    ]);
  }

  TextSpan get _deliveryAddress {
    String? address;
    if (widget.node.deliveryMethod
        is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery) {
      final deliveryMethod = widget.node.deliveryMethod
          as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodLocalDelivery;
      address = ' ${deliveryMethod.address.address1}, ${deliveryMethod.address.city}';
    }
    if (widget.node.deliveryMethod
        is Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping) {
      final deliveryMethod = widget.node.deliveryMethod
          as Query$Subscription$subscriptionContract$deliveryMethod$$SubscriptionDeliveryMethodShipping;
      address = ' ${deliveryMethod.address.address1}, ${deliveryMethod.address.city}';
    }
    return TextSpan(text: address, style: const TextStyle(fontWeight: FontWeight.w700));
  }

  Widget _statusWidget() {
    bool activeSubscription = widget.node.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE;
    final localize = getAppLocalizations(context);

    return Row(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(13)),
          child: Container(
              height: 26.pixelScale(context),
              width: 26.pixelScale(context),
              color: activeSubscription ? AppColors.lightGreen : AppColors.lightYellow),
        ),
        const SizedBox(width: 12),
        Expanded(
            child: Text.rich(TextSpan(
                style: const TextStyle(fontSize: 16), //apply style to all
                children: [
              TextSpan(text: localize.subscriptionIs, style: const TextStyle(fontWeight: FontWeight.w500)),
              TextSpan(
                  text: ' ${activeSubscription ? localize.active : localize.paused}',
                  style: const TextStyle(fontWeight: FontWeight.w700))
            ]))),
      ],
    );
  }

  Widget _pauseSubscription(String contractId) {
    final subscriptionsController = context.read<SubscriptionsController>();
    final localize = getAppLocalizations(context);
    return PrimaryButton.small(localize.pauseSubscription, () {
      setState(() {
        _pauseResumeButtonIsLoading = true;
      });
      subscriptionsController.pauseSubscription(contractId, (success) {
        if (success) {
          subscriptionsController.refetchSubscription(widget.node.id);
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(ToastState.success, localize.subscriptionPausedYouCanRestartItAnytime)));
          AnalyticsService.shared.track("paused_subscription", {"subscription_id": widget.node.id});
        } else {
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(ToastState.error, localize.errorPausingSubscription)));
        }
        setState(() {
          _pauseResumeButtonIsLoading = false;
        });
      });
    }, isLoading: _pauseResumeButtonIsLoading);
  }

  Widget _cancelSubscription(String contractId) {
    final subscriptionsController = context.read<SubscriptionsController>();
    final localize = getAppLocalizations(context);
    return SecondaryButton.small(localize.cancelSubscription(1), () {
      context.read<EventStream>().emit(Event(EventType.presentPopup,
          metadata: PopupContainerView(
              ProfileChangeSubscriptionPopup(
                  localize.areYouSureYouWantToCancelYourSubscription,
                  localize.cancelSubscription(1),
                  localize.keepSubscription,
                  Text(localize.byCancellingYourSubscription),
                  true, () {
                setState(() {
                  _cancelButtonIsLoading = true;
                });
                subscriptionsController.cancelSubscription(contractId, (success) {
                  if (success) {
                    final subscriptionsController = context.read<SubscriptionsController>();
                    subscriptionsController.refetchSubscription(widget.node.id);
                    context.read<EventStream>().emit(Event(EventType.presentToast,
                        metadata: ToastConfiguration(ToastState.success, localize.subscriptionCancelled)));
                    AnalyticsService.shared.track("subscription_cancelled", {"subscription_id": widget.node.id});
                  } else {
                    context.read<EventStream>().emit(Event(EventType.presentToast,
                        metadata: ToastConfiguration(ToastState.error, localize.errorCancellingSubscription(1))));
                  }
                  setState(() {
                    _cancelButtonIsLoading = false;
                  });
                });
                context.read<EventStream>().emit(const Event(EventType.dismissPopup));
              }, () {
                setState(() {
                  _cancelButtonIsLoading = false;
                });
                context.read<EventStream>().emit(const Event(EventType.dismissPopup));
              }),
              Colors.black.withAlpha(100),
              MainAxisAlignment.end)));
    }, isLoading: _cancelButtonIsLoading);
  }

  Widget _resumeSubscription(String contractId) {
    final subscriptionsController = context.read<SubscriptionsController>();
    final localize = getAppLocalizations(context);
    return PrimaryButton.small(localize.resumeSubscription, () {
      setState(() {
        _pauseResumeButtonIsLoading = true;
      });
      subscriptionsController.resumeSubscription(contractId, (success) {
        if (success) {
          subscriptionsController.refetchSubscription(widget.node.id);
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(ToastState.success, localize.subscriptionResumed)));
          AnalyticsService.shared.track("resumed_subscription", {"subscription_id": widget.node.id});
        } else {
          context.read<EventStream>().emit(Event(EventType.presentToast,
              metadata: ToastConfiguration(ToastState.error, localize.errorResumingSubscription)));
        }
        setState(() {
          _pauseResumeButtonIsLoading = false;
        });
      });
    }, isLoading: _pauseResumeButtonIsLoading);
  }

  Widget get _renewalDate => Align(
        alignment: Alignment.centerLeft,
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.start, children: [
          TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              onPressed: () {
                setState(() {
                  _wantToChangeRenewalDate = true;
                });
              },
              child: Text(getAppLocalizations(context).changeTheRenewalDate,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      decorationColor: Colors.black,
                      shadows: const [Shadow(color: Colors.black, offset: Offset(0, -6))],
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: _wantToChangeRenewalDate ? TextDecoration.none : TextDecoration.underline,
                      decorationThickness: 2,
                      color: Colors.transparent))),
          if (_wantToChangeRenewalDate)
            Text(
              getAppLocalizations(context).renewalDate,
              style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
            ),
          const SizedBox(height: 8),
          if (_wantToChangeRenewalDate)
            TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                ),
                onPressed: () async {
                  String nextBillingDate = widget.node.nextBillingDate ?? "";
                  DateTime? renewal = await showDatePicker(
                    initialDate: DateTime.parse(nextBillingDate),
                    firstDate: _datePickerInitialDate,
                    lastDate: _datePickerEndDate,
                    builder: (BuildContext context, Widget? child) {
                      return Theme(
                          data: Theme.of(context).copyWith(
                              colorScheme: ColorScheme.light(
                            primary: AppColors.lightPurple,
                          )),
                          child: MediaQuery(
                            data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                            child: child!,
                          ));
                    },
                    context: context,
                  );
                  if (renewal != null) {
                    final subscriptionsController =
                        // ignore: use_build_context_synchronously
                        context.read<SubscriptionsController>();
                    // ignore: use_build_context_synchronously
                    final localize = getAppLocalizations(context);
                    subscriptionsController.changeSubscriptionRenewalDate(widget.node.id, renewal, (success) {
                      if (success) {
                        context.read<EventStream>().emit(Event(EventType.presentToast,
                            metadata: ToastConfiguration(ToastState.success, localize.subscriptionFrequencyChanged)));

                        subscriptionsController.refetchSubscription(widget.node.id);
                        AnalyticsService.shared.track("changed_renewal_date", {
                          "old_date": toYearMonthDay(nextBillingDate),
                          "new_date": toYearMonthDay(renewal.toString()),
                          "subscription_id": widget.node.id
                        });
                      } else {
                        context.read<EventStream>().emit(Event(EventType.presentToast,
                            metadata: ToastConfiguration(ToastState.error, localize.errorChangingRenewalDate)));
                      }
                    });
                  }
                },
                child: Container(
                    decoration: BoxDecoration(
                        color: AppColors.gray1,
                        borderRadius: const BorderRadius.all(Radius.circular(4)),
                        border: Border.all(color: AppColors.gray2, width: 1)),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        DateFormat.yMMMd().format(DateTime.parse(widget.node.nextBillingDate ?? "")),
                        style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ))),
          if (_wantToChangeRenewalDate) ...[
            const SizedBox(height: 16),
            Text(getAppLocalizations(context).adjustRenewalDateInfo,
                style: TextStyle(fontSize: 14, color: AppColors.gray3, fontWeight: FontWeight.w500))
          ]
        ]),
      );
}

class _SubscriptionItemView extends StatefulWidget {
  final String subscriptionContractId;
  final Query$Subscription$subscriptionContract$lines$nodes node;
  final QueryResult<Query$sellingPlans> sellingPlans;
  final Enum$SubscriptionContractSubscriptionStatus status;

  const _SubscriptionItemView(this.node, this.subscriptionContractId, this.sellingPlans, this.status);

  @override
  State<StatefulWidget> createState() {
    return _SubscriptionItemViewState();
  }
}

class _SubscriptionItemViewState extends State<_SubscriptionItemView> {
  final _dropdownController = TextEditingController();

  @override
  initState() {
    super.initState();
    _dropdownController.text = widget.node.sellingPlanName ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _description,
        AbsorbPointer(
            absorbing: widget.status != Enum$SubscriptionContractSubscriptionStatus.ACTIVE,
            child: Opacity(
                opacity: widget.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE ? 1 : 0.5,
                child: _sellingPlans()))
      ],
    );
  }

  Widget get _description => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            getAppLocalizations(context).yourPlan,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(addQuantityToItemName(widget.node.title, widget.node.quantity),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(height: 20),
          AbsorbPointer(
              absorbing: widget.status != Enum$SubscriptionContractSubscriptionStatus.ACTIVE,
              child: Opacity(
                opacity: widget.status == Enum$SubscriptionContractSubscriptionStatus.ACTIVE ? 1 : 0.5,
                child: Text(getAppLocalizations(context).changeYourDeliveryFrequency,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              )),
          const SizedBox(height: 12)
        ],
      );

  String addQuantityToItemName(String input, int quantity) {
    return quantity > 1 ? "$quantity x $input" : input;
  }

  Widget _sellingPlans() {
    final subscriptionsController = context.read<SubscriptionsController>();
    final currentFrequency = _dropdownController.text;

    return DropdownMenu(
        width: MediaQuery.of(context).size.width - 84,
        inputDecorationTheme: InputDecorationTheme(
            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.gray2, width: 1)),
            filled: true,
            labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            fillColor: AppColors.gray1),
        controller: _dropdownController,
        dropdownMenuEntries:
            List<DropdownMenuEntry<Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes>>.from(widget
                    .sellingPlans.parsedData?.sellingPlanGroups.nodes.first.sellingPlans.nodes
                    .map((e) => DropdownMenuEntry(value: e, label: e.name)) ??
                []),
        onSelected: (value) {
          final localize = getAppLocalizations(context);
          context.read<EventStream>().emit(Event(EventType.presentPopup,
              metadata: PopupContainerView(
                  ProfileChangeSubscriptionPopup(
                      localize.youAreAboutToChangeYourLumorinseDeliveryFrequency,
                      localize.confirm,
                      localize.cancel,
                      Text("${localize.youWillReceiveLumorinseTablets} - ${value?.name ?? ""}."),
                      false, () {
                    subscriptionsController
                        .changeSubscriptionFrequency(widget.subscriptionContractId, widget.node.id, value, (success) {
                      if (success) {
                        final subscriptionsController = context.read<SubscriptionsController>();
                        subscriptionsController.refetchSubscription(widget.subscriptionContractId);
                        context.read<EventStream>().emit(Event(EventType.presentToast,
                            metadata: ToastConfiguration(ToastState.success, "Subscription frequency changed")));
                        AnalyticsService.shared.track("changed_subscription_frequency", {
                          "old_value": currentFrequency,
                          "new_value": _dropdownController.text,
                          "subscription_id": widget.subscriptionContractId
                        });
                      } else {
                        context.read<EventStream>().emit(Event(EventType.presentToast,
                            metadata:
                                ToastConfiguration(ToastState.error, localize.errorChangingSubscriptionFrequency)));
                      }
                    });

                    context.read<EventStream>().emit(const Event(EventType.dismissPopup));
                  }, () {
                    _dropdownController.text = currentFrequency;
                    context.read<EventStream>().emit(const Event(EventType.dismissPopup));
                  }),
                  Colors.black.withAlpha(100),
                  MainAxisAlignment.end)));
        });
  }
}

class ProfileChangeSubscriptionPopup extends StatelessWidget {
  final VoidCallback onConfirm;
  final VoidCallback onClose;
  final String title;
  final String confirmText;
  final String cancelText;
  final Widget description;
  final bool verticalButtons;

  const ProfileChangeSubscriptionPopup(this.title, this.confirmText, this.cancelText, this.description,
      this.verticalButtons, this.onConfirm, this.onClose,
      {super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                const SizedBox(height: 20),
                description,
                const SizedBox(height: 40),
                SizedBox(
                  width: double.maxFinite,
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: verticalButtons ? WrapAlignment.center : WrapAlignment.spaceBetween,
                    runAlignment: verticalButtons ? WrapAlignment.center : WrapAlignment.spaceBetween,
                    direction: verticalButtons ? Axis.vertical : Axis.horizontal,
                    children: [
                      SecondaryButton.small(cancelText, onClose),
                      const SizedBox(height: 30),
                      PrimaryButton.small(confirmText, () async {
                        onConfirm();
                      })
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
