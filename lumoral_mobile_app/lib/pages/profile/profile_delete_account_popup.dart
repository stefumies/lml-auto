import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/checkbox.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_delete.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/subscriptions_controller.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class _ProfileDeleteAccountCheckboxItem {
  final String title;
  final bool tellUsMore;
  final TextEditingController? controller;
  _ProfileDeleteAccountCheckboxItem(this.title, this.tellUsMore, this.controller);
}

class ProfileDeleteAccountPopup extends StatefulWidget {
  final VoidCallback onClose;

  const ProfileDeleteAccountPopup(this.onClose, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _ProfileDeleteAccountPopupState();
  }
}

class _CancelSubscriptionOption {
  String title;
  String description;
  bool cancelsSubscription;

  _CancelSubscriptionOption(this.title, this.description, this.cancelsSubscription);
}

class _ProfileDeleteAccountPopupState extends State<ProfileDeleteAccountPopup> {
  final anotherSolutionController = TextEditingController();
  final otherController = TextEditingController();
  List<_ProfileDeleteAccountCheckboxItem> _checkboxItems = [];
  int selectedIndex = 0;
  String reason = "";
  List<_ProfileDeleteAccountCheckboxItem> selectedReasons = [];
  List<String> _nonCancelledSubscriptionIds = [];
  List<_CancelSubscriptionOption> _cancelSubscriptionOptions = [];
  _CancelSubscriptionOption? _selectedCancelOption;
  bool _deleteAccountButtonIsLoading = false;

  @override
  void didChangeDependencies() {
    final localize = getAppLocalizations(context);
    _checkboxItems = [
      _ProfileDeleteAccountCheckboxItem(localize.myScheduleDidNotSupportTheUse, false, null),
      _ProfileDeleteAccountCheckboxItem(localize.iFoundTheDeviceUncomfortable, false, null),
      _ProfileDeleteAccountCheckboxItem(localize.iFoundAnotherSolution, true, anotherSolutionController),
      _ProfileDeleteAccountCheckboxItem(localize.otherReasons, true, otherController)
    ];
    _cancelSubscriptionOptions = [
      _CancelSubscriptionOption(localize.keepSubscriptionActive, localize.subscriptionWillBeKeptActive, false),
      _CancelSubscriptionOption(localize.cancelSubscription(2), localize.cancelSubscription(2), true)
    ];
    super.didChangeDependencies();
  }

  @override
  void initState() {
    _setupSubscriptionIds();
    super.initState();
  }

  _setupSubscriptionIds() async {
    SubscriptionsController controller = context.read<SubscriptionsController>();
    _selectedCancelOption = _cancelSubscriptionOptions.isEmpty ? null : _cancelSubscriptionOptions.first;
    List<String> ids = await controller.nonCancelledSubscriptionIds;
    setState(() {
      _nonCancelledSubscriptionIds = ids;
    });
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
      child: GraphQLProvider(
        client: client,
        child: SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.88),
            child: SingleChildScrollView(
              child: selectedIndex == 0 ? _firstScreen : _secondScreen,
            ),
          ),
        ),
      ),
    );
  }

  Widget get _firstScreen => Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(getAppLocalizations(context).deletingYourAccountWillDoTheFollowing,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
            const SizedBox(height: 20),
            Text(getAppLocalizations(context).yourAccountWillBeDeleted,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            if (_nonCancelledSubscriptionIds.isEmpty == false) ...[
              const SizedBox(height: 30),
              cancelSubscriptionsWindow,
            ],
            const SizedBox(height: 20),
            Row(
              children: [
                SecondaryButton.small(getAppLocalizations(context).cancel, widget.onClose),
                const Spacer(),
                PrimaryButton.small(getAppLocalizations(context).next, () {
                  setState(() {
                    selectedIndex = 1;
                  });
                })
              ],
            )
          ],
        ),
      );

  Widget get cancelSubscriptionsWindow => Column(
        children: [
          for (_CancelSubscriptionOption option in _cancelSubscriptionOptions)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCancelOption = option;
                  });
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Stack(children: [
                        SvgPicture.asset("assets/images/empty_circle.svg"),
                        if (_selectedCancelOption == option)
                          Container(
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.lightPurple),
                              height: 8,
                              width: 8)
                      ]),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            option.title,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 6),
                          Text(option.description,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.gray3))
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
        ],
      );

  Widget get _secondScreen => Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(getAppLocalizations(context).whyAreYouDeletingYourAccount,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
            const SizedBox(height: 20),
            _checkboxes,
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                runSpacing: 16,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  SecondaryButton.small(getAppLocalizations(context).cancel, widget.onClose),
                  PrimaryButton.small(
                    getAppLocalizations(context).deleteAccount,
                    () {
                      _deleteAccountAction();
                    },
                    isLoading: _deleteAccountButtonIsLoading,
                  )
                ],
              ),
            ),
          ],
        ),
      );

  _deleteAccountAction() {
    deleteAccount() {
      client.value.mutate$CustomerDelete(Options$Mutation$CustomerDelete(
          onCompleted: (p0, deleteAccountResult) async {
            if (deleteAccountResult?.customerDelete != null) {
              AnalyticsService.shared.track("deleted_account", {
                "reasons": selectedReasons.map((r) => {"reason": r.title, "detail": r.controller?.text}).toString()
              });
              widget.onClose();
              await FirebaseAuth.instance.signOut();
            }
          },
          onError: (e) {
            setState(() {
              _deleteAccountButtonIsLoading = false;
            });
            context.read<EventStream>().emit(
                  Event(
                    EventType.presentToast,
                    metadata: ToastConfiguration(ToastState.error, "Error deleting account"),
                  ),
                );
          },
          variables: Variables$Mutation$CustomerDelete(
              input: Input$CustomerDeleteInput(authProviderId: FirebaseAuth.instance.currentUser?.uid ?? ""))));
    }

    setState(() {
      _deleteAccountButtonIsLoading = true;
    });
    if (_nonCancelledSubscriptionIds.isNotEmpty && _selectedCancelOption?.cancelsSubscription == true) {
      SubscriptionsController controller = context.read<SubscriptionsController>();
      List<bool> resultArray = [];
      for (var element in _nonCancelledSubscriptionIds) {
        controller.cancelSubscriptionTryingAllStores(element, (success) {
          resultArray.add(success);
          if (resultArray.length == _nonCancelledSubscriptionIds.length) {
            if (resultArray.where((element) => element == false).isEmpty) {
              // cancellation of all subs was success
              context.read<EventStream>().emit(
                    Event(
                      EventType.presentToast,
                      metadata: ToastConfiguration(ToastState.success, "Successfully cancelled subscriptions"),
                    ),
                  );
              deleteAccount();
            } else {
              setState(() {
                _deleteAccountButtonIsLoading = false;
              });
              context.read<EventStream>().emit(
                    Event(
                      EventType.presentToast,
                      metadata: ToastConfiguration(ToastState.error, "Error cancelling subscriptions"),
                    ),
                  );
              controller.fetchSubscriptionDetails();
            }
          }
        });
      }
    } else {
      deleteAccount();
    }
  }

  void onCheckboxChange(item) {
    setState(() {
      if (selectedReasons.contains(item) == true) {
        selectedReasons.remove(item);
      } else {
        selectedReasons.add(item);
      }
    });
  }

  Widget get _checkboxes => Column(
        children: [
          for (_ProfileDeleteAccountCheckboxItem item in _checkboxItems)
            Column(children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onCheckboxChange(item),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppCheckbox(
                      isSelected: selectedReasons.contains(item),
                      onChanged: (_) => onCheckboxChange(item),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                            text: item.title,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black),
                            children: item.tellUsMore
                                ? [
                                    TextSpan(
                                      text: " ${getAppLocalizations(context).tellUsMore}",
                                      style:
                                          TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.gray3),
                                    ),
                                  ]
                                : null),
                      ),
                    ),
                  ],
                ),
              ),
              if (item.tellUsMore && selectedReasons.contains(item))
                Padding(padding: const EdgeInsets.only(top: 12), child: LumoralTextField.custom("", item.controller!)),
              const SizedBox(height: 16)
            ]),
        ],
      );
}
