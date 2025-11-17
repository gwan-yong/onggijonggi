import 'package:flutter/material.dart';
import 'package:onggijongi/widget/roommate_communication/home/content_icon_frame.dart';
import '../../../theme/app_colors.dart';
import 'profile_picture_frame.dart';

/*class DutyMemberWidget extends StatelessWidget {
  const DutyMemberWidget({super.key, required this.img, required this.name});

  final String img;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10,),
        SizedBox(
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  Container(
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.secondaryColor,
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            name,
                            style: Theme.of(context).textTheme.labelLarge!.copyWith(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Container(
                            width: 77,
                            height: 77,
                            child: ProfilePictureFrame(imageUrl: img),
                          ),
                        ],
                      ),
                      ContentIconFrame(iconUrl: "assets/icons/clean.svg", contentName: "거실 청소", borderOn: true,),
                      ContentIconFrame(iconUrl: "assets/icons/refrigerator.svg", contentName: "냉장고 청소", borderOn: true,),
                      ContentIconFrame(iconUrl: "assets/icons/plant.svg", contentName: "화분", borderOn: true,),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}*/
class DutyMemberWidget extends StatelessWidget {
  const DutyMemberWidget({
    super.key,
    required this.img,
    required this.name,
    this.contents = const [],
  });

  final String img;
  final String name;

  // 🔹 ContentIconFrame 정보를 담은 리스트
  final List<Map<String, dynamic>> contents;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        SizedBox(
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  Container(
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.secondaryColor,
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            name,
                            style: Theme.of(context).textTheme.labelLarge!.copyWith(
                              color: AppColors.blackColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(
                            width: 77,
                            height: 77,
                            child: ProfilePictureFrame(imageUrl: img),
                          ),
                        ],
                      ),

                      // 🔹 리스트를 이용하여 ContentIconFrame 생성
                      ...contents.map(
                            (content) => ContentIconFrame(
                          iconUrl: content['iconUrl'],
                          contentName: content['contentName'],
                          borderOn: content['borderOn'] ?? true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}