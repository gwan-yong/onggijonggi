import 'package:flutter/material.dart';

import 'app_colors.dart';


class AppButtons {
  static ElevatedButton primary({
    required VoidCallback onPressed,
    required Widget? child,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor, // 브랜드 컬러
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
      onPressed: onPressed,
      child: child,
    );
  }

  static ElevatedButton back({required VoidCallback onPressed}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.whiteButtonColor,
        shape: CircleBorder(),
        padding: EdgeInsets.zero, //아이콘 중심 전환
        tapTargetSize: MaterialTapTargetSize.shrinkWrap
      ),
      onPressed: onPressed,
      child: Icon(Icons.arrow_back_ios_new),
    );
  }

  static Row prevNextButtonSet({
    required VoidCallback prevOnPressed,
    required VoidCallback NextOnPressed,
    required Widget? NextChild,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        AppButtons.back(onPressed: prevOnPressed),
        Expanded(
          child: AppButtons.primary(onPressed: NextOnPressed, child: NextChild),
        ),
        const SizedBox(width: 10,)
      ],
    );
  }
}


