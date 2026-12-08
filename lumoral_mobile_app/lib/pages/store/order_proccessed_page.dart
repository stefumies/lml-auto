import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

class OrderProccessedPage extends StatelessWidget {
  final bool success;
  final Function onNext;
  const OrderProccessedPage(this.success, this.onNext, {super.key});

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
      child: Scaffold(
        body: Align(
          alignment: Alignment.center,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              SvgPicture.asset("assets/images/order_${success ? "succesful" : "failed"}.svg"),
              const SizedBox(height: 30),
              Text(
                  textAlign: TextAlign.center,
                  success ? localize.goodChoiceYourOrderIsNowConfirmed : localize.somethingWentWrongPleaseCheck,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 30),
              if (success)
                PrimaryButton.small(localize.continueShopping, () {
                  onNext();
                }),
              if (!success)
                PrimaryButton.small(localize.tryAgain, () {
                  onNext();
                }),
              const Spacer()
            ],
          ),
        ),
      ),
    );
  }
}
