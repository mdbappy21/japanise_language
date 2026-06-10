import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  final TextEditingController nameTEController =
  TextEditingController();

  File? selectedImage;

  Future<void> pickImage() async {
    final XFile? image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      selectedImage = File(image.path);
      update();
    }
  }

  Future<void> updateProfile() async {
    try {
      // Upload image to Firebase Storage
      // Get image url
      // Update Firestore user document

      Get.snackbar(
        'Success',
        'Profile updated successfully',
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    }
  }

  @override
  void onClose() {
    nameTEController.dispose();
    super.onClose();
  }
}