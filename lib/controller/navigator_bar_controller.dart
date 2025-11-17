import 'package:get/get.dart';
import 'package:onggijongi/widget/roommate_communication/navigation_bar/navigation_bar_tap_button.dart';


class NavigationBarContoller extends GetxController {
  static NavigationBarContoller get to => Get.find();

  var currentTab = navigationBar.home.obs;

  void onTapHome() {
    currentTab.value = navigationBar.home;
  }
  void onTapMessage() {
    currentTab.value = navigationBar.message;
  }


}