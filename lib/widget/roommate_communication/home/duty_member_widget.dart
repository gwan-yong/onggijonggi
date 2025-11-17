import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import '../../theme/app_colors.dart';
import 'profile_picture_frame.dart';

class DutyMemberWidget extends StatelessWidget {
  const DutyMemberWidget({super.key, required this.img, required this.name});

  final String img;
  final String name;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 50),
              Container(
                height: 75,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.secondaryColor,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge!.copyWith(color: AppColors.blackColor,fontWeight: FontWeight.w700),
                ),
                Container(
                  width: 77,
                  height: 77,
                  child: ProfilePictureFrame(imageUrl: img),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
