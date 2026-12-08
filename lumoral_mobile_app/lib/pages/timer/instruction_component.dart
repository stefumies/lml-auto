import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_component.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_page_layout.dart';
import 'package:lumoral_mobile_app/pages/video/video_popup.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:provider/provider.dart';

class InstructionItem {
  final String imageAssetName;
  final String videoAssetName;
  final List<Widget> children;
  final void Function() callback;

  InstructionItem(
      {required this.imageAssetName, required this.videoAssetName, required this.children, required this.callback});
}

class InstructionComponent extends StatelessWidget {
  final InstructionItem item;

  const InstructionComponent({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    return TimerPageLayout(
      header: SizedBox(
        height: MediaQuery.of(context).size.width - 120,
        width: MediaQuery.of(context).size.width - 120,
        child: Stack(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.width - 135,
              width: MediaQuery.of(context).size.width - 135,
              child: Image(image: AssetImage("assets/images/${item.imageAssetName}.png"), fit: BoxFit.fitHeight),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(
                onPressed: () {
                  context
                      .read<EventStream>()
                      .emit(Event(EventType.presentPopup, metadata: VideoPopup(assetName: item.videoAssetName)));
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.zero,
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(12),
                  backgroundColor: AppColors.lightPurple,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            )
          ],
        ),
      ),
      body: Column(
        children: [
          for (Widget child in item.children) ...[child, const SizedBox(height: 10)],
        ],
      ),
      bottomAppBar: BottomAppBar(
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PrimaryButton.small(getAppLocalizations(context).next, item.callback),
          ],
        ),
      ),
    );
  }
}

class RinseInstructionComponent extends StatelessWidget {
  final void Function() callback;
  const RinseInstructionComponent({required this.callback, super.key});

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return InstructionComponent(
      item: InstructionItem(
        imageAssetName: "rinse",
        videoAssetName: "instructions_phase_1",
        children: [
          TimerComponent.text(localize.beginYourJourneyToABetterOralHealth,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          TimerComponent.text(
            localize.wellHelpYouToStartYourFirstTreatment,
          ),
        ],
        callback: callback,
      ),
    );
  }
}

class DeviceInstructionComponent extends StatelessWidget {
  final void Function() callback;
  const DeviceInstructionComponent({required this.callback, super.key});

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return InstructionComponent(
      item: InstructionItem(
        imageAssetName: "put_mouthpiece",
        videoAssetName: "instructions_phase_2",
        children: [
          TimerComponent.text(
            localize.nowLetTheLumoralDoTheTrick,
          ),
        ],
        callback: callback,
      ),
    );
  }
}
