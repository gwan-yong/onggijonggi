import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/add_house_controller.dart';

import '../../theme/app_colors.dart';

class MaintenanceFeeWidget extends StatefulWidget {
  const MaintenanceFeeWidget({super.key});

  State<MaintenanceFeeWidget> createState() => _MaintenanceFeeWidgetState();
}

class _MaintenanceFeeWidgetState extends State<MaintenanceFeeWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "관리비 금액을 입력해주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        Obx(
              () => GestureDetector(
            onTap: () {
              AddHouseController.to.maintenanceFeeSelect("관리비 없음");
              AddHouseController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AddHouseController.to.maintenanceFee.value == "관리비 없음"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AddHouseController.to.maintenanceFee.value == "관리비 없음"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("관리비 없음", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(
              () => GestureDetector(
            onTap: () {
              AddHouseController.to.maintenanceFeeSelect("1/n 분납");
              AddHouseController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AddHouseController.to.maintenanceFee.value == "1/n 분납"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AddHouseController.to.maintenanceFee.value == "1/n 분납"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("1/n 분납", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(
              () => GestureDetector(
            onTap: () {
              AddHouseController.to.maintenanceFeeSelect("5만원 이하");
              AddHouseController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AddHouseController.to.maintenanceFee.value == "5만원 이하"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AddHouseController.to.maintenanceFee.value == "5만원 이하"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("5만원 이하", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(
              () => GestureDetector(
            onTap: () {
              AddHouseController.to.maintenanceFeeSelect("10만원 이하");
              AddHouseController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AddHouseController.to.maintenanceFee.value == "10만원 이하"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AddHouseController.to.maintenanceFee.value == "10만원 이하"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("10만원 이하", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Obx(
              () => GestureDetector(
            onTap: () {
              AddHouseController.to.maintenanceFeeSelect("10만원 이상");
              AddHouseController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AddHouseController.to.maintenanceFee.value == "10만원 이상"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AddHouseController.to.maintenanceFee.value == "10만원 이상"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("10만원 이상", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),

      ],
    );
  }
}
