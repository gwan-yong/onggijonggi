import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onggijongi/controller/search_house_controller.dart';
import 'package:onggijongi/screen/house_search_result_screen.dart';
import 'package:onggijongi/theme/app_colors.dart';
import 'package:onggijongi/widget/custom_button/basic_button.dart';
import 'package:onggijongi/widget/search_house/search_address_widget.dart';
import 'package:onggijongi/widget/search_house/search_detail_widget.dart';
import 'package:onggijongi/widget/search_house/search_price_widget.dart';

class SearchHouseScreen extends StatefulWidget {
  const SearchHouseScreen({super.key});

  State<SearchHouseScreen> createState() => _SearchHouseScreenState();
}

class _SearchHouseScreenState extends State<SearchHouseScreen> {
  @override
  void initState() {
    super.initState();
    Get.put(SearchHouseContoller());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 34,
            top: 54,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 30,
                ),
                child: Text(
                  '조건의 맞는 쉐어하우스를 찾아보세요',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
              const SizedBox(height: 20),
              SearchAddressWidget(),
              SearchPriceWidget(),
              SearchDetailWidget(),
              const SizedBox(height: 20),
              BasicButton(
                onPressed: () {
                  SearchHouseContoller.to.searchHousePrint();
                  SearchHouseContoller.to.searchHouses();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HouseSearchResultScreen()),
                  );
                },
                buttonText: "검색",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
