import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/modal_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';
import 'package:onggijongi/widget/roommate_communication/home/modal/member_selector.dart';
import 'package:onggijongi/widget/roommate_communication/home/modal/modal_item_name_input.dart';
import 'package:onggijongi/widget/roommate_communication/home/modal/shared_item_color_selector.dart';

import 'icon_selector_widget.dart';

class ModalWidget extends StatelessWidget {
  ModalWidget({super.key});

  final ModalContoller controller = Get.put(ModalContoller());
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    // ⭐ 키보드 변화 감지 후 스크롤 이동
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (MediaQuery.of(context).viewInsets.bottom > 0) {
        // 키보드가 올라온 상태
        Future.delayed(const Duration(milliseconds: 150), () {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
          );
        });
      }
    });

    return Obx(
      () => Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: controller.isModalVisible.value
                      ? Container(
                          key: const ValueKey("visible"),
                          height: MediaQuery.of(context).size.height * 0.75,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32),
                            ),
                            color: AppColors.whiteColor,
                          ),
                          child: Column(
                            children: [
                              // ---- 헤더 영역 ----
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
                                        ),
                                      ),
                                    ),
                                    Text(
                                      controller.selectedTab.value ==
                                              modalType.addDutyItem
                                          ? "당번 항목 추가"
                                          : "공용 품목 추가",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.displayLarge,
                                    ),
                                    GestureDetector(
                                      onTap: () async {
                                        await controller.addDutyContent();
                                        controller.hideModal();             // 모달 자동 닫기 (선택)
                                        controller.modalNameTextController.clear(); // 입력값 초기화 (선택)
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
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // ---- 내용 스크롤 영역 ----
                              Expanded(
                                child: SingleChildScrollView(
                                  controller: scrollController,
                                  /*keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,*/

                                  // 키보드 높이만큼 패딩 추가
                                  padding: EdgeInsets.only(
                                    bottom: MediaQuery.of(
                                      context,
                                    ).viewInsets.bottom,
                                  ),

                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 10),
                                      Center(child: IconSelectorWidget()),
                                      ModalItemNameInput(),
                                      if (controller.selectedTab.value ==
                                          modalType.addSharedItem)
                                        Center(
                                          child: SharedItemColorSelector(),
                                        ),
                                      if (controller.selectedTab.value ==
                                          modalType.addDutyItem)
                                        Center(
                                          child:Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 30.0),
                                            child: MemberSelector(),
                                          ),
                                        ),
                                      const SizedBox(height: 20),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox(key: ValueKey("hidden")),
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
