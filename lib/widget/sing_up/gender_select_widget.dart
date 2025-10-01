import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/sing_up_controller.dart';
import '../../theme/app_colors.dart';

class GenderSelectWidget extends StatefulWidget {
  const GenderSelectWidget({super.key});

  @override
  State<GenderSelectWidget> createState() => _GenderSelectWidgetState();
}

class _GenderSelectWidgetState extends State<GenderSelectWidget> {

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "성별을 알려주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        Obx(
          () => GestureDetector(
            onTap: () {
              SingUpController.to.genderSelect("male");
              SingUpController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: SingUpController.to.gender.value == "male"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: SingUpController.to.gender.value == "male"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("남성 ♂", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
        Obx(
          () => GestureDetector(
            onTap: () {
              SingUpController.to.genderSelect("female");
              SingUpController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: SingUpController.to.gender.value == "female"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: SingUpController.to.gender.value == "female"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: const Center(
                child: Text("여성 ♀", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ),

        // 성별 선택 버튼 (여성)
      ],
    );
  }
}
