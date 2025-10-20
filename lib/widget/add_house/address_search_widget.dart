import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'daum_post_address_search_button.dart';


class AddressSearchWidget extends StatefulWidget {
  const AddressSearchWidget({super.key});

  State<AddressSearchWidget> createState() => _AddressSearchWidgetState();
}

class _AddressSearchWidgetState extends State<AddressSearchWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 10),
        /*Row(
          children: [
            SizedBox(width: 110,),
            SvgPicture.asset('assets/image/pin.svg', width: 200, height: 200),
          ],
        ),
        SizedBox(height: 40),*/
        Text(
          '집의 주소를 입력해주세요.',
          style: Theme.of(context).textTheme.displayMedium,
        ),
        SizedBox(height: 20,),
        DaumPostAddressSearchButton(),
      ],
    );
  }
}
