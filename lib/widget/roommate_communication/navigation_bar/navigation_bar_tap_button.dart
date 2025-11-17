import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/navigator_bar_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';


class NavigationBarTabButton extends StatelessWidget {
  final navigationBar tabType; // 어떤 탭인지 구분용
  final String svgAssetPath; // 아이콘 경로
  final String label; // 탭 이름
  final VoidCallback onTap; // 탭 클릭 시 동작

  NavigationBarTabButton({
    super.key,
    required this.tabType,
    required this.svgAssetPath,
    required this.label,
    required this.onTap,
  });

  final NavigationBarContoller controller = Get.put(NavigationBarContoller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Obx(
              () {
            final bool isSelected = controller.currentTab.value == tabType;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.fastOutSlowIn,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryColor
                    : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 1, horizontal: 1),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      svgAssetPath,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        AppColors.blackColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    Text(
                      label,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

enum navigationBar { home, message}