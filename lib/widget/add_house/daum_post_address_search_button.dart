import 'package:daum_postcode_search/data_model.dart';
import 'package:flutter/material.dart';
import 'package:onggijongi/controller/add_house_controller.dart';
import 'package:onggijongi/screen/daum_post_search_screen.dart';

import '../../theme/app_colors.dart';

class DaumPostAddressSearchButton extends StatefulWidget {
  DaumPostAddressSearchButton({Key? key});

  @override
  _DaumPostAddressSearchButtonState createState() => _DaumPostAddressSearchButtonState();
}

class _DaumPostAddressSearchButtonState extends State<DaumPostAddressSearchButton> {
  DataModel? _daumPostcodeSearchDataModel;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Visibility(
                visible: _daumPostcodeSearchDataModel != null,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Text('입력된 주소'),
                      SizedBox(height: 10,),
                      Text(_daumPostcodeSearchDataModel?.address ?? "",style: Theme.of(context).textTheme.displayMedium,),
                      SizedBox(height: 10,),
                      Text('상세 주소'),
                      SizedBox(height: 10,),
                      TextField(
                        controller: AddHouseController.to.detailAddressController,
                        textAlign: TextAlign.center,
                        showCursor: false,
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            AddHouseController.to.enableButton();
                          } else {
                            AddHouseController.to.disableButton();
                          }
                        },
                        decoration: InputDecoration(
                          hintText: "상세주소",
                          hintStyle: TextStyle(color: AppColors.textGreyColor),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  try {
                    DataModel model = await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => DaumPostSearchScreen(),
                      ),
                    );
                    if (model.address.isNotEmpty) {
                      // 1️⃣ 상태 업데이트
                      setState(() {
                        _daumPostcodeSearchDataModel = model;
                      });

                      // 2️⃣ 컨트롤러에 값 전달
                      AddHouseController.to.AddressSet(model.sido,model.sigungu,model.bname,);
                    }
                  } catch (error) {
                    print(error);
                  }
                },
                icon: Icon(Icons.search),
                label: Text("주소 검색"),
              ),
            ],
          ),
        ),
    );
  }
}
