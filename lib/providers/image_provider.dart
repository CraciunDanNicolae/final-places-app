import 'dart:io';

import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';

class ImageProvider extends StateNotifier<File?> {
  ImageProvider() : super(null);
  void takeImage() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 170,
    );
    if (pickedImage == null) {
      return;
    }
    state = File(pickedImage.path);
  }

  void chooseImage() async {
    final imagePicker = ImagePicker();
    final chossenImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      imageQuality: 85,
    );
    if (chossenImage == null) {
      return;
    }
    state = File(chossenImage.path);
  }

  void resetImage() {
    state = null;
  }
}

final imageProvider = StateNotifierProvider<ImageProvider, File?>(
  (ref) => ImageProvider(),
);
