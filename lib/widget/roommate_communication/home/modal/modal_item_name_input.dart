import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/modal_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';
import 'package:onggijongi/widget/roommate_communication/home/modal/modal_widget.dart';

class ModalItemNameInput extends StatelessWidget {
  ModalItemNameInput({super.key});

  static ModalContoller controller = Get.put(ModalContoller());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(controller.selectedTab.value == modalType.addDutyItem? "당번 이름":"품목 이름", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: TextField(
              controller: controller.modalNameTextController,
              textAlign: TextAlign.start,
              showCursor: true,
              decoration: InputDecoration(
                hintText: controller.selectedTab.value == modalType.addDutyItem
                    ? "당번 이름"
                    : "품목 이름",
                hintStyle: TextStyle(color: AppColors.textGreyColor),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
