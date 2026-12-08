import 'dart:convert';
import 'package:lumoral_mobile_app/providers/cart.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';

/* 
In version 1.0, delivery addresses have been removed 
because lumoral.fi utilizes checkout.liquid checkout customization, 
which prevents the ability to cache and refill delivery addresses in the cart.

This class has been used to save the user's delivery info, 
but its not being used anywhere for now
*/
class ProfileDeliveryInfo extends StatefulWidget {
  final VoidCallback onSave;
  const ProfileDeliveryInfo(this.onSave, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _ProfileDeliveryInfoState();
  }
}

class _ProfileDeliveryInfoState extends State<ProfileDeliveryInfo> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _deliveryAddressAddressController = TextEditingController();
  final _deliveryAndressApartmentController = TextEditingController();
  final _deliveryAddressZipCodeController = TextEditingController();
  final _deliveryAddressCityController = TextEditingController();
  final _deliveryAddressProvenceController = TextEditingController();
  final _deliveryAddressCountryController = TextEditingController();
  final _deliveryInfoController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _expirationDateController = TextEditingController();
  final _cvcController = TextEditingController();
  final _nameController = TextEditingController();

  final _billingAddressAddressController = TextEditingController();
  final _billingAndressApartmentController = TextEditingController();
  final _billingAddressZipCodeController = TextEditingController();
  final _billingAddressCityController = TextEditingController();
  final _billingAddressProvenceController = TextEditingController();
  final _billingAddressCountryController = TextEditingController();

  bool _billingSameAsShipping = false;

  @override
  initState() {
    super.initState();
    _retrieveInfo();
  }

  // @TODO translations
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: lumoralAppBar(),
        body: SafeArea(
            child: CustomScrollView(
          slivers: [
            lumoralSilverAppBar("Delivery info"),
            SliverToBoxAdapter(
              child: _deliveryDetails,
            ),
            // SliverToBoxAdapter(child: _cardDetails),
            SliverToBoxAdapter(
              child: Row(children: [
                const Spacer(),
                PrimaryButton.small("Save", () {
                  _save();
                  final cart = context.read<Cart>();
                  cart.updateDeliveryAddress(() {
                    widget.onSave();
                  });
                }),
                const Spacer()
              ]),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 40))
          ],
        )));
  }

  Widget get _deliveryDetails {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(runSpacing: 8, children: [
            LumoralTextField.profile("First Name", "Ann", TextInputType.text, _firstNameController),
            LumoralTextField.profile("Last Name", "Smith", TextInputType.text, _lastNameController),
            LumoralTextField.profile("Email", "example@domain.com", TextInputType.text, _emailController),
            LumoralTextField.profile("Phone number", "091 000 000", TextInputType.number, _phoneNumberController),
            _addressWidget(
                "Delivery address",
                _deliveryAddressAddressController,
                _deliveryAndressApartmentController,
                _deliveryAddressZipCodeController,
                _deliveryAddressCityController,
                _deliveryAddressProvenceController,
                _deliveryAddressCountryController),
            LumoralTextField.profile("Delivery info", "Floor, door, etc", TextInputType.text, _deliveryInfoController),
          ]),
        ),
      ),
    );
  }

  // TODO(sergei): Figure out do we need this code or not
  // ignore: unused_element
  Widget get _cardDetails {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(runSpacing: 12, children: [
            LumoralTextField.profile("Card number", "Card nr.", TextInputType.number, _cardNumberController),
            LumoralTextField.profile("Expiration date", "xx/xx", TextInputType.text, _expirationDateController),
            LumoralTextField.profile("Cvc", "cvc", TextInputType.number, _cvcController),
            LumoralTextField.profile("Name", "Name on card", TextInputType.text, _nameController),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Billing address", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _billingSameAsShipping = !_billingSameAsShipping;
                    });
                  },
                  child: Row(children: [
                    SvgPicture.asset("assets/images/checkbox_${_billingSameAsShipping ? "filled" : "background"}.svg",
                        height: 16, width: 16),
                    const SizedBox(width: 8),
                    const Text(
                      "Same as above",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                    ),
                    const Spacer()
                  ]),
                ),
              ],
            ),
            if (_billingSameAsShipping == false)
              _addressWidget(
                  null,
                  _billingAddressAddressController,
                  _billingAndressApartmentController,
                  _billingAddressZipCodeController,
                  _billingAddressCityController,
                  _billingAddressProvenceController,
                  _billingAddressCountryController)
          ]),
        ),
      ),
    );
  }

  Widget _addressWidget(
      String? title,
      TextEditingController addressContr,
      TextEditingController aptController,
      TextEditingController zipcodeContr,
      TextEditingController cityContr,
      TextEditingController provenceContr,
      TextEditingController countryContr) {
    return Wrap(runSpacing: 8, children: [
      LumoralTextField.profile(title, "Address", TextInputType.streetAddress, addressContr),
      LumoralTextField.profile(null, "Apartment nr. / Suite / etc.", TextInputType.number, aptController),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 100,
            child: LumoralTextField.profile(null, "Zip code", TextInputType.text, zipcodeContr),
          ),
          SizedBox(width: 200, child: LumoralTextField.profile(null, "City", TextInputType.text, cityContr))
        ],
      ),
      LumoralTextField.profile(null, "Province", TextInputType.text, provenceContr),
      LumoralTextField.profile(null, "Country", TextInputType.text, countryContr),
    ]);
  }

  _save() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    Map<String, dynamic> json = {
      "first_name": _firstNameController.text,
      "last_name": _lastNameController.text,
      "email": _emailController.text,
      "phone_number": _phoneNumberController.text,
      "delivery_address": _deliveryAddressAddressController.text,
      "apartment": _deliveryAndressApartmentController.text,
      "zip_code": _deliveryAddressZipCodeController.text,
      "city": _deliveryAddressCityController.text,
      "province": _deliveryAddressProvenceController.text,
      "country": _deliveryAddressCountryController.text
    };
    final deliveryEncode = jsonEncode(json);
    prefs.setString('delivery_info', deliveryEncode);
    AnalyticsService.shared.track("updated_delivery_info", null);
  }

  _retrieveInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String getPrefs = prefs.getString('delivery_info')!;
    Map<String, dynamic> deliveryInfo = jsonDecode(getPrefs);

    _firstNameController.text = deliveryInfo["first_name"];
    _lastNameController.text = deliveryInfo["last_name"];
    _emailController.text = deliveryInfo["email"];
    _phoneNumberController.text = deliveryInfo["phone_number"];
    _deliveryAddressAddressController.text = deliveryInfo["delivery_address"];
    _deliveryAndressApartmentController.text = deliveryInfo["apartment"];
    _deliveryAddressZipCodeController.text = deliveryInfo["zip_code"];
    _deliveryAddressCityController.text = deliveryInfo["city"];
    _deliveryAddressProvenceController.text = deliveryInfo["province"];
    _deliveryAddressCountryController.text = deliveryInfo["country"];
  }
}
