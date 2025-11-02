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

  XFile? selectedImage;

  Future getGalleryImage() async {
    var image = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      selectedImage = image;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 30),
          child: Text(
            "마지막으로 프로필 사진만 올려주시면 끝이에요!",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: getGalleryImage,
          child:
          selectedImage == null ?
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey[200],
                child: Icon(
                  Icons.camera_alt,
                  size: 40,
                  color: Colors.grey,
                ),
              ) :
              CircleAvatar(
                backgroundImage: FileImage(File(selectedImage!.path)),
                radius: 60,
              )
          ,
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