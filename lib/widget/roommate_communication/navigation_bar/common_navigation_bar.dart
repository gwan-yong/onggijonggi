import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/navigator_bar_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';

import 'navigation_bar_tap_button.dart';


class CommonNavigationBar extends StatelessWidget {
  CommonNavigationBar({super.key});

  final NavigationBarContoller controller = Get.put(NavigationBarContoller());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: 180,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(32),
        border: BoxBorder.all(
          width: 1,
          color: AppColors.disableColor
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: NavigationBarTabButton(
              tabType: navigationBar.home,
              svgAssetPath: "assets/image/home-tap.svg",
              label: "홈",
              onTap: () => controller.onTapHome(),
            ),
          ),
          Expanded(
            child: NavigationBarTabButton(
              tabType: navigationBar.message,
              svgAssetPath: "assets/image/send.svg",
              label: "메세지",
              onTap: () => controller.onTapMessage(),
            ),
          ),
        ],
      ),
    );
  }
}
