import 'package:flutter/material.dart';

class SliverBottomPadding extends StatelessWidget {
  const SliverBottomPadding({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    final padding = EdgeInsets.only(bottom: bottom + bottom * 0.3);
    return SliverPadding(padding: padding);
  }
}

class BottomPadding extends StatelessWidget {
  const BottomPadding({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    final padding = EdgeInsets.only(bottom: bottom + bottom * 0.3);
    return Padding(padding: padding);
  }
}
