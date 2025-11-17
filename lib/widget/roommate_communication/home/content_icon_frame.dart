import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../theme/app_colors.dart';

class ContentIconFrame extends StatelessWidget {
  const ContentIconFrame({
    super.key,
    required this.iconUrl,
    required this.contentName,
    this.borderOn,
  });

  final String iconUrl;
  final String contentName;
  final bool? borderOn;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: GestureDetector(
        onTap: () {
          print("${contentName} 터치됨");
        }, // 이 위젯이 선택됐을 때 호출
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.whiteColor,
                  border: Border.all(
                      width: 2,
                      color: borderOn == true
                          ? AppColors.secondaryColor
                          : AppColors.whiteColor),
                ),
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(iconUrl, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                contentName,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  color: AppColors.blackColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}