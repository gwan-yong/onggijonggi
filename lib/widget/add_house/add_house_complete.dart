import 'package:flutter/material.dart';


class AddHouseCompleteWidget extends StatelessWidget {
  const AddHouseCompleteWidget({super.key});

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
            '집 정보 입력이 완료 되었습니다!',
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text('옹기종기에서 입력된 정보를 확인 후 하숙생들에게 공개 됩니다', textAlign: TextAlign.center,),
        ),
        SizedBox(height: 20,),
        Image.asset("assets/image/logo.png"),
      ],
    );
  }
}
