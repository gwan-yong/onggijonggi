import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/modal_controller.dart';
import 'package:onggijongi/widget/roommate_communication/home/shared_item_box.dart';

import 'duty_member_widget.dart';
/*

class MainHomeWidget extends StatelessWidget{
  MainHomeWidget({super.key});

  final ModalContoller controller = Get.put(ModalContoller());

  final List<Map<String, dynamic>> sharedItems = [
    {"color": Color(0xFFFFD380), "iconUrl": "assets/icons/washer.svg", "itemName": "세탁기",},
    {"color": Color(0xFFCCCCFF), "iconUrl": "assets/icons/tv.svg", "itemName": "티비"},
    {"color": Color(0xFF87ECFA), "iconUrl": "assets/icons/shower.svg", "itemName": "샤워"},
    {"color": Color(0xFFB7E454), "iconUrl": "assets/icons/parking.svg", "itemName": "주차장"},
  ];

  final List<Map<String, dynamic>> dutyMembers = [
    {
      "img": "assets/image/profile1.png",
      "name": "김영희",
      "contents": [
        {"iconUrl": "assets/icons/clean.svg", "contentName": "거실 청소", "borderOn": true},
        {"iconUrl": "assets/icons/refrigerator.svg", "contentName": "냉장고 청소", "borderOn": true},
      ],
    },
    {
      "img": "assets/image/profile2.png",
      "name": "이제호",
      "contents": [
        {"iconUrl": "assets/icons/plant.svg", "contentName": "화분", "borderOn": true},
      ],
    },
    {
      "img": "assets/image/profile3.png",
      "name": "박승민",
      "contents": [], // 아무것도 없음
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                "assets/image/star.svg",
                fit: BoxFit.cover,
              ),
            ),
            Text("당번", style: Theme.of(context).textTheme.titleLarge),
            Spacer(),
            GestureDetector(
              onTap: controller.onTapAddDutyItem,
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey), // 테두리
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 15,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 5,),
                  Text("추가"),
                ],
              ),
            ),
          ],
        ),
        ...dutyMembers.map(
              (member) => DutyMemberWidget(
            img: member['img']!,
            name: member['name']!,
            contents: member['contents'] ?? [],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                "assets/image/box.svg",
                fit: BoxFit.cover,
              ),
            ),
            Text("공용품목", style: Theme.of(context).textTheme.titleLarge),
            Spacer(),
            GestureDetector(
              onTap: controller.onTapAddSharedItem,
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey), // 테두리
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 15,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 5,),
                  Text("추가"),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10,),
        Wrap(
          spacing: 10, // 가로 간격
          runSpacing: 17, // 세로 간격
          children: sharedItems
              .map(
                (item) => SharedItemBox(
              color: item['color'],
              iconUrl: item['iconUrl'],
              itemName: item['itemName'],
            ),
          )
              .toList(),
        ),
        const SizedBox(height: 100,),

      ],
    );
  }

}*/

class MainHomeWidget extends StatelessWidget {
  MainHomeWidget({super.key});

  final ModalContoller controller = Get.put(ModalContoller());


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent, // 자식이 아닌 영역도 터치 감지
      onTap: () {
        print("화면의 다른 곳 터치됨");
      },
      child: Column(
        children: [
          // 당번 헤더
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/image/star.svg",
                  fit: BoxFit.cover,
                ),
              ),
              Text("당번", style: Theme.of(context).textTheme.titleLarge),
              Spacer(),
              GestureDetector(
                onTap: controller.onTapAddDutyItem,
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.add, size: 15, color: Colors.black),
                    ),
                    const SizedBox(width: 5),
                    Text("추가"),
                  ],
                ),
              ),
            ],
          ),
      
          // 🔹 DutyMemberWidget 반복 렌더링
         /* Obx(
                () => Column(
              children: controller.dutyMembers.map(
                    (member) => DutyMemberWidget(
                  img: member['img']!,
                  name: member['name']!,
                  contents: (member['contents'] as List<dynamic>).cast<Map<String, dynamic>>(),
                ),
              ).toList(), // map() 결과를 List로 변환해야 함
            ),
          ),*/
          Obx(() => Column(
            children: controller.dutyMembers.map((member) {
              print(member);
              return DutyMemberWidget(
                img: member['img'],
                name: member['name'],
                contents: (member['contents'] as List<dynamic>).cast<Map<String, dynamic>>(),
              );
            }).toList(),
          )),
      
          const SizedBox(height: 20),
      
          // 공용품목 헤더
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  "assets/image/box.svg",
                  fit: BoxFit.cover,
                ),
              ),
              Text("공용품목", style: Theme.of(context).textTheme.titleLarge),
              Spacer(),
              GestureDetector(
                onTap: controller.onTapAddSharedItem,
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.add, size: 15, color: Colors.black),
                    ),
                    const SizedBox(width: 5),
                    Text("추가"),
                  ],
                ),
              ),
            ],
          ),
      
          const SizedBox(height: 10),
      
          // 공용품목 리스트
          Obx(()=>
              Wrap(
                spacing: 10,
                runSpacing: 17,
                children: controller.sharedItems
                    .map(
                      (item) => SharedItemBox(
                    color: item['color'],
                    iconUrl: item['iconUrl'],
                    itemName: item['itemName'],
                  ),
                )
                    .toList(),
              ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
