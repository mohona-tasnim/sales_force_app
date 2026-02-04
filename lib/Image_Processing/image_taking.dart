import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../Custom_Widgets/GetX_Widgets/show_snackbar.dart';
import 'image_data_controller.dart';

File? croppedImageFile;
String base64Image = '';
Uint8List? imageInByte;
final ImagePicker imagePicker = ImagePicker();

void takingImage(ImageSource source, ImageType type) async {
  try {
    final pickedFile = await imagePicker.pickImage(
      source: source,
      imageQuality: 100,
    );
    if (pickedFile != null) {
      cropTakenImage(pickedFile.path, type);
    }
  } catch (e) {
    getShowSnackBarAlart(
        isSuccessed: true,
        messageText: "Error picking image, please try again!");
  }
}

void cropTakenImage(String filePath, ImageType type) async {
  try {
    File? cropped = await ImageCropper().cropImage(
      sourcePath: filePath,
      compressFormat: ImageCompressFormat.jpg,
      maxHeight: 250,
      maxWidth: 250,
      compressQuality: 100,
      aspectRatio: const CropAspectRatio(ratioX: 1.0, ratioY: 1.0),
    );
    if (cropped != null) {
      List<int> bytesImage = await cropped.readAsBytes();
      Uint8List imageInByte = Uint8List.fromList(bytesImage);
      final ImageController imageController = Get.find<ImageController>();
      imageController.updateImage(imageInByte, type);
    }
  } catch (e) {
    getShowSnackBarAlart(
        isSuccessed: true,
        messageText: "Error cropping image, please try again!");
  }
}

Widget showingImageBottomSheet(var context, ImageType type) {
  return Container(
    height: 140,
    margin: const EdgeInsets.all(16),
    child: Column(
      children: [
        Container(
          height: 90,
          width: Get.width,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          decoration: BoxDecoration(
            //gradient: gradientColors,
            borderRadius: BorderRadius.circular(5),
            color: Colors.black.withOpacity(0.7),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              makeOptions(() {
                Navigator.pop(context);
                takingImage(ImageSource.camera, type);
              }, Icons.camera_alt_outlined, "Take a photo"),
              Divider(thickness: 1, color: Colors.grey.shade600),
              makeOptions(() {
                Navigator.pop(context);
                takingImage(ImageSource.gallery, type);
              }, Icons.image_outlined, "Choose from gallery"),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            height: 40,
            width: Get.width,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            margin: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              // gradient: gradientColors,
              borderRadius: BorderRadius.circular(5),
              color: Colors.black.withOpacity(0.7),
            ),
            child: const Center(
              child: Text(
                "Cancel",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        )
      ],
    ),
  );
}

makeOptions(Function() onTap, IconData icon, String text) {
  return GestureDetector(
    onTap: onTap,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(
          width: 16,
        ),
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ],
    ),
  );
}
