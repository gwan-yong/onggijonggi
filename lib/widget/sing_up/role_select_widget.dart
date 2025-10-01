import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/sing_up_controller.dart';
import '../../theme/app_colors.dart';

class RoleSelectWidget extends StatefulWidget {
  const RoleSelectWidget({super.key});

  @override
  State<RoleSelectWidget> createState() => _RoleSelectWidgetState();
}

class _RoleSelectWidgetState extends State<RoleSelectWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "사용 하실 기능이 무엇인가요?",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        Obx(
          () => GestureDetector(
            onTap: () {
              SingUpController.to.roleSelect('host');
              SingUpController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: SingUpController.to.role.value == "host"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: SingUpController.to.role.value == "host"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  "호스트",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
        Obx(
          () => GestureDetector(
            onTap: () {
              SingUpController.to.roleSelect('gest');
              SingUpController.to.enableButton();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: SingUpController.to.role.value == "gest"
                    ? AppColors.primaryColor
                    : AppColors.disableColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: SingUpController.to.role.value == "gest"
                      ? AppColors.primaryColor
                      : AppColors.disableColor,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  "게스트",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
