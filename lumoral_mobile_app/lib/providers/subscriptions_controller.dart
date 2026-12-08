import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:lumoral_mobile_app/env.dart';
import 'package:lumoral_mobile_app/graphql/shopify/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/selling_plans/selling_plans.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/subscription.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/cancel_draft.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/change_billing_date.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/commit_contract.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/create_draft.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/pause_contract.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/resume_draft.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/update_interval.graphql.dart';
import 'package:lumoral_mobile_app/graphql/shopify/subscriptions/update/update_selling_plan.graphql.dart';
import 'package:lumoral_mobile_app/services/shopify_services/shopify_api.dart';
import 'package:lumoral_mobile_app/utils/url.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionsController with ChangeNotifier {
  List<String> subscriptionIds = [];
  List<Query$Subscription> subscriptionDetails = [];
  bool isLoading = false;

  cacheSubscriptionsAndRefetch(String storeUrl) async {
    isLoading = true;
    notifyListeners();
    await http.get(Uri.parse('${Env.adminUrl}/app/subscriptions?shop=${shopUrl(storeUrl)}'),
        headers: {'x-shopify-access-token': Env.adminAccessToken, 'Content-Type': 'application/json'});
    fetchSubscriptions();
  }

  fetchSubscriptions() async {
    isLoading = true;
    notifyListeners();
    subscriptionDetails = [];
    // @TODO we can add the url to env
    final response = await http.get(
        Uri.parse('${Env.adminUrl}/app/subscriptions/${FirebaseAuth.instance.currentUser?.uid}'),
        headers: {'x-shopify-access-token': Env.adminAccessToken, 'Content-Type': 'application/json'});
    if (response.statusCode == 200) {
      subscriptionIds = List<String>.from((jsonDecode(response.body) as Map<String, dynamic>)["subscriptionIds"]);
      fetchSubscriptionDetails();
    } else {
      debugPrint("error fetching subscriptions"); // TODO(sergei): Replace with `logger.d()`
    }
  }

  refetchSubscription(String id) async {
    int index = subscriptionDetails.lastIndexWhere((element) => element.subscriptionContract?.id == id);
    QueryResult<Query$Subscription>? result = await adminClient?.value.query$Subscription(
        Options$Query$Subscription(fetchPolicy: FetchPolicy.noCache, variables: Variables$Query$Subscription(id: id)));
    subscriptionDetails.removeWhere((element) => element.subscriptionContract?.id == id);
    _storeCancelledSubscriptionIds();
    if (result?.parsedData != null &&
        result!.parsedData?.subscriptionContract?.status != Enum$SubscriptionContractSubscriptionStatus.CANCELLED) {
      subscriptionDetails.insert(index, result.parsedData!);
    }
    notifyListeners();
  }

  fetchSubscriptionDetails() async {
    List<String> cancelledSubscriptionIds = await _cancelledSubscriptionIds;
    subscriptionIds.removeWhere((element) => cancelledSubscriptionIds.contains(element));
    for (String id in subscriptionIds) {
      QueryResult<Query$Subscription>? result = await adminClient?.value.query$Subscription(Options$Query$Subscription(
          fetchPolicy: FetchPolicy.noCache, variables: Variables$Query$Subscription(id: id)));
      if (result?.parsedData != null) {
        subscriptionDetails = subscriptionDetails
                .where((element) => element.subscriptionContract?.id != result?.parsedData?.subscriptionContract?.id)
                .toList() +
            [result!.parsedData!].toList();
      }
    }
    _storeCancelledSubscriptionIds();
    subscriptionDetails = subscriptionDetails
        .where((element) =>
            element.subscriptionContract?.status != Enum$SubscriptionContractSubscriptionStatus.CANCELLED &&
            element.subscriptionContract != null)
        .toList();
    isLoading = false;
    notifyListeners();
  }

  _storeCancelledSubscriptionIds() async {
    // storing to optimize fetching active/paused subscriptions
    List<String> ids = subscriptionDetails
        .where(
            (element) => element.subscriptionContract?.status == Enum$SubscriptionContractSubscriptionStatus.CANCELLED)
        .toList()
        .map((e) => e.subscriptionContract!.id)
        .toList();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cachedIds = prefs.getStringList("cancelled_subscription_ids") ?? [];
    ids = cachedIds.where((element) => ids.contains(element) == false).toList() + ids;
    prefs.setStringList("cancelled_subscription_ids", ids);
  }

  Future<List<String>> get _cancelledSubscriptionIds async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList("cancelled_subscription_ids") ?? [];
  }

  Future<List<String>> get nonCancelledSubscriptionIds async {
    List<String> cancelledSubIds = await _cancelledSubscriptionIds;
    return subscriptionIds.where((element) => cancelledSubIds.contains(element) == false).toList();
  }
}

extension SubscriptionOperation on SubscriptionsController {
  resumeSubscription(String contractId, Function(bool success) onResult) {
    _createDraft(contractId, (draftId) {
      if (draftId != null) {
        adminClient?.value.mutate$resumeDraft(Options$Mutation$resumeDraft(
            onCompleted: (p0, resumeDraftResult) {
              _commitDraft(resumeDraftResult?.subscriptionDraftUpdate?.draft?.id, onResult);
            },
            variables: Variables$Mutation$resumeDraft(draftId: draftId)));
      }
    });
  }

  cancelSubscription(String contractId, Function(bool success) onResult) {
    _createDraft(contractId, (draftId) {
      if (draftId != null) {
        adminClient?.value.mutate$cancelDraft(Options$Mutation$cancelDraft(
            onCompleted: (p0, cancelDraftResult) {
              _commitDraft(cancelDraftResult?.subscriptionDraftUpdate?.draft?.id, onResult);
            },
            variables: Variables$Mutation$cancelDraft(draftId: draftId)));
      }
    });
  }

  pauseSubscription(String contractId, Function(bool success) onResult) {
    _createDraft(contractId, (draftId) {
      if (draftId != null) {
        adminClient?.value.mutate$pauseDraft(Options$Mutation$pauseDraft(
            onCompleted: (p0, pauseDraftResult) {
              _commitDraft(pauseDraftResult?.subscriptionDraftUpdate?.draft?.id, onResult);
            },
            variables: Variables$Mutation$pauseDraft(draftId: draftId)));
      }
    });
  }

  changeSubscriptionFrequency(String contractId, String lineId,
      Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes? toSellingPlan, Function(bool success) onResult) {
    _createDraft(contractId, (draftId) {
      if (draftId != null) {
        adminClient?.value.mutate$updateSellingPlan(Options$Mutation$updateSellingPlan(
            onCompleted: (p0, updateSellingPlanResult) {
              Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy?
                  deliveryPolicy = toSellingPlan?.deliveryPolicy
                      as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$deliveryPolicy$$SellingPlanRecurringDeliveryPolicy?;
              Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy?
                  billigPolicy = toSellingPlan?.billingPolicy
                      as Query$sellingPlans$sellingPlanGroups$nodes$sellingPlans$nodes$billingPolicy$$SellingPlanRecurringBillingPolicy?;
              if (deliveryPolicy != null && billigPolicy != null) {
                adminClient?.value.mutate$updateIntervalDraft(Options$Mutation$updateIntervalDraft(
                    onCompleted: (p0, updateIntervalMutationResult) {
                      _commitDraft(draftId, onResult);
                    },
                    variables: Variables$Mutation$updateIntervalDraft(
                        draftId: draftId,
                        deliveryInterval: deliveryPolicy.interval,
                        deliveryIntervalCount: deliveryPolicy.intervalCount,
                        interval: billigPolicy.interval,
                        intervalCount: billigPolicy.intervalCount)));
              }
            },
            variables: Variables$Mutation$updateSellingPlan(
                draftId: draftId,
                lineId: lineId,
                sellingPlanId: toSellingPlan?.id,
                sellingPlanName: toSellingPlan?.name)));
      }
    });
  }

  changeSubscriptionRenewalDate(String contractId, DateTime toDate, Function(bool success) onResult) {
    adminClient?.value.mutate$changeBillingDate(Options$Mutation$changeBillingDate(
        onCompleted: (p0, mutationResult) {
          onResult(mutationResult != null);
        },
        variables: Variables$Mutation$changeBillingDate(contractId: contractId, date: toDate.toIso8601String())));
  }

  _createDraft(String contractId, Function(String? draftId) onComplete) {
    adminClient?.value.mutate$createDraft(Options$Mutation$createDraft(
        onCompleted: (p0, draftCreationResult) {
          onComplete(draftCreationResult?.subscriptionContractUpdate?.draft?.id);
        },
        variables: Variables$Mutation$createDraft(contractId: contractId)));
  }

  _commitDraft(String? draftId, Function(bool success) onResult) {
    adminClient?.value.mutate$commitContract(Options$Mutation$commitContract(
        onCompleted: (p0, draftCommitResult) {
          onResult(draftCommitResult?.subscriptionDraftCommit?.contract?.id != null);
        },
        variables: Variables$Mutation$commitContract(draftId: draftId ?? "")));
  }

  cancelSubscriptionTryingAllStores(String contractId, Function(bool) onSuccess) {
    _cancelWithClient(contractId, finnishShopifyGQLClient, (success) {
      if (success) {
        onSuccess(true);
      } else {
        _cancelWithClient(contractId, swedishShopifyGQLClient, (success) {
          onSuccess(success);
        });
      }
    });
  }

  _cancelWithClient(String contractId, GraphQLClient client, Function(bool) onResult) {
    client.mutate$createDraft(Options$Mutation$createDraft(
        onCompleted: (p0, draftCreationResult) {
          client.mutate$cancelDraft(Options$Mutation$cancelDraft(
              onCompleted: (p0, cancelDraftResult) {
                client.mutate$commitContract(Options$Mutation$commitContract(
                    onCompleted: (p0, draftCommitResult) {
                      onResult(draftCommitResult?.subscriptionDraftCommit?.contract?.id != null);
                    },
                    variables: Variables$Mutation$commitContract(
                        draftId: cancelDraftResult?.subscriptionDraftUpdate?.draft?.id ?? "")));
              },
              variables: Variables$Mutation$cancelDraft(
                  draftId: draftCreationResult?.subscriptionContractUpdate?.draft?.id ?? "")));
        },
        variables: Variables$Mutation$createDraft(contractId: contractId)));
  }
}
