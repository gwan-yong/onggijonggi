import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:onggijongi/theme/app_colors.dart';

///아래와 같이 사용
//Stack(
//   children: [
//     MyContent(),
//     Obx(() => BlurOverlay(isVisible: controller.isOverlayVisible.value)),
//   ],
// );
/// [isVisible] 이 true일 때 블러를 표시하고,
/// false일 때는 아무것도 렌더링하지 않습니다.
///
/// [blurSigmaX], [blurSigmaY]로 블러 강도 조절 가능.
/// [overlayColor]로 반투명 컬러 오버레이 추가 가능.
///
class BlurOverlay extends StatelessWidget {
  final bool isVisible;
  final double blurSigmaX;
  final double blurSigmaY;
  final Color overlayColor;
  final bool ignorePointer;

  const BlurOverlay({
    super.key,
    required this.isVisible,
    this.blurSigmaX = 8.0,
    this.blurSigmaY = 8.0,
    this.overlayColor = const Color(0x33000000), // 기본 반투명 검정
    this.ignorePointer = false, // 터치 이벤트 전달 여부
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    return Positioned.fill(
      child: IgnorePointer(
        ignoring: ignorePointer,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigmaX, sigmaY: blurSigmaY),
          child: Container(
            color: overlayColor,
          ),
        ),
      ),
    );
  }
}


