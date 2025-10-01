import 'package:flutter/material.dart';

import '../../controller/sing_up_controller.dart';
import '../../theme/app_colors.dart';


class SingUpIdInputWidget extends StatefulWidget {
  const SingUpIdInputWidget({super.key});

  @override
  State<SingUpIdInputWidget> createState() => _SingUpIdInputWidgetState();

}

class _SingUpIdInputWidgetState extends State<SingUpIdInputWidget> {


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "사용할 아이디를 입력 해주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: SingUpController.to.idController,
          textAlign: TextAlign.center,
          showCursor: false,
          onChanged: (value){
            if(value.isNotEmpty) {
              SingUpController.to.enableButton();
            }else{
              SingUpController.to.disableButton();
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