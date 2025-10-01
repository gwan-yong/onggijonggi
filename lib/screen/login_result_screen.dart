import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/screen/welcome_screen.dart';

import '../controller/login_controller.dart';
import '../theme/app_colors.dart';


class LoginReultScreen extends StatefulWidget {
  const LoginReultScreen({super.key});

  @override
  State<LoginReultScreen> createState() => _LoginReultScreenState();
}

class _LoginReultScreenState extends State<LoginReultScreen> {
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
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 300),
            SizedBox(
              width: double.infinity,
              child: Center(
                child: Obx(
                  () => Text(
                    LoginController.to.loginResult.value ? '로그인 성공!' : '로그인 실패',
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WelcomeScreen()),
                );
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                foregroundColor: Color(0xFF53C228), // 텍스트 색상
              ),
              child: Text("초기 화면으로 돌아가기"),
            ),
          ],
        ),
      ),
    );
  }
}
