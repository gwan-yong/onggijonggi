import 'package:flutter/material.dart';
import 'package:onggijongi/controller/search_house_controller.dart';
import '../../theme/app_colors.dart';

class SearchAddressWidget extends StatefulWidget {
  const SearchAddressWidget({super.key});

  @override
  State<SearchAddressWidget> createState() => _SearchAddressWidgetState();
}

class _SearchAddressWidgetState extends State<SearchAddressWidget> {


  void _removeAddress(String address) {
    setState(() {
      SearchHouseContoller.to.selectedAddresses.remove(address);
    });
  }


  void _addAddress(String address) {
    if (address.isNotEmpty && !SearchHouseContoller.to.selectedAddresses.contains(address)) {
      setState(() {
        SearchHouseContoller.to.selectedAddresses.add(address);
        SearchHouseContoller.to.adrressController.clear(); // 검색창 비우기
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('위치', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 16),
          TextField(
            style: Theme.of(context).textTheme.bodyMedium,
            controller: SearchHouseContoller.to.adrressController,
            onSubmitted: _addAddress,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: "지역 검색",
              hintStyle: TextStyle(color: AppColors.textGreyColor),
              filled: true,
              fillColor: Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          // 검색된 주소가 있을 경우에만 여백과 칩 목록을 표시
          if (SearchHouseContoller.to.selectedAddresses.isNotEmpty) ...[
            const SizedBox(height: 16), // 검색창과 칩 사이의 간격
            // --- 검색된 내용 (칩) 표시 ---
            Wrap(
              spacing: 8.0, // 칩들 사이의 가로 간격
              runSpacing: 8.0, // 줄 바꿈 시 세로 간격
              children: SearchHouseContoller.to.selectedAddresses.map((address) {
                return Chip(
                  // 사진과 같이 둥근 모서리와 배경색 설정
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8), // 둥근 모서리
                  ),
                  backgroundColor: Colors.grey[100], // 배경색
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0), // 칩 내부 여백

                  // 텍스트 내용
                  label: Text(
                    address,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  // 삭제(X) 아이콘
                  deleteIcon: const Icon(
                    Icons.close, // X 아이콘
                    size: 18,
                    color: Colors.black54, // 아이콘 색상
                  ),

                  // 삭제 버튼을 눌렀을 때 실행될 로직
                  onDeleted: () => _removeAddress(address),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}