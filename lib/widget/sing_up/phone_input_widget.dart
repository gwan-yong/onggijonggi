import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


import '../../controller/sing_up_controller.dart';
import '../../theme/app_colors.dart';

class PhoneInputWidget extends StatefulWidget {
  const PhoneInputWidget({super.key});

  @override
  State<PhoneInputWidget> createState() => _PhoneInputWidgetState();

}

class  _PhoneInputWidgetState extends State<PhoneInputWidget> {


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "전화번호를 입력 해주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: SingUpController.to.phoneController,
          textAlign: TextAlign.center,
          showCursor: false,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          onChanged: (value) {
            if (value.isNotEmpty) {
              SingUpController.to.enableButton();
            } else {
              SingUpController.to.disableButton();
            }
          },
          decoration: InputDecoration(
            hintText: "01012345678",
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