import 'package:flutter/material.dart';

import '../../controller/sing_up_controller.dart';
import '../../theme/app_colors.dart';

class PasswordConfirmWidget extends StatefulWidget {
  const PasswordConfirmWidget({super.key});

  @override
  State<PasswordConfirmWidget> createState() => _PasswordConfirmWidgetState();

}

class _PasswordConfirmWidgetState extends State<PasswordConfirmWidget> {
  bool obscure = true;



  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "사용할 비밀번호를 다시 한번 더 입력 해주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        Stack(
          alignment: Alignment.center,
          children: [
            TextField(
              controller: SingUpController.to.passwordController,
              obscureText: obscure,
              textAlign: TextAlign.center,
              showCursor: false,
              onChanged: (value){
                if(value.isNotEmpty){
                  SingUpController.to.enableButton();
                } else {
                  SingUpController.to.disableButton();
                }
              },
              decoration: InputDecoration(
                hintText: "비밀번호",
                hintStyle: TextStyle(color: AppColors.textGreyColor),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              ),
            ),
            Positioned(
              right: 0,
              child: IconButton(
                icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() {
                    obscure = !obscure;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}