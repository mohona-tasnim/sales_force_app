import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../Custom_Widgets/GetX_Widgets/get_storage.dart';

enum ImageType {
  profile,
  lead,
  shop,
}

class ImageController extends GetxController {
  Rx<Uint8List?> profileImage = Rx<Uint8List?>(null);
  Rx<Uint8List?> leadImage = Rx<Uint8List?>(null);
  Rx<Uint8List?> shopImage = Rx<Uint8List?>(null);

  @override
  void onInit() {
    super.onInit();
    loadImageFromStorage(ImageType.profile);
    loadImageFromStorage(ImageType.lead);
    loadImageFromStorage(ImageType.shop);
  }

  void updateImage(Uint8List newImage, ImageType type) {
    final key = getImageStorageKey(type);
    getStorageData.write(key, base64Encode(newImage));
    _setImage(type, newImage);
    debugPrint("Updated Image: ${base64Encode(newImage)}");
  }

  void loadImageFromStorage(ImageType type) {
    final key = getImageStorageKey(type);
    String? base64Image = getStorageData.read(key);
    if (base64Image != null) {
      _setImage(type, base64Decode(base64Image));
      debugPrint("Image loaded from storage: $base64Image");
    }
  }

  void deleteImage(ImageType type) {
    final key = getImageStorageKey(type);
    getStorageData.remove(key);
    _setImage(type, null);
  }

  void _setImage(ImageType type, Uint8List? data) {
    switch (type) {
      case ImageType.profile:
        profileImage.value = data;
        break;
      case ImageType.lead:
        leadImage.value = data;
        break;
      case ImageType.shop:
        shopImage.value = data;
        break;
    }
  }

  String getImageStorageKey(ImageType type) {
    switch (type) {
      case ImageType.profile:
        return "profileImage";
      case ImageType.lead:
        return "leadImage";
      case ImageType.shop:
        return "shopImage";
    }
  }
}

/* class ImageController extends GetxController {
  Rx<Uint8List?> imageInByte = Rx<Uint8List?>(null);

  @override
  void onInit() {
    super.onInit();
    loadProfileImageFromStorage();
  }

  void updateProfileImage(Uint8List newImage) {
    imageInByte.value = newImage;
    String base64Image = base64Encode(newImage);
    getStorageData.write("profileImage", base64Image);
  }

  void loadProfileImageFromStorage() {
    String? base64Image = getStorageData.read("profileImage");
    if (base64Image != null) {
      imageInByte.value = base64Decode(base64Image);
    }
  }

  void deleteProfileImage() {
    imageInByte.value = null;
    getStorageData.remove("profileImage");
  }

  void updateLeadImage(Uint8List newImage) {
    imageInByte.value = newImage;
    String base64Image = base64Encode(newImage);
    getStorageData.write("leadImage", base64Image);
  }

  void loadLeadImageFromStorage() {
    String? base64Image = getStorageData.read("leadImage");
    if (base64Image != null) {
      imageInByte.value = base64Decode(base64Image);
    }
  }

  void deleteLeadImage() {
    imageInByte.value = null; // Clear the in-memory image
    getStorageData.remove("leadImage");
  }
} */
