import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/screen/add_house_screen.dart';
import 'package:onggijongi/screen/search_house_screen.dart';
import 'package:onggijongi/screen/welcome_screen.dart';

import '../controller/sing_up_controller.dart';
import '../theme/app_colors.dart';
import '../widget/custom_button/previous_next_button_set.dart';
import '../widget/sing_up/birth_input_widget.dart';
import '../widget/sing_up/gender_select_widget.dart';
import '../widget/sing_up/id_input_widget.dart';
import '../widget/sing_up/name_input_widget.dart';
import '../widget/sing_up/password_confirm_widget.dart';
import '../widget/sing_up/password_input_widget.dart';
import '../widget/sing_up/phone_input_widget.dart';
import '../widget/sing_up/profile_photo_widget.dart';
import '../widget/sing_up/role_select_widget.dart';

class SingUpScreen extends StatefulWidget {
  const SingUpScreen({super.key});

  @override
  State<SingUpScreen> createState() => _SingUpScreen();
}

class _SingUpScreen extends State<SingUpScreen> {

  @override
  void initState() {
    super.initState();
    Get.put(SingUpController());
  }

  /*@override
  void dispose() {
    SingUpController.to.nameController.dispose();
    SingUpController.to.phoneController.dispose();
    SingUpController.to.birthController.dispose();
    SingUpController.to.idController.dispose();
    SingUpController.to.passwordController.dispose();
    super.dispose();
  }*/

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
                  value: SingUpController.to.indicatorValue.value,
                  color: AppColors.primaryColor,
                  backgroundColor: AppColors.disableColor,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 40,),
            Obx(() =>
                IndexedStack(
                  index: max(0, SingUpController.to.page.value),
                  children: [
                    NameInputWidget(),
                    GenderSelectWidget(),
                    PhoneInputWidget(),
                    BirthInputWidget(),
                    SingUpIdInputWidget(),
                    SingUpPasswordInputWidget(),
                    PasswordConfirmWidget(),
                    RoleSelectWidget(),
                    ProfilePhotoWidget(),
                  ],
                ),
            ),
            const Spacer(),
            Obx(
              () => PreviousNextButtonSet(
                previousOnPressed: () {
                  if(SingUpController.to.page.value == 0){
                    Navigator.of(context).pop();
                  }
                  SingUpController.to.previousStep();
                },
                nextOnPressed: () {
                  if(SingUpController.to.page.value < 9){
                    SingUpController.to.nextStep();
                  }
                  if(SingUpController.to.page.value == 9){
                    SingUpController.to.memberInfoPrint();
                    SingUpController.to.addUser();
                    if(SingUpController.to.role.value=='host'){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AddHouseScreen()),
                      );
                    }else{
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SearchHouseScreen()),
                      );
                    }
                    SingUpController.to.stepRest();
                  }
                },
                isButtonEnabled: SingUpController.to.isButtonEnable.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
