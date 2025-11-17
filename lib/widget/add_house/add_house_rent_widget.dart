import 'package:flutter/material.dart';

import '../../controller/add_house_controller.dart';
import '../../theme/app_colors.dart';

class AddHomeRentWidget extends StatefulWidget {
  const AddHomeRentWidget({super.key});

  State<AddHomeRentWidget> createState() => _AddHomeRentWidgetState();
}

class _AddHomeRentWidgetState extends State<AddHomeRentWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "월세 정보를 입력해주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: AddHouseController.to.monthlyRentController,
          textAlign: TextAlign.center,
          showCursor: false,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            if (value.isNotEmpty) {
              AddHouseController.to.enableButton();
            } else {
              AddHouseController.to.disableButton();
            }
          },
          decoration: InputDecoration(
            hintText: "월세",
            hintStyle: TextStyle(color: AppColors.textGreyColor),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
        TextField(
          controller: AddHouseController.to.depositController,
          textAlign: TextAlign.center,
          showCursor: false,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            if (value.isNotEmpty) {
              AddHouseController.to.enableButton();
            } else {
              AddHouseController.to.disableButton();
            }
          },
          decoration: InputDecoration(
            hintText: "보증금",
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
