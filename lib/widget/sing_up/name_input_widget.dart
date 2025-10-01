import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/sing_up_controller.dart';
import '../../theme/app_colors.dart';

class NameInputWidget extends StatefulWidget {
  const NameInputWidget({super.key});

  @override
  State<NameInputWidget> createState() => _NameInputWidgetState();
}

class _NameInputWidgetState extends State<NameInputWidget> {



  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "반갑습니다!\n 성함을 알려주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: SingUpController.to.nameController,
          textAlign: TextAlign.center,
          showCursor: false,
          onChanged: (value) {
            if (value.isNotEmpty) {
              SingUpController.to.enableButton();
            } else {
              SingUpController.to.disableButton();
            }
          },
          decoration: InputDecoration(
            hintText: "이름",
            hintStyle: TextStyle(color: AppColors.textGreyColor),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
      ],
    );
  }
}
