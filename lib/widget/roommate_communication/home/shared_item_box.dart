import 'package:flutter/material.dart';
import 'package:onggijongi/widget/roommate_communication/home/content_icon_frame.dart';

import '../../../theme/app_colors.dart';

class SharedItemBox extends StatelessWidget {
  const SharedItemBox({
    super.key,
    required this.color,
    required this.iconUrl,
    required this.itemName,
  });

  final Color color;
  final String iconUrl;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 185,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          ContentIconFrame(iconUrl: iconUrl, contentName: itemName),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () {},
              child: Container(
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Center(
                  child: Text(
                    "사용",
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
