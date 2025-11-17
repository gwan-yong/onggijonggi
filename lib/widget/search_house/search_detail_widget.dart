import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/search_house_controller.dart';
import '../../theme/app_colors.dart';
/*

class SearchDetailWidget extends StatefulWidget {
  const SearchDetailWidget({super.key});

  State<SearchDetailWidget> createState() => _SearchDetailWidgetState();
}

class _SearchDetailWidgetState extends State<SearchDetailWidget> {

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          Text('상세조건', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: services.map((condition) {
              final bool isSelected = selectedService.contains(condition);
              return GestureDetector(
                onTap: () => toggleSelection(condition),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryColor
                          : AppColors.disableColor,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.05),
                        spreadRadius: 1,
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Text(
                    condition,
                    style: TextStyle(
                      color: isSelected ? AppColors.primaryColor : AppColors.disableColor,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
*/

class SearchDetailWidget extends StatelessWidget {
  const SearchDetailWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          Text('상세조건', style: Theme
              .of(context)
              .textTheme
              .displayMedium),
          const SizedBox(height: 16),
          // ⭐️ Obx를 사용하여 selectedService가 변경될 때 Wrap 부분을 업데이트합니다.
          Obx(() =>
              Wrap(
                spacing: 12,
                runSpacing: 12,
                // 컨트롤러의 services 목록 사용
                children: SearchHouseContoller.to.services.map((condition) {
                  // 컨트롤러의 selectedService 상태를 확인
                  final bool isSelected = SearchHouseContoller.to
                      .selectedService.contains(condition);

                  return GestureDetector(
                    // 탭 시 컨트롤러의 토글 함수 호출 (setState 불필요)
                    onTap: () =>
                        SearchHouseContoller.to.toggleSelection(condition),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          // 선택 상태에 따라 색상 변경
                          color: isSelected
                              ? AppColors.primaryColor
                              : AppColors.disableColor!,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.05),
                            spreadRadius: 1,
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Text(
                        condition,
                        style: TextStyle(
                          // 선택 상태에 따라 텍스트 스타일 변경
                          color: isSelected ? AppColors.primaryColor : AppColors
                              .disableColor,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              )
          ),
        ],
      ),
    );
  }

}
