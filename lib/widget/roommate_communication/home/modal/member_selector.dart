import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/modal_controller.dart';

import '../../../../theme/app_colors.dart';
import '../profile_picture_frame.dart';

class MemberSelector extends StatelessWidget {
  MemberSelector({super.key});

  final ModalContoller controller = Get.put(ModalContoller());

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("당번 멤버", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 10),
        Obx(() {
          final members = controller.dutyMembers;
          final selectedId = controller.selectedMemberId.value;

          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: members.map((member) {
              final isSelected = member['id'] == selectedId;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: GestureDetector(
                  onTap: () {
                    controller.selectedMemberId.value = member['id'];
                    print("선택된 멤버 id :  ${member['id']}");
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        member['name'],
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          color: isSelected
                              ? AppColors.primaryColor
                              : AppColors.blackColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 77,
                        height: 77,
                        padding: isSelected ? const EdgeInsets.all(2) : EdgeInsets.zero,
                        decoration: BoxDecoration(
                          border: isSelected
                              ? Border.all(color: AppColors.primaryColor, width: 2)
                              : null,
                          borderRadius: BorderRadius.circular(77),
                        ),
                        child: ProfilePictureFrame(
                          imageUrl: member['img'],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }
}