import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

class ProfileLogoutPopup extends StatelessWidget {
  final VoidCallback onClose;

  const ProfileLogoutPopup(this.onClose, {super.key});
  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(localize.areYouSureYouWantToLogOut,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.maxFinite,
                  child: Wrap(
                    runSpacing: 16,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      SecondaryButton.small(localize.stayLoggedIn, onClose),
                      PrimaryButton.small(localize.logOut, () async {
                        onClose();
                        await FirebaseAuth.instance.signOut();
                        AnalyticsService.shared.track("logged_out", null);
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
