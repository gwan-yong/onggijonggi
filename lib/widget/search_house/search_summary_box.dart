import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/search_house_controller.dart';

class SearchSummaryBox extends StatelessWidget {
  const SearchSummaryBox({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SearchHouseContoller.to;

    return Obx(() {
      final addresses = controller.selectedAddresses.join(', ');
      final rent = controller.rentRange.value;
      final deposit = controller.depositRange.value;
      final maintenance = controller.selectedMaintenanceFee.value;
      final services = controller.selectedService.join(', ');

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 왼쪽 아이콘
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Icon(
                Icons.tune,
                color: Colors.green,
                size: 26,
              ),
            ),
            const SizedBox(width: 16),

            // 오른쪽 내용
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 지역명
                  Text(
                    addresses.isNotEmpty ? addresses : '지역 선택 안 함',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C1C1E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  // 월세, 보증금
                  Text(
                    '월세: ${rent.start.toInt()}~${rent.end.toInt()}만원, '
                        '보증금: ${deposit.start.toInt()}~${deposit.end.toInt()}만원',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // 관리비
                  Text(
                    '관리비: $maintenance',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  if (services.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      '서비스: $services',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}