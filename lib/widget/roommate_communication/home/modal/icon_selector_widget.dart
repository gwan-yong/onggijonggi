import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/icon_selecter_controllor.dart';
import 'package:onggijongi/theme/app_colors.dart';

class IconSelectorWidget extends StatelessWidget {
  IconSelectorWidget({super.key});

  final IconSelectorController controller = Get.put(IconSelectorController());

  final List<String> iconList = [
    "assets/icons/chair.svg",
    "assets/icons/clean.svg",
    "assets/icons/couch.svg",
    "assets/icons/faucet_drip.svg",
    "assets/icons/fire.svg",
    "assets/icons/note.svg",
    "assets/icons/parking.svg",
    "assets/icons/plant.svg",
    "assets/icons/plate.svg",
    "assets/icons/plug.svg",
    "assets/icons/recycle.svg",
    "assets/icons/refrigerator.svg",
    "assets/icons/shower.svg",
    "assets/icons/shower_gel.svg",
    "assets/icons/toilet_paper.svg",
    "assets/icons/toothbrush.svg",
    "assets/icons/trash.svg",
    "assets/icons/tv.svg",
    "assets/icons/washer.svg",
  ];

  @override
  Widget build(BuildContext context) {
    final itemWidth = MediaQuery.of(context).size.width / 6; // 6개씩

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          "아이콘",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 10),

        /// 아이콘 그리드 (6열 고정)
        Wrap(
          spacing: 0,
          runSpacing: 12,
          children: iconList.map((icon) {
            return SizedBox(
              width: itemWidth,
              child: GestureDetector(
                onTap: () => controller.selectIcon(icon),
                child: Obx(() {
                  final bool isSelected =
                      controller.selectedIcon.value == icon;

                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryColor.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SvgPicture.asset(
                      icon,
                      width: 36,
                      height: 36,
                      colorFilter: ColorFilter.mode(
                        isSelected
                            ? AppColors.primaryColor
                            : AppColors.blackColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  );
                }),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}