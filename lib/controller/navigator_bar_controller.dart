import 'package:get/get.dart';
import 'package:planary_frontend/enums/navication_bar.dart';


class NavigationBarContoller extends GetxController {
  static NavigationBarContoller get to => Get.find();

  var currentTab = navigationBar.today.obs;

  Rx<bool> isOverlayVisible = false.obs;
  Rx<bool> isRecordVisible = false.obs;

  void onTapToday() {
    currentTab.value = navigationBar.today;
  }
  void onTapCalendar() {
    currentTab.value = navigationBar.calendar;
  }

  void toggleActivityRecord() {
    if (isRecordVisible.value) {
      hideBlurOverlay();
      print('기록버튼 눌림 (닫기)');
    } else {
      showBlurOverlay();
      print('기록버튼 눌림 (열기)');
    }
    isRecordVisible.toggle();
  }

  void showBlurOverlay () {
    isOverlayVisible.value = true;
    print('화면 블러 켜짐');
  }

  void hideBlurOverlay() {
    isOverlayVisible.value = false;
    print('화면 블러 꺼짐');
  }



}