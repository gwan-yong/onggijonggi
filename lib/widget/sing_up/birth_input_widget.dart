import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../controller/sing_up_controller.dart';


class BirthInputWidget extends StatefulWidget {
  const BirthInputWidget({super.key});

  @override
  State<BirthInputWidget> createState() => _BirthInputWidgetState();
}

class _BirthInputWidgetState extends State<BirthInputWidget> {
  DateTime? selectedDate = DateTime.now();

  // Cupertino DatePicker를 모달로 띄우기
  void _pickDate() {
    DateTime initialDate = DateTime.now().subtract(const Duration(days: 365 * 20)); // 기본값 20살
    DateTime firstDate = DateTime(1900);
    DateTime lastDate = DateTime.now();

    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 300,
        color: Colors.white,
        child: Column(
          children: [
            // 완료 버튼
            SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CupertinoButton(
                    child: const Text("완료"),
                    onPressed: () {
                      Navigator.of(context).pop();
                      if (selectedDate != null) {
                        SingUpController.to.birthController.text =
                        "${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2,'0')}-${selectedDate!.day.toString().padLeft(2,'0')}";

                        // 버튼 활성화
                        SingUpController.to.enableButton();
                      } else {
                        SingUpController.to.disableButton();
                      }
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 0),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: selectedDate,
                minimumDate: firstDate,
                maximumDate: lastDate,
                onDateTimeChanged: (DateTime date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "생년월일을 알려주세요",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        TextField(
          textAlign: TextAlign.center,
          controller: SingUpController.to.birthController,
          readOnly: true,
          onTap: _pickDate,
          decoration: InputDecoration(
            hintText: "YYYY-MM-DD",
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
      ],
    );
  }

}

