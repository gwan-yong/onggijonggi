import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/add_house_controller.dart';

import '../../theme/app_colors.dart';

class ServiceSelectWidget extends StatefulWidget {
  const ServiceSelectWidget({super.key});

  State<ServiceSelectWidget> createState() => _ServiceSelectWidgetState();
}

class _ServiceSelectWidgetState extends State<ServiceSelectWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Text(
            "입주자에게 제공되는 서비스를 선택해주세요",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        const SizedBox(height: 40),
        Obx(
          () => Wrap(
            spacing: 10,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: List.generate(AddHouseController.to.services.length, (index) {
              final item = AddHouseController.to.services[index];
              final disabled = item['disabled'] as bool;
              final label = item['label'] as String;
              final selected = AddHouseController.to.isSelected(index);

              return GestureDetector(
                onTap: () => AddHouseController.to.toggleSelect(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: disabled
                        ? Colors.grey[100]
                        : (selected ? const Color(0xFF53C228) : Colors.white),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: disabled
                          ? Colors.grey.shade300
                          : const Color(0xFF53C228),
                      width: 2,
                    ),
                    boxShadow: selected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF53C228).withOpacity(0.12),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: disabled
                          ? Colors.grey
                          : (selected ? Colors.white : const Color(0xFF53C228)),
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
