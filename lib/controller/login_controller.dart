
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class LoginController extends GetxController{

  final db = FirebaseFirestore.instance;

  RxBool isButtonEnable = false.obs;
  RxInt page = (-1).obs;

  RxBool loginResult = false.obs;


  final TextEditingController idController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  static LoginController get to => Get.find();

  void nextStep () {
    print("로그인 다음 페이지 동작");
    if(page.value < 2){
      page.value += 1;
    }
    disableButton();
    print("page.value : ${page.value}");
  }

  void previousStep () {
    print("로그인 이전 페이지 동작");
    if(page.value > -1 ) {
      page.value -= 1;
    }
    print("page.value : ${page.value}");
  }

  void stepRest() {
    page.value = -1;
  }

  void enableButton () {
    print("로그인 다음 버튼 활성화");
    isButtonEnable.value = true;
  }

  void disableButton () {
    print("로그인 다음 버튼 비활성화");
    isButtonEnable.value = false;
  }

  Future<bool> userValid(String id, String password) async {
    final snapshot = await db.collection("users")
        .where("id", isEqualTo: id)
        .where("password", isEqualTo: password)
        .get();

    return snapshot.docs.isNotEmpty;
  }


}
