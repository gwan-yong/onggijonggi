import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../controller/sing_up_controller.dart';

class ProfilePhotoWidget extends StatefulWidget {
  const ProfilePhotoWidget({super.key});

  @override
  State<ProfilePhotoWidget> createState() => _ProfilePhotoWidgetState();

}

class _ProfilePhotoWidgetState extends State<ProfilePhotoWidget> {

  File? selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery, // 갤러리 선택
      maxWidth: 600,
    );

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
      SingUpController.to.enableButton();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "마지막으로 \n 프로필 사진만 올려주시면 끝이에요!",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: _pickImage,
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.grey[200],
            backgroundImage:
            selectedImage != null ? FileImage(selectedImage!) : null,
            child: selectedImage == null
                ? const Icon(
              Icons.camera_alt,
              size: 40,
              color: Colors.grey,
            )
                : null,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "사진을 탭하여 선택",
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ],
    );
  }
}