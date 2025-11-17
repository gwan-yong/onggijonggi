import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:onggijongi/widget/roommate_communication/home/modal/modal_widget.dart';


class ModalContoller extends GetxController {
  static ModalContoller get to => Get.find();


  Rx<bool> isOverlayVisible = false.obs;
  Rx<bool> isModalVisible = false.obs;
  RxString selectedMemberId = "".obs;

  final TextEditingController modalNameTextController = TextEditingController();

  var selectedTab = modalType.addDutyItem.obs;

  RxString selectedIcon = "".obs;

  void selectIcon (String iconUrl) {
    selectedIcon.value = iconUrl;
    print("selectedIcon.value : ${selectedIcon.value}");
  }

  void showModal() {
    showBlurOverlay();
    isModalVisible.value = true;
    print("모달 위젯 켜짐");
  }

  void hideModal() {
    hideBlurOverlay();
    isModalVisible.value = false;
    print("모달 위젯 꺼짐");
  }


  void showBlurOverlay () {
    isOverlayVisible.value = true;
    print('화면 블러 켜짐');
  }

  void hideBlurOverlay() {
    isOverlayVisible.value = false;
    print('화면 블러 꺼짐');
  }

  void onTapAddDutyItem() {
    showModal();
    selectedTab.value = modalType.addDutyItem;
  }
  void onTapAddSharedItem() {
    showModal();
    selectedTab.value = modalType.addSharedItem;
  }





  final RxList<Map<String, dynamic>> sharedItems = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> dutyMembers = <Map<String, dynamic>>[].obs;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchSharedItems();
    fetchDutyMembers();
  }

  void fetchSharedItems() {
    firestore.collection('sharedItems').snapshots().listen((snapshot) {
      sharedItems.value = snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          "color": Color(data['color']),
          "iconUrl": data['iconUrl'],
          "itemName": data['itemName'],
          "id": doc.id, // 삭제/수정용으로 id 추가
        };
      }).toList();
    });
  }

  /*void fetchDutyMembers() {
    firestore.collection('dutyMembers').snapshots().listen((snapshot) async {
      List<Map<String, dynamic>> result = [];

      for (var memberDoc in snapshot.docs) {
        final memberId = memberDoc.id;
        final data = memberDoc.data();

        // contents 불러오기
        final contentsSnapshot = await firestore
            .collection('dutyMembers')
            .doc(memberId)
            .collection('contents')
            .get();

        final contents = contentsSnapshot.docs.map((contentDoc) {
          return {
            ...contentDoc.data(),
            "id": contentDoc.id,
          };
        }).toList();

        result.add({
          "id": memberId,
          "img": data['img'],
          "name": data['name'],
          "contents": contents,
        });
      }

      dutyMembers.value = result;
    });
  }*/
  void fetchDutyMembers() {
    firestore.collection("dutyMembers").snapshots().listen((snapshot) {
      dutyMembers.clear();

      for (var memberDoc in snapshot.docs) {
        final memberId = memberDoc.id;
        final data = memberDoc.data();

        // DutyMember 객체 생성
        final member = {
          "id": memberId,
          "img": data['img'],
          "name": data['name'],
          "contents": <Map<String, dynamic>>[].obs, // RxList 로 만들어야 Obx에서 반응함
        };

        dutyMembers.add(member);

        /// 🔥 각 member 의 contents 도 실시간 수신
        firestore
            .collection('dutyMembers')
            .doc(memberId)
            .collection('contents')
            .snapshots()
            .listen((contentsSnapshot) {
          member["contents"].value = contentsSnapshot.docs.map((c) {
            return {
              ...c.data(),
              "id": c.id,
            };
          }).toList();
        });
      }
    });
  }


  // SharedItem 추가
  Future<void> addSharedItem(Map<String, dynamic> item) async {
    await firestore.collection('sharedItems').add({
      "color": item['color'].value, // Color -> int
      "iconUrl": item['iconUrl'],
      "itemName": item['itemName'],
    });
  }

// DutyMember 추가
  Future<String> addDutyMember({
    required String img,
    required String name,
  }) async {
    final doc = await firestore.collection('dutyMembers').add({
      "img": img,
      "name": name,
    });

    return doc.id;  // 나중에 contents 추가할 때 필요!
  }

  //content 추가
  Future<void> addDutyContent() async {
    await firestore
        .collection('dutyMembers')
        .doc(selectedMemberId.value)
        .collection('contents')
        .add({
      "iconUrl": selectedIcon.value,
      "contentName": modalNameTextController.text,
      "borderOn": true,
    });
  }

  // SharedItem 삭제
  Future<void> deleteSharedItem(String docId) async {
    await firestore.collection('sharedItems').doc(docId).delete();
  }

// DutyMember 삭제
  Future<void> deleteDutyMember(String memberId) async {
    final contentsRef = firestore
        .collection('dutyMembers')
        .doc(memberId)
        .collection('contents');

    final contentsSnapshot = await contentsRef.get();

    for (var doc in contentsSnapshot.docs) {
      await doc.reference.delete();
    }

    await firestore.collection('dutyMembers').doc(memberId).delete();
  }

  Future<void> deleteDutyContent({
    required String memberId,
    required String contentId,
  }) async {
    await firestore
        .collection('dutyMembers')
        .doc(memberId)
        .collection('contents')
        .doc(contentId)
        .delete();
  }


/*final RxList<Map<String, dynamic>> sharedItems = [
    {
      "color": Color(0xFFFFD380),
      "iconUrl": "assets/icons/washer.svg",
      "itemName": "세탁기",
    },
    {
      "color": Color(0xFFCCCCFF),
      "iconUrl": "assets/icons/tv.svg",
      "itemName": "티비",
    },
    {
      "color": Color(0xFF87ECFA),
      "iconUrl": "assets/icons/shower.svg",
      "itemName": "샤워",
    },
    {
      "color": Color(0xFFB7E454),
      "iconUrl": "assets/icons/parking.svg",
      "itemName": "주차장",
    },
    {
      "color": Color(0xffFAF0E6),
      "iconUrl": "assets/icons/note.svg",
      "itemName": "서재",
    },
  ].obs;

  final RxList<Map<String, dynamic>> dutyMembers = [
    {
      "img": "assets/image/profile1.png",
      "name": "김영희",
      "contents": [
        {
          "iconUrl": "assets/icons/clean.svg",
          "contentName": "거실 청소",
          "borderOn": true,
        },
        {
          "iconUrl": "assets/icons/refrigerator.svg",
          "contentName": "냉장고 청소",
          "borderOn": true,
        },
      ],
    },
    {
      "img": "assets/image/profile3.png",
      "name": "박승민",
      "contents": [
        {
          "iconUrl": "assets/icons/plant.svg",
          "contentName": "화분",
          "borderOn": true,
        },
      ],
    },
  ].obs;*/



}