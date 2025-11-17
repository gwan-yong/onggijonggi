import 'package:flutter/material.dart';
import '../../controller/add_house_controller.dart';
import '../../theme/app_colors.dart';

class HouseDescriptionWidget extends StatefulWidget {
  const HouseDescriptionWidget({super.key});

  State<HouseDescriptionWidget> createState() => _HouseDescriptionWidgetState();
}

class _HouseDescriptionWidgetState extends State<HouseDescriptionWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Text(
            '쉐어하우스의 대한 안내사항 및 소개 할 내용을 작성해주세요.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        SizedBox(height: 20),
        Container(
          child: TextField(
            controller: AddHouseController.to.houseDescriptionController,
            maxLines: 20,
            textAlignVertical: TextAlignVertical.top,
            style: TextStyle(color: AppColors.blackColor, fontSize: 16),
            decoration: InputDecoration(
              hintText: "하숙집의 구조, 특징과 하숙생에게 홍보할 내용과\n주의사항과 같은 내용을 작성해주세요",
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.primaryColor, width: 1.5),
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }
}
