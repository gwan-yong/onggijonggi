import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../theme/app_colors.dart';


class ProfilePictureFrame extends StatelessWidget {
  const ProfilePictureFrame({super.key, this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 2, color: AppColors.whiteColor),
      ),
      clipBehavior: Clip.antiAlias, // 이미지가 원형 프레임에 맞게 잘리도록
      child: imageUrl != null
          ? Image.asset(imageUrl!, fit: BoxFit.cover)
          : SvgPicture.asset(
        "assets/image/icon-user.svg",
        fit: BoxFit.cover,
      ),
    );
  }
}