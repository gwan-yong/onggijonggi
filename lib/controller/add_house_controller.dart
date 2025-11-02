import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddHouseController extends GetxController {
  static AddHouseController get to => Get.find();

  final db = FirebaseFirestore.instance;

  final TextEditingController detailAddressController = TextEditingController();
  final TextEditingController monthlyRentController = TextEditingController();
  final TextEditingController depositController = TextEditingController();
  final TextEditingController houseDescriptionController =
  TextEditingController();

  RxDouble indicatorValue = 0.0.obs;
  RxBool isButtonEnable = false.obs;
  RxInt page = (-1).obs;
  RxString houseAddressSi = ''.obs;
  RxString houseAddressSigungu = ''.obs;
  RxString houseAddressDong = ''.obs;
  RxString maintenanceFee = ''.obs;

  final selectedServices = <int>{}.obs;

  final RxList<File?> houseImages = List<File?>.filled(6, null).obs;

  final List<String> services = [
    '개별 에어컨',
    '단기 가능',
    '옷장',
    '인터넷',
    '책상',
    '침대',
    '여성 전용',
    '식사',
    '주차 가능',
  ];

  final selectedService = <String>{}.obs;

  // ✅ 업로드된 이미지들의 URL 리스트
  final RxList<String> uploadedImageUrls = <String>[].obs;

  void toggleSelection(String condition) {
    if (selectedService.contains(condition)) {
      selectedService.remove(condition);
    } else {
      selectedService.add(condition);
    }
    print('services : ${selectedService}');
  }

  bool isSelected(int index) => selectedServices.contains(index);

  void nextStep() {
    if (indicatorValue.value < 1.0) indicatorValue.value += 1 / 7;
    if (page.value < 7) page.value += 1;
    disableButton();
  }

  void previousStep() {
    if (indicatorValue.value > 0.0) indicatorValue.value -= 1 / 7;
    if (page.value > -1) page.value -= 1;
  }

  void stepRest() {
    page.value = -1;
    indicatorValue.value = 0.0;
  }

  void enableButton() => isButtonEnable.value = true;
  void disableButton() => isButtonEnable.value = false;

  void maintenanceFeeSelect(String price) {
    maintenanceFee.value = price;
  }

  void AddressSet(String si, String sigungu, String dong) {
    houseAddressSi.value = si;
    houseAddressSigungu.value = sigungu;
    houseAddressDong.value = dong;
  }

  void setImage(int index, File image) {
    houseImages[index] = image;
    houseImages.refresh();
  }

  void removeImage(int index) {
    houseImages[index] = null;
    houseImages.refresh();
  }

  List<File?> get images => houseImages;

  void houseInfoPrint() {
    print(
      'houseInfo \n '
          "houseAddressSi : ${houseAddressSi.value}\n"
          "houseAddressSigungu : ${houseAddressSigungu.value}\n"
          "houseAddressDong : ${houseAddressDong.value}\n"
          "detailAddressController : ${detailAddressController.text}\n"
          "monthlyRentController : ${monthlyRentController.text}\n"
          "depositController : ${depositController.text}\n"
          "maintenanceFee : ${maintenanceFee.value}\n"
          "houseDescriptionController : ${houseDescriptionController.text}\n",
    );
  }

  // ✅ Firebase Storage에 이미지 업로드
  Future<List<String>> uploadHouseImages() async {
    final List<String> urls = [];

    for (final image in houseImages) {
      if (image == null) continue;

      try {
        final fileName = DateTime.now().millisecondsSinceEpoch.toString();
        final ref = FirebaseStorage.instance.ref().child('houses/$fileName.jpg');

        final uploadTask = await ref.putFile(image);
        final downloadUrl = await uploadTask.ref.getDownloadURL();

        urls.add(downloadUrl);
        print('Uploaded: $downloadUrl');
      } catch (e) {
        print('Upload failed: $e');
      }
    }

    uploadedImageUrls.assignAll(urls);
    return urls;
  }

  // ✅ Firestore에 쉐어하우스 정보 + 이미지 URL 저장
  Future<void> addHouse() async {
    try {
      // 1️⃣ 먼저 이미지 업로드
      final imageUrls = await uploadHouseImages();

      // 2️⃣ Firestore에 저장
      await db.collection("house").add({
        "houseAddressSi": houseAddressSi.value,
        "houseAddressSigungu": houseAddressSigungu.value,
        "houseAddressDong": houseAddressDong.value,
        "detailAddress": detailAddressController.text,
        "monthlyRent": int.tryParse(monthlyRentController.text.trim()) ?? 0,
        "deposit": int.tryParse(depositController.text.trim()) ?? 0,
        "maintenanceFee": maintenanceFee.value,
        "services": selectedService.toList(),
        "houseDescription": houseDescriptionController.text,
        "images": imageUrls, // 업로드된 이미지 URL 리스트
        "createdAt": FieldValue.serverTimestamp(),
      });

      print("House added successfully with images!");
    } catch (e) {
      print('addHouse failed: $e');
    }
  }
}