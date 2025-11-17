import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/shared_itme_color_contorller.dart';

class SharedItemColorSelector extends StatelessWidget {
  SharedItemColorSelector({super.key});

  final SharedItemColorController controller = Get.put(SharedItemColorController());

  final List<int> colorList = [
    0xffFD8B8C,
    0xffFFC0CB,
    0xffFFA07A,
    0xffFFDAB9,
    0xffFFECEF,
    0xffFFD380,
    0xffFFFACD,
    0xffFFE4B5,
    0xffF0E68C,
    0xffFFED5D,
    0xff98FB98,
    0xffAFEEEE,
    0xffC1E1C1,
    0xffB7E454,
    0xffADD8E6,
    0xffB0E0E6,
    0xffCCCCFF,
    0xffE6E6FA,
    0xff87ECFA,
    0xffFAEBD7,
    0xffF0F8FF,
    0xffFDF5E6,
    0xffFAF0E6,
    0xffDCDCDC,
  ];

  @override
  Widget build(BuildContext context) {
    final itemWidth = MediaQuery.of(context).size.width / 7; // 6개씩

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          "품목 색상",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 10),

        /// 아이콘 그리드 (5열 고정)
        Wrap(
          spacing: 0,
          runSpacing: 12,
          children: colorList.map((color) {
            return SizedBox(
              width: itemWidth,
              height: itemWidth,
              child: GestureDetector(
                onTap: () => controller.selectedColor(color),
                child: Obx(() {
                  final bool isSelected =
                      controller.selectedColor.value == color;

                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Color(color)//AppColors.primaryColor.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Color(color),
                      ),

                    )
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