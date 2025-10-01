import 'package:flutter/material.dart';

import 'app_colors.dart';


/// 앱 테마 데이터
final ThemeData appThemeData = ThemeData(
  fontFamily: 'pretendard', //전체 글꼴
  textTheme: const TextTheme(
    // 찾아 사용하는 텍스트 테마 : Theme.of(context).textTheme. 하여 꺼내서 사용
    displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color:AppColors.blackColor),
    displayMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
    titleLarge: TextStyle(fontSize: 26,fontWeight: FontWeight.w600),
    bodyLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
    bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    bodySmall: TextStyle(fontSize : 14, fontWeight : FontWeight.w400),
    labelLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color:AppColors.whiteButtonColor),
    labelSmall: TextStyle(fontSize : 11, fontWeight : FontWeight.w400),
  ),
  elevatedButtonTheme : ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(32)
        ),
      ),
    ),
  ),

);