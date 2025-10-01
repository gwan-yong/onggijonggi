import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';


class PreviousButton extends StatelessWidget{
  const PreviousButton({Key? key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.whiteButtonColor,
            shape: CircleBorder(),
            padding: EdgeInsets.zero, //아이콘 중심 전환
          ),
          child: Icon(Icons.arrow_back_ios_new
          ),
      ),
    );
  }
}