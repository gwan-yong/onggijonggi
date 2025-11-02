import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/search_house_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';
import '../widget/search_house/search_summary_box.dart';

class HouseSearchResultScreen extends StatefulWidget {
  const HouseSearchResultScreen({super.key});

  @override
  State<HouseSearchResultScreen> createState() =>
      _HouseSearchResultScreenState();
}

class _HouseSearchResultScreenState extends State<HouseSearchResultScreen> {
  late final SearchHouseContoller _controller;
  List<Map<String, dynamic>> houseList = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    if (Get.isRegistered<SearchHouseContoller>()) {
      _controller = Get.find<SearchHouseContoller>();
    } else {
      _controller = Get.put(SearchHouseContoller());
    }

    fetchAllDocuments();
  }

  void fetchAllDocuments() async {
    if (_controller.resultHouseIds.isEmpty) {
      print('Error: resultHouseIds 리스트가 비어있습니다.');
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    List<Map<String, dynamic>> tempList = [];

    for (String docId in _controller.resultHouseIds) {
      Map<String, dynamic>? data = await _controller.getDocumentNameAndFields(
        'house',
        docId,
      );

      if (data != null) {
        final List<dynamic>? dynamicList = data['images'] as List<dynamic>?;
        final List<String> imageUrls =
            dynamicList?.map((item) => item.toString()).toList() ?? [];

        tempList.add({
          'images': imageUrls,
          'houseAddressSi': data['houseAddressSi'] ?? '',
          'houseAddressSigungu': data['houseAddressSigungu'] ?? '',
          'houseAddressDong': data['houseAddressDong'] ?? '',
          'maintenanceFee': data['maintenanceFee'] ?? '',
          'monthlyRent': data['monthlyRent'] ?? 0,
          'deposit': data['deposit'] ?? 0,
        });
      }
    }

    if (mounted) {
      setState(() {
        houseList = tempList;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Stack(
        children: [
          // 🔹 메인 스크롤 리스트
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : houseList.isEmpty
              ? const Center(child: Text('검색 결과가 없습니다.'))
              : ListView(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 150, // 🔸 SearchSummaryBox 공간 확보
              top: 84,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 8),
                child: Text(
                  "입력하신 조건에 해당되는\n쉐어 하우스에요!",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              const SizedBox(height: 40),

              // 카드 리스트
              ...houseList.map((house) {
                return buildHousePreviewCard(
                  imageUrls: house['images'],
                  addressSi: house['houseAddressSi'],
                  addressSigungu: house['houseAddressSigungu'],
                  addressDong: house['houseAddressDong'],
                  maintenanceFee: house['maintenanceFee'],
                  monthlyRent: house['monthlyRent'],
                  deposit: house['deposit'],
                );
              }).toList(),
            ],
          ),

          // 🔹 하단 고정된 SearchSummaryBox (플로팅 박스)
          Positioned(
            left: 16,
            right: 16,
            bottom: 30,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const SearchSummaryBox(),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🏡 집 카드 UI 메서드
Widget buildHousePreviewCard({
  required List<dynamic> imageUrls,
  required String addressSi,
  required String addressSigungu,
  required String addressDong,
  required String maintenanceFee,
  required int? monthlyRent,
  required int? deposit,
}) {
  return Card(
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    margin: const EdgeInsets.symmetric (vertical: 8),
    clipBehavior: Clip.antiAlias,
    color: AppColors.backGroundColor,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: Image.network(
            imageUrls.isNotEmpty ? imageUrls.first : "",
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Container(
              height: 200,
              color: Colors.grey[300],
              child: const Icon(
                Icons.image_not_supported,
                size: 50,
                color: Colors.grey,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$addressSi $addressSigungu $addressDong",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "관리비 : $maintenanceFee",
                style: const TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "월세 $monthlyRent / 보증금 $deposit",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}