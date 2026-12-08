import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingItem {
  final String title;
  final String description;
  final String assetName;

  OnboardingItem(this.title, this.description, this.assetName);
}

class OnboardingComponent extends StatelessWidget {
  final OnboardingItem item;
  final double textsHeight;

  const OnboardingComponent(this.item, this.textsHeight, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: textsHeight * 0.6),
        child: AutoSizeText(
          item.title,
          maxLines: 3,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        ),
      ),
      if (item.description.isEmpty == false) SizedBox(height: textsHeight * 0.1),
      if (item.description.isEmpty == false)
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: textsHeight * 0.3),
          child: AutoSizeText(item.description,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        ),
      const SizedBox(height: 16),
      SizedBox(
        height: MediaQuery.of(context).size.width - 70,
        child: SvgPicture.asset("assets/images/${item.assetName}.svg", fit: BoxFit.fitHeight),
      ),
      const SizedBox(height: 16)
    ]);
  }
}
