import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/create_cart.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/cart/update_customer.graphql.dart';
import 'package:lumoral_mobile_app/graphql/storefront/schema.graphql.dart';
import 'package:lumoral_mobile_app/services/shopify_storefront_services/storefront_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cart with ChangeNotifier {
  String? id;
  int _lineItemCount = 0;
  final _storage = const FlutterSecureStorage();

  int get lineItemCount => _lineItemCount;

  Future<void> config(String countryCode) async {
    String? token = await _storage.read(
        key:
            '${countryCode}_order_id_${FirebaseAuth.instance.currentUser?.uid}');
    if (token != null && token.isEmpty == false) {
      _set(token);
    } else {
      _createCart(countryCode);
    }
  }

  Future<void> reset(String countryCode) async {
    _createCart(countryCode);
  }

  void _createCart(String countryCode) {
    storefrontClient?.value.mutate$createCart(Options$Mutation$createCart(
        onCompleted: (p0, p1) {
          String id = p1?.cartCreate?.cart?.id ?? "";
          _storage.write(
              key:
                  '${countryCode}_order_id_${FirebaseAuth.instance.currentUser?.uid}',
              value: id);
          _set(id);
          updateDeliveryAddress(() {});
        },
        variables: Variables$Mutation$createCart(
            attributes: List<Input$AttributeInput>.from([
              Input$AttributeInput(
                  key: "user_id",
                  value: FirebaseAuth.instance.currentUser?.uid ?? "")
            ]),
            buyerIdentity: Input$CartBuyerIdentityInput(
                email: FirebaseAuth.instance.currentUser?.email ?? ""))));
  }

/* 
In version 1.0, delivery addresses have been removed 
because lumoral.fi utilizes checkout.liquid checkout customization, 
which prevents the ability to cache and refill delivery addresses in the cart.

This logic doesn't work with current checkout
*/
  void updateDeliveryAddress(Function onComplete) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? getPrefs = prefs.getString('delivery_info');
    if (getPrefs == null) {
      return;
    }
    Map<String, dynamic> deliveryInfo = jsonDecode(getPrefs);

    storefrontClient?.value.mutate$update_customer(
        Options$Mutation$update_customer(
            onCompleted: (p0, p1) {
              onComplete();
            },
            variables: Variables$Mutation$update_customer(
                buyerIdentity: Input$CartBuyerIdentityInput(
                    phone: deliveryInfo["phone_number"],
                    email: deliveryInfo["email"],
                    deliveryAddressPreferences:
                        List<Input$DeliveryAddressInput>.from([
                      Input$DeliveryAddressInput(
                          deliveryAddress: Input$MailingAddressInput(
                              firstName: deliveryInfo["first_name"],
                              lastName: deliveryInfo["last_name"],
                              phone: deliveryInfo["phone_number"],
                              address1: deliveryInfo["delivery_address"],
                              address2: deliveryInfo["apartment"],
                              province: deliveryInfo["province"],
                              zip: deliveryInfo["zip_code"],
                              city: deliveryInfo["city"],
                              country: deliveryInfo["country"]))
                    ])),
                cartId: id ?? "")));
  }

  void _set(String id) {
    this.id = id;
    notifyListeners();
  }

  void setLineItemCount(int count) {
    if (_lineItemCount == count) {
      return;
    }
    _lineItemCount = count;
    notifyListeners();
  }
}
