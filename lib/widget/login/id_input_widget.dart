import 'package:flutter/material.dart';

import '../../controller/login_controller.dart';
import '../../theme/app_colors.dart';


class LoginIdInputWidget extends StatefulWidget {
  const LoginIdInputWidget({super.key});

  @override
  State<LoginIdInputWidget> createState() => _LoginIdInputWidgetState();

}

class _LoginIdInputWidgetState extends State<LoginIdInputWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "아이디를 입력 해주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: LoginController.to.idController,
          textAlign: TextAlign.center,
          showCursor: false,
          onChanged: (value){
            if(value.isNotEmpty) {
              LoginController.to.enableButton();
            }else{
              LoginController.to.disableButton();
            }
          },
          decoration: InputDecoration(
            hintText: "id",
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