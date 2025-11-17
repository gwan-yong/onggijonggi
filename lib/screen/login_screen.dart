import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/screen/login_result_screen.dart';
import 'package:onggijongi/screen/roommate_communication_screen.dart';
import 'package:onggijongi/screen/welcome_screen.dart';

import '../controller/login_controller.dart';
import '../theme/app_colors.dart';
import '../widget/custom_button/previous_next_button_set.dart';
import '../widget/login/id_input_widget.dart';
import '../widget/login/password_input_wdget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    Get.put(LoginController());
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
            const SizedBox(height: 40),
            Obx(
              () => IndexedStack(
                index: max(0, LoginController.to.page.value),
                children: [LoginIdInputWidget(), LoginPasswordInputWidget()],
              ),
            ),
            const Spacer(),
            Obx(
              () => PreviousNextButtonSet(
                previousOnPressed: () {
                  if (LoginController.to.page.value == 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => WelcomeScreen()),
                    );
                  }
                  LoginController.to.previousStep();
                },
                nextOnPressed: () {
                  if (LoginController.to.page.value < 2) {
                    LoginController.to.nextStep();
                  }
                  if (LoginController.to.page.value == 2) {
                    LoginController.to.stepRest();
                    LoginController.to
                        .userValid(
                          LoginController.to.idController.text,
                          LoginController.to.passwordController.text,
                        )
                        .then((exist) {
                          if (exist) {
                            LoginController.to.loginResult.value = true;
                            print('로그인 성공');
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    RoommateCommunicationScreen(),
                              ),
                            );
                          } else {
                            LoginController.to.loginResult.value = false;
                            print('로그인 실패');
                            print('${LoginController.to.idController.text}');
                            print('${LoginController.to.passwordController.text}');
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginReultScreen(),
                              ),
                            );
                          }
                        });

                  }
                },
                isButtonEnabled: LoginController.to.isButtonEnable.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
