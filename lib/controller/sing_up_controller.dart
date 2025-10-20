import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class SingUpController extends GetxController{

  final db = FirebaseFirestore.instance;
  RxDouble indicatorValue = 0.0.obs;
  RxBool isButtonEnable = false.obs;
  RxInt page = (-1).obs;

  final TextEditingController nameController = TextEditingController();
  RxString gender = ''.obs;
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController birthController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  RxString role = ''.obs;



  static SingUpController get to => Get.find();

  void nextStep () {
    print("회원가입 다음 페이지 동작");
    if(indicatorValue.value < 1.0){
      indicatorValue.value += 1/9;
    }
    if(page.value < 9){
      page.value += 1;
    }
    disableButton();
    print("indicatorValue : ${indicatorValue.value} \n  page : ${page.value}");
  }

  void previousStep () {
    print("회원가입 이전 페이지 동작");
    if(indicatorValue.value > 0.0) {
      indicatorValue.value -= 1/9;
    }
    if(page.value > -1 ) {
      page.value -= 1;
    }
    print("indicatorValue : ${indicatorValue.value} \n  page : ${page.value}");
  }

  void stepRest() {
    page.value = -1;
    indicatorValue.value = 0.0;
  }

  void enableButton () {
    print("회원가입 다음 버튼 활성화");
    isButtonEnable.value = true;
  }

  void disableButton () {
    print("회원가입 다음 버튼 비활성화");
    isButtonEnable.value = false;
  }

  @override
  void onClose() {
    SingUpController.to.nameController.dispose();
    SingUpController.to.phoneController.dispose();
    SingUpController.to.birthController.dispose();
    SingUpController.to.idController.dispose();
    SingUpController.to.passwordController.dispose();
    super.onClose();
  }

  void genderSelect (String gender) {
    this.gender.value = "${gender}";
    print("gender : ${this.gender.value}");
  }

  void roleSelect (String role) {
    this.role.value = "${role}";
    print("role : ${this.role.value}");
  }

  void memberInfoPrint () {
    print('memeberInfo \n '
        '${nameController.text}\n'
        '${gender.value} \n '
        '${phoneController.text} \n '
        '${birthController.text} \n '
        '${idController.text} \n '
        '${passwordController.text} \n '
        '${role.value} \n ');
  }

  Future<void> addUser() async {
    await db.collection("users").add({
      "name": "${nameController.text}",
      "gender": "${gender.value}",
      "createdAt": FieldValue.serverTimestamp(),
      "phone":"${phoneController.text} ",
      "birth":"${birthController.text} ",
      "id":"${idController.text} ",
      "password":"${passwordController.text} ",
      "role":"${role.value} ",
    });
  }

  Future<bool> checkHost(String id) async{
    final snapshot = await db.collection("users")
        .where("id", isEqualTo: id)
        .where("role", isEqualTo: "host")
        .get();
    return snapshot.docs.isNotEmpty;
  }

}