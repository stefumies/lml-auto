import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class NotificationsPage extends StatelessWidget {
  final VoidCallback onRequestNotifications;
  const NotificationsPage(this.onRequestNotifications, {super.key});

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Scaffold(
        appBar: lumoralAppBar(),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(height: 1),
                Wrap(
                  alignment: WrapAlignment.center,
                  runSpacing: 30,
                  children: [
                    SvgPicture.asset("assets/images/notification_skeleton.svg"),
                    Text(
                      textAlign: TextAlign.center,
                      localize.dontWantToMissASessionEnableNotifications,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                    ),
                    Text(
                        textAlign: TextAlign.center,
                        localize.allowNotificationsBelow,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))
                  ],
                ),
                Column(children: [
                  PrimaryButton.small(localize.enableNotifications, onRequestNotifications),
                  const SizedBox(height: 15),
                  TextButton(
                      onPressed: () {
                        context.read<EventStream>().emit(const Event(EventType.dismissPopup));
                      },
                      child: Text(
                        localize.skip,
                        style: TextStyle(color: AppColors.gray3, fontSize: 16, fontWeight: FontWeight.w500),
                      )),
                ])
              ],
            ),
          ),
        ));
  }
}
