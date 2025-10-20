import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:daum_postcode_search/data_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddHouseController extends GetxController {
  static AddHouseController get to => Get.find();

  final db = FirebaseFirestore.instance;

  final TextEditingController detailAddressController = TextEditingController();
  final TextEditingController monthlyRentController = TextEditingController();
  final TextEditingController depositController = TextEditingController();
  final TextEditingController houseDescriptionController = TextEditingController();


  RxDouble indicatorValue = 0.0.obs;
  RxBool isButtonEnable = false.obs;
  RxInt page = (-1).obs;
  RxString houseAddress = ''.obs;
  RxString maintenanceFee = ''.obs;
  final selectedServices = <int>{}.obs;

  final services = [
    {'label': '개별 에어컨', 'disabled': false},
    {'label': '단기 가능', 'disabled': false},
    {'label': '옷장', 'disabled': false},
    {'label': '인터넷', 'disabled': false},
    {'label': '책상', 'disabled': false},
    {'label': '침대', 'disabled': false},
    {'label': '여성 전용', 'disabled': false},
    {'label': '식사', 'disabled': false},
    {'label': '주차 가능', 'disabled': false},
  ];

  void toggleSelect(int index) {
    if (services[index]['disabled'] == true) return;

    if (selectedServices.contains(index)) {
      selectedServices.remove(index);
    } else {
      selectedServices.add(index);
    }
  }

  bool isSelected(int index) => selectedServices.contains(index);

  void nextStep() {
    print("쉐어하우스 추가 화면 다음 페이지 동작");
    if (indicatorValue.value < 1.0) {
      indicatorValue.value += 1 / 7;
    }
    if (page.value < 7) {
      page.value += 1;
    }
    disableButton();
    print("indicatorValue : ${indicatorValue.value} \n  page : ${page.value}");
  }

  void previousStep() {
    print("쉐어하우스 추가 화면 이전 페이지 동작");
    if (indicatorValue.value > 0.0) {
      indicatorValue.value -= 1 / 7;
    }
    if (page.value > -1) {
      page.value -= 1;
    }
    print("indicatorValue : ${indicatorValue.value} \n  page : ${page.value}");
  }

  void stepRest() {
    page.value = -1;
    indicatorValue.value = 0.0;
  }

  void enableButton() {
    print("쉐어하우스 추가 화면 다음 버튼 활성화");
    isButtonEnable.value = true;
  }

  void disableButton() {
    print("쉐어하우스 추가 화면 다음 버튼 비활성화");
    isButtonEnable.value = false;
  }

  void maintenanceFeeSelect(String price) {
    this.maintenanceFee.value = "${price}";
    print("maintenanceFee : ${this.maintenanceFee.value}");
  }

  void AddressSet(String address) {
    this.houseAddress.value = "${address}";
    print("house Address : ${this.houseAddress.value}");
  }

  void houseInfoPrint() {
    print('houseInfo \n '
        "주소 ${houseAddress.value}\n"
      "상세 주소 ${detailAddressController.text}\n"
      "월세 ${monthlyRentController.value}\n"
      "보증금 ${depositController.text} \n"
      "관리비 ${maintenanceFee.value}\n "
      "집 설명 ${houseDescriptionController.text} \n");
  }

  Future<void> addHouse() async {
    await db.collection("house").add({
      "주소": "${houseAddress.value}",
      "상세 주소": "${detailAddressController.text}",
      "월세": "${monthlyRentController.text}",
      "보증금": "${depositController.text} ",
      "관리비": "${maintenanceFee.value} ",
      "집 설명": "${houseDescriptionController.text} ",
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}