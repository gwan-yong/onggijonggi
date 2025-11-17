import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/screen/sing_up_screen.dart';
import '../controller/login_controller.dart';
import '../controller/sing_up_controller.dart';
import 'login_screen.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    Get.put(SingUpController());
    Get.put(LoginController());
    return Scaffold(
      backgroundColor: Colors.white, // 전체 배경색
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 로고 이미지
              Container(
                  height: 200,
                  width: 200,
                  child: Image.asset("assets/image/logo.png"),
              ),
              const SizedBox(height: 10),
              // 앱 이름
              const Text(
                "옹기종기",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontFamily: "ganwontenten",
                  fontWeight: FontWeight.w700,
                  fontSize: 30,
                ),
              ),
              const SizedBox(height: 8),

              // 설명
              const Text(
                "나혼자 사는 일상이 덜 외롭도록\n쉐어하우스 옹기종기",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "freesentation",
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 40),

              // 가입하기 버튼
              SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF53C228), // 브랜드 컬러
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    SingUpController.to.nextStep();
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SingUpScreen()),
                    );
                  },
                  child: const Text(
                    "가입하기",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "이미 계정이 있으신가요?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "freesentation",
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      LoginController.to.nextStep();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      foregroundColor: Color(0xFF53C228), // 텍스트 색상
                    ),
                    child: Text("로그인"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
