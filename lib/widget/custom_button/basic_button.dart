import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';


class BasicButton extends StatelessWidget {
  const BasicButton({
    Key? key,
    required this.onPressed,
    required this.buttonText,
    this.isButtonEnabled = false,
  }) : super(key: key);

  final VoidCallback onPressed;
  final String buttonText;
  final bool isButtonEnabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isButtonEnabled
          ? AppColors.primaryColor
          : AppColors.disableColor,
          foregroundColor: AppColors.whiteButtonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: Text(buttonText, style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
