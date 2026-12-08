import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';

AppBar lumoralAppBar({Widget? leadingWidget, List<Widget>? actions, bool isDarkAppBar = false}) {
  return AppBar(
    leading: leadingWidget,
    actions: actions,
    surfaceTintColor: isDarkAppBar ? AppColors.purple : Colors.white,
    iconTheme: IconThemeData(
      color: isDarkAppBar ? Colors.white : Colors.black,
    ),
    centerTitle: true,
    title: SvgPicture.asset(isDarkAppBar ? "assets/images/lumoral_logo_white.svg" : "assets/images/lumoral_logo.svg"),
    shadowColor: Colors.transparent,
    backgroundColor: isDarkAppBar ? AppColors.purple : Colors.white,
  );
}

SliverAppBar lumoralSilverAppBar(String title, {Widget? trailingWidget, String? trailingTitle}) {
  return SliverAppBar(
    automaticallyImplyLeading: false,
    shadowColor: Colors.grey.shade200.withAlpha(50),
    pinned: true,
    stretch: true,
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    collapsedHeight: 70.0,
    flexibleSpace: FlexibleSpaceBar(
      titlePadding:
          EdgeInsets.only(bottom: 22, left: 22, right: trailingTitle == null && trailingWidget == null ? 22 : 0),
      centerTitle: false,
      title: Row(
        children: [
          Expanded(
            child: AutoSizeText(title,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w700, fontSize: 38)),
          ),
          if (trailingWidget != null) trailingWidget,
          if (trailingTitle != null)
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Text(trailingTitle,
                  textAlign: TextAlign.right, style: TextStyle(color: AppColors.gray3, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    ),
  );
}
