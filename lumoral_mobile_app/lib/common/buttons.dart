import 'package:flutter/material.dart';

import 'app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final double fontSize;
  final double titleVerticalPadding;
  final double titleHorizontalPadding;
  final bool isLoading;

  const PrimaryButton(this.title, this.onTap, this.fontSize, this.titleVerticalPadding, this.titleHorizontalPadding,
      {super.key, this.isLoading = false});

  factory PrimaryButton.large(String title, VoidCallback? onTap, {bool? isLoading}) {
    return PrimaryButton(
      title,
      onTap,
      20,
      22,
      40,
      isLoading: isLoading ?? false,
    );
  }

  factory PrimaryButton.small(String title, VoidCallback? onTap, {bool? isLoading}) {
    return PrimaryButton(
      title,
      onTap,
      16,
      18,
      32,
      isLoading: isLoading ?? false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ButtonStyle(
            minimumSize: WidgetStateProperty.all<Size?>(Size.zero),
            padding: WidgetStateProperty.all<EdgeInsets>(EdgeInsets.zero),
            shadowColor: WidgetStateProperty.all<Color>(Colors.transparent),
            backgroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.disabled) ? AppColors.gray6 : AppColors.lightPurple),
            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(34))))),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: titleHorizontalPadding, vertical: titleVerticalPadding),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: isLoading ? 1 : 0,
                child: const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),
              ),
              Opacity(
                opacity: !isLoading ? 1 : 0,
                child: Text(
                  title,
                  style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, color: Colors.white),
                ),
              )
            ],
          ),
        ));
  }
}

class SecondaryButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final double fontSize;
  final double titleVerticalPadding;
  final double titleHorizontalPadding;
  final bool isLoading;

  const SecondaryButton(this.title, this.onTap, this.fontSize, this.titleVerticalPadding, this.titleHorizontalPadding,
      {super.key, this.isLoading = false});

  factory SecondaryButton.large(String title, VoidCallback onTap, {bool? isLoading}) {
    return SecondaryButton(title, onTap, 20, 22, 40, isLoading: isLoading ?? false);
  }

  factory SecondaryButton.small(String title, VoidCallback onTap, {bool? isLoading}) {
    return SecondaryButton(title, onTap, 16, 18, 32, isLoading: isLoading ?? false);
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        onPressed: isLoading ? null : onTap,
        style: ButtonStyle(
            minimumSize: WidgetStateProperty.all<Size?>(Size.zero),
            padding: WidgetStateProperty.all<EdgeInsets>(EdgeInsets.zero),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shadowColor: WidgetStateProperty.all<Color>(Colors.transparent),
            backgroundColor: WidgetStateProperty.all<Color>(Colors.white),
            side: const WidgetStatePropertyAll(BorderSide(width: 2.0, color: Colors.black)),
            shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(34))))),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: titleHorizontalPadding, vertical: titleVerticalPadding),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: isLoading ? 1 : 0,
                child: const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.black,
                    strokeWidth: 3,
                  ),
                ),
              ),
              Opacity(
                opacity: !isLoading ? 1 : 0,
                child:
                    Text(title, style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, color: Colors.black)),
              )
            ],
          ),
        ));
  }
}
