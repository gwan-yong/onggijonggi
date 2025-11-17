import 'package:get/get.dart';

class SharedItemColorController extends GetxController {
  static SharedItemColorController get to => Get.find();

  RxInt selectedColor = 0.obs;

  void selectIcon (int color) {
    selectedColor.value = color;
    print("selectedColor.value : ${selectedColor.value}");
  }
}