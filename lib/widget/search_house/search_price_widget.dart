import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/search_house_controller.dart';
import 'package:onggijongi/theme/app_colors.dart';


class SearchPriceWidget extends StatelessWidget {
  const SearchPriceWidget({super.key});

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
          Text('금액', style: Theme
              .of(context)
              .textTheme
              .displayMedium),
          const Text("월세", style: TextStyle(fontWeight: FontWeight.w500)),

          // ⭐️ Obx를 사용하여 rentRange가 변경될 때 슬라이더를 업데이트합니다.
          Obx(() =>
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.primaryColor,
                    inactiveTrackColor: AppColors.disableColor,
                    rangeThumbShape: const RoundRangeSliderThumbShape(
                        enabledThumbRadius: 10),
                    thumbColor: AppColors.primaryColor,
                    overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 20),
                    valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
                    valueIndicatorColor: AppColors.primaryColor,
                    valueIndicatorTextStyle: Theme
                        .of(context)
                        .textTheme
                        .labelLarge
                ),
                child: RangeSlider(
                  // 컨트롤러의 반응형 변수(.value)를 사용
                  values: SearchHouseContoller.to.rentRange.value,
                  min: 0,
                  max: 100,
                  divisions: 5,
                  labels: RangeLabels(
                    "${SearchHouseContoller.to.rentRange.value.start.toInt()}만원",
                    "${SearchHouseContoller.to.rentRange.value.end.toInt()}만원",
                  ),
                  // onChanged 시 컨트롤러의 업데이트 함수 호출
                  onChanged: (v) => SearchHouseContoller.to.setRentRange(v),
                ),
              )),

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("최소", style: TextStyle(color: Colors.grey)),
              // ⭐️ Obx를 사용하여 월세 범위의 끝값이 바뀔 때 텍스트를 업데이트합니다.
              Obx(() =>
                  Text(
                    "${SearchHouseContoller.to.rentRange.value.end.toInt()}만원",
                    // 현재 월세 범위의 끝 값으로 표시
                    style: const TextStyle(
                        color: Colors.green, fontWeight: FontWeight.bold),
                  )),
            ],
          ),
          const SizedBox(height: 16),
          const Text("보증금", style: TextStyle(fontWeight: FontWeight.w500)),

          // ⭐️ Obx를 사용하여 depositRange가 변경될 때 슬라이더를 업데이트합니다.
          Obx(() =>
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.primaryColor,
                    inactiveTrackColor: AppColors.disableColor,
                    rangeThumbShape: const RoundRangeSliderThumbShape(
                        enabledThumbRadius: 10),
                    thumbColor: AppColors.primaryColor,
                    overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 20),
                    valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
                    valueIndicatorColor: AppColors.primaryColor,
                    valueIndicatorTextStyle: Theme
                        .of(context)
                        .textTheme
                        .labelLarge
                ),
                child: RangeSlider(
                  // 컨트롤러의 반응형 변수(.value)를 사용
                  values: SearchHouseContoller.to.depositRange.value,
                  min: 0,
                  max: 200,
                  divisions: 4,
                  labels: RangeLabels(
                      "${SearchHouseContoller.to.depositRange.value.start.toInt()}만원",
                      "${SearchHouseContoller.to.depositRange.value.end.toInt()}만원"
                  ),
                  activeColor: Colors.green,
                  // onChanged 시 컨트롤러의 업데이트 함수 호출
                  onChanged: (v) => SearchHouseContoller.to.setDepositRange(v),
                ),
              )),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("최소", style: TextStyle(color: Colors.grey)),
              // ⭐️ Obx를 사용하여 보증금 범위의 끝값이 바뀔 때 텍스트를 업데이트합니다.
              Obx(() =>
                  Text(
                    "${SearchHouseContoller.to.depositRange.value.end.toInt()}만원",
                    // 현재 보증금 범위의 끝 값으로 표시
                    style: const TextStyle(
                        color: Colors.green, fontWeight: FontWeight.bold),
                  )),
            ],
          ),

          const SizedBox(height: 8),
          const Divider(),
          const SizedBox(height: 8),
          const Text("관리비", style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),

          // ⭐️ Obx를 사용하여 selectedOption이 변경될 때만 이 부분을 업데이트합니다.
          Obx(() =>
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: SearchHouseContoller.to.maintenanceFees.map((MaintenanceFee) {
                  // 컨트롤러의 값과 비교
                  final bool isSelected = SearchHouseContoller.to.selectedMaintenanceFee.value ==
                      MaintenanceFee;

                  return GestureDetector(
                    onTap: () {
                      // 탭 시 컨트롤러의 업데이트 함수 호출
                      SearchHouseContoller.to.setSelectedMaintenanceFee(MaintenanceFee);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.grey[50],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppColors.primaryColor : AppColors
                              .disableColor!,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        MaintenanceFee,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? AppColors.primaryColor : AppColors
                              .disableColor,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              )),
        ],
      ),
    );
  }
}