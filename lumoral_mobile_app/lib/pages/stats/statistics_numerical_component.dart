import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_box.dart';

class StatisticsNumericalComponent extends StatelessWidget {
  final int number;
  final String description;

  const StatisticsNumericalComponent(this.number, this.description, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          boxShadow: [lumoralBoxShadow],
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(16))),
      child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(number.toString(), style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w700)),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(description, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            )
          ])),
    );
  }
}
