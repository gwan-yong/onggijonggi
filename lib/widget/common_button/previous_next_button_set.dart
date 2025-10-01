import 'package:flutter/material.dart';
import 'package:onggijongi/widget/common_button/previous_button.dart';
import 'basic_button.dart';


class PreviousNextButtonSet extends StatelessWidget{
  const PreviousNextButtonSet({
    Key?key,
    required this.previousOnPressed,
    required this.nextOnPressed,
    this.nextButtonText = '다음',
    this.isButtonEnabled = false,
  });

  final VoidCallback previousOnPressed;
  final VoidCallback nextOnPressed;
  final String nextButtonText ;
  final bool isButtonEnabled;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        PreviousButton(onPressed: previousOnPressed),
        Expanded(
          child: BasicButton(onPressed: nextOnPressed, buttonText: nextButtonText,isButtonEnabled: isButtonEnabled,),
        )
      ],
    );
  }

}