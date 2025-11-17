import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SearchHouseContoller extends GetxController {
  static SearchHouseContoller get to => Get.find();

  final db = FirebaseFirestore.instance;

  final TextEditingController adrressController = TextEditingController();
  final List<String> selectedAddresses = [];

  final rentRange = const RangeValues(0, 100).obs;
  final depositRange = const RangeValues(0, 200).obs;
  final List<String> maintenanceFees = [
    "전체",
    "관리비 없음",
    "1/n 분납",
    "5만원 이하",
    "10만원 이하",
    "10만원 초과",
  ];
  final selectedMaintenanceFee = "전체".obs;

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

  final RxList<String> resultHouseIds = <String>[].obs;


  void setRentRange(RangeValues newRange) {
    rentRange.value = newRange;
    print('월세 범위 업데이트: ${newRange.start} ~ ${newRange.end}');
  }

  void setDepositRange(RangeValues newRange) {
    depositRange.value = newRange;
    print('보증금 범위 업데이트: ${newRange.start} ~ ${newRange.end}');
  }

  void setSelectedMaintenanceFee(String MaintenanceFee) {
    selectedMaintenanceFee.value = MaintenanceFee;
    print('관리비 업데이트: $MaintenanceFee');
  }

  void toggleSelection(String condition) {
    if (selectedService.contains(condition)) {
      selectedService.remove(condition);
    } else {
      selectedService.add(condition);
    }
    print('services : ${selectedService}');
  }

  void searchHousePrint() {
    print(
      "지역 : ${selectedAddresses}"
      "월세 최소값 : ${rentRange.value.start}"
      "월세 최대값 : ${rentRange.value.end}"
      "관리비 : ${selectedMaintenanceFee}"
      "보증금 최소값 : ${depositRange.value.start}"
      "보증금 최대값 : ${depositRange.value.end}"
      "services : ${selectedService}",
    );
  }

  Future<void> searchHouses() async {
    try {
      // 1 기본 Firestore 범위 쿼리
      Query query = db.collection('house')
          .where('monthlyRent', isGreaterThanOrEqualTo: rentRange.value.start)
          .where('monthlyRent', isLessThanOrEqualTo: rentRange.value.end);

      if (selectedMaintenanceFee.value != "전체") {
        query = query.where("maintenanceFee", isEqualTo: selectedMaintenanceFee.value);
      }

      final snapshot = await query.get();

      // 2 클라이언트 필터 적용 (deposit, houseAddressDong, services)
      final filteredDocs = snapshot.docs.where((doc) {
        final data = doc.data() as Map<String, dynamic>;

        final deposit = data['deposit'] ?? 0;
        final bool depositMatch = deposit >= depositRange.value.start && deposit <= depositRange.value.end;

        final bool addressMatch = selectedAddresses.isEmpty || selectedAddresses.contains(data['houseAddressDong']);

        final List<dynamic> houseServices = data['services'] ?? [];
        final bool serviceMatch = selectedService.isEmpty ||
            selectedService.every((s) => houseServices.contains(s));

        return depositMatch && addressMatch && serviceMatch;
      }).toList();

      // 3문서 ID만 추출
      final List<String> houseIds = filteredDocs.map((doc) => doc.id).toList();

      print("검색된 하우스 문서 ID: $houseIds");

      // 필요 시 RxList에 저장
      resultHouseIds.assignAll(houseIds);

    } catch (e) {
      print("검색 오류: $e");
    }
  }

// 문서 이름(ID)과 모든 필드 데이터를 Map으로 반환하는 함수
  Future<Map<String, dynamic>?> getDocumentNameAndFields(
      String collectionName,
      String documentId,
      ) async {
    try {
      // 1. 문서 참조 생성
      DocumentReference docRef = FirebaseFirestore.instance
          .collection(collectionName)
          .doc(documentId);

      // 2. 문서 스냅샷 가져오기
      DocumentSnapshot docSnapshot = await docRef.get();

      if (docSnapshot.exists) {
        // 3. 문서 ID와 필드 데이터 추출 및 조합

        // 문서의 필드 데이터 (Map<String, dynamic>)
        Map<String, dynamic>? fieldsData = docSnapshot.data() as Map<String, dynamic>?;

        // 문서 ID (String)
        String docName = docSnapshot.id;

        if (fieldsData != null) {
          // Map에 문서 ID 필드를 추가하여 최종 Map 생성
          // 'doc_id' 또는 'name' 등 원하는 키 이름으로 설정 가능
          fieldsData['doc_id'] = docName;

          return fieldsData;
        } else {
          // 필드 데이터는 null이지만 문서 ID는 유효할 경우 (빈 문서)
          return {'doc_id': docName};
        }

      } else {
        print('Error: 문서 ID "$documentId"가 컬렉션 "$collectionName"에 존재하지 않습니다.');
        return null;
      }
    } catch (e) {
      print('Firestore 데이터 가져오기 오류: $e');
      return null;
    }
  }

}
