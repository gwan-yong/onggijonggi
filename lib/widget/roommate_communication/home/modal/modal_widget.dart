import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/modal_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';

import 'icon_selector_widget.dart';

class ModalWidget extends StatelessWidget {
  ModalWidget({super.key});

  final ModalContoller controller = Get.put(ModalContoller());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.3),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                  child: controller.isModalVisible.value
                      ? Container(
                          key: const ValueKey("textVisible"),
                          height: 780,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32),
                            ),
                            color: AppColors.whiteColor,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    GestureDetector(
                                      onTap: controller.hideModal,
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
                                        padding: const EdgeInsets.all(10),
                                        child: SvgPicture.asset(
                                          "assets/image/close.svg",
                                          fit: BoxFit.contain,
                                          colorFilter: ColorFilter.mode(
                                            AppColors.primaryColor,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      controller.selectedTab.value ==
                                              modalType.addSharedItem
                                          ? "당번 항목 추가"
                                          : "공용 품목 추가",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.displayLarge,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        print("확인 버튼 클릭");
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
                                        padding: const EdgeInsets.all(10),
                                        child: SvgPicture.asset(
                                          "assets/image/ok.svg",
                                          fit: BoxFit.contain,
                                          colorFilter: ColorFilter.mode(
                                            AppColors.primaryColor,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Center(child: IconSelectorWidget()),
                            ],
                          ),
                        )
                      : const SizedBox(key: ValueKey("textHidden")),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum modalType { addDutyItem, addSharedItem }
