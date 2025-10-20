import 'package:daum_postcode_search/widget.dart';
import 'package:flutter/material.dart';
import 'package:onggijongi/theme/app_colors.dart';
import 'package:onggijongi/widget/custom_button/previous_button.dart';

class DaumPostSearchScreen extends StatefulWidget {
  @override
  _DaumPostSearchScreenState createState() => _DaumPostSearchScreenState();
}

class _DaumPostSearchScreenState extends State<DaumPostSearchScreen> {
  bool _isError = false;
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    DaumPostcodeSearch daumPostcodeSearch = DaumPostcodeSearch(
      onConsoleMessage: (_, message) => print(message),
      onReceivedError: (controller, request, error) => setState(() {
        _isError = true;
        errorMessage = error.description;
      }),
    );

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Container(
        child: Column(
          children: [
            SizedBox(height: 54),
            Stack(
              children: [
                Container(height: 60),
                Positioned.fill(
                  child: Center(
                    child: Text(
                      '주소 찾기',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ),
                ),
                Positioned(
                  child: PreviousButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
            Expanded(child: daumPostcodeSearch),
            Visibility(
              visible: _isError,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(errorMessage ?? ""),
                  ElevatedButton(
                    child: Text("Refresh"),
                    onPressed: () {
                      daumPostcodeSearch.controller?.reload();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
