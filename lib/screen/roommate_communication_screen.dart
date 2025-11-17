import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/modal_controller.dart';
import 'package:onggijongi/widget/roommate_communication/home/main_home_widget.dart';
import 'package:onggijongi/widget/roommate_communication/home/modal/modal_widget.dart';
import 'package:onggijongi/widget/roommate_communication/navigation_bar/common_navigation_bar.dart';
import '../theme/app_colors.dart';
import '../widget/roommate_communication/home/modal/blur_overlay.dart';

class RoommateCommunicationScreen extends StatelessWidget {
  RoommateCommunicationScreen({super.key});

  final ModalContoller controller = Get.put(ModalContoller());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.backGroundColor,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 54,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 50,
                          height: 50,
                          child: Image.asset("assets/image/logo.png"),
                        ),
                      ),
                      Text(
                        "홈",
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          color: AppColors.blackColor,
                        ),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          print("채팅 아이콘 클릭");
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.whiteColor,
                            border: Border.all(
                              color: AppColors.disableColor,
                              width: 1,
                            ),
                          ),
                          padding: const EdgeInsets.all(
                             10
                          ),
                          child: SvgPicture.asset(
                            "assets/image/icon-setting.svg",
                            fit: BoxFit.contain,
                            colorFilter: ColorFilter.mode(
                              AppColors.blackColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  MainHomeWidget(),
                ],
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 0,
            child: SafeArea(
                top: false,
                child: CommonNavigationBar()),
          ),
          Obx(
                () => BlurOverlay(
              isVisible: controller.isOverlayVisible.value,
              blurSigmaX: 8,
              blurSigmaY: 8,
              overlayColor: Colors.black.withOpacity(0.2),
            ),
          ),
          ModalWidget(),
        ],
      ),
    );
  }
}
