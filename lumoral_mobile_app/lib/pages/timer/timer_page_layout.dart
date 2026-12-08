import 'package:flutter/material.dart';

class TimerPageLayout extends StatelessWidget {
  final BottomAppBar bottomAppBar;
  final Color? backgroundColor;
  final Color? opacityColor;
  final Widget? header;
  final Widget? body;
  final Widget? lottie;
  final int? bodyFlex;

  const TimerPageLayout(
      {this.header,
      this.body,
      this.bodyFlex,
      this.backgroundColor,
      this.opacityColor,
      this.lottie,
      required this.bottomAppBar,
      super.key});

  @override
  Widget build(BuildContext context) {
    // making the content as readable as possible for small phones.
    final flex = MediaQuery.sizeOf(context).height < 750 ? 14 : bodyFlex;
    return Scaffold(
      backgroundColor: backgroundColor ?? Colors.white,
      body: Stack(children: [
        if (lottie != null) lottie!,
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Flexible(
              flex: 1,
              child: SizedBox(
                height: 1,
                width: double.infinity,
              ),
            ),
            Flexible(
              flex: flex ?? 5,
              child: Column(
                children: [
                  if (header != null) ...[header!, const SizedBox(height: 20)],
                  Expanded(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height * 0.2),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 22),
                          child: body,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Opacity(
            opacity: 0.6,
            child: Container(
              color: opacityColor ?? Colors.white,
              height: 20,
            ),
          ),
        )
      ]),
      bottomNavigationBar: bottomAppBar,
    );
  }
}
