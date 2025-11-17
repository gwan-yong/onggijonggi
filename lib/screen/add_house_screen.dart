import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/add_house_controller.dart';
import 'package:onggijongi/screen/daum_post_search_screen.dart';
import 'package:onggijongi/screen/welcome_screen.dart';
import 'package:onggijongi/theme/app_colors.dart';
import 'package:onggijongi/widget/add_house/add_house_complete.dart';
import 'package:onggijongi/widget/add_house/add_house_rent_widget.dart';
import 'package:onggijongi/widget/add_house/address_search_widget.dart';
import 'package:onggijongi/widget/add_house/house_photo_upload_widget.dart';
import 'package:onggijongi/widget/add_house/maintenance_fee_widget.dart';
import 'package:onggijongi/widget/add_house/service_select_widget.dart';
import 'package:onggijongi/widget/custom_button/previous_next_button_set.dart';

import '../widget/add_house/house_description_widget .dart';

class AddHouseScreen extends StatefulWidget {
  const AddHouseScreen({super.key});

  @override
  State<AddHouseScreen> createState() => _AddHouseScreenState();
}

class _AddHouseScreenState extends State<AddHouseScreen> {
  @override
  void initState() {
    super.initState();
    Get.put(AddHouseController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 34,
          top: 54,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(
              () => Padding(
                padding: const EdgeInsets.all(25.0),
                child: LinearProgressIndicator(
                  value: AddHouseController.to.indicatorValue.value,
                  color: AppColors.primaryColor,
                  backgroundColor: AppColors.disableColor,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Obx(
              () => IndexedStack(
                index: max(0, AddHouseController.to.page.value),
                children: [
                  AddressSearchWidget(),
                  AddHomeRentWidget(),
                  MaintenanceFeeWidget(),
                  ServiceSelectWidget(),
                  HousePhotoUploadWidget(),
                  HouseDescriptionWidget(),
                  AddHouseCompleteWidget(),
                ],
              ),
            ),
            const Spacer(),
            Obx(
              () => PreviousNextButtonSet(
                previousOnPressed: () {
                  if (AddHouseController.to.page < 0) {
                    Navigator.pop(context);
                  }
                  AddHouseController.to.previousStep();
                },
                nextOnPressed: () {
                  if (AddHouseController.to.page.value < 7) {
                    AddHouseController.to.nextStep();
                  }
                  if (AddHouseController.to.page.value == 7) {
                    AddHouseController.to.houseInfoPrint();
                    AddHouseController.to.addHouse();
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => WelcomeScreen()),
                    );
                    AddHouseController.to.stepRest();
                  }
                },
                nextButtonText: '다음',
                isButtonEnabled: AddHouseController.to.isButtonEnable.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
