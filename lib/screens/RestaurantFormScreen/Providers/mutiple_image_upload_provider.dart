import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MultiUploadProvider with ChangeNotifier {
  final List<File> _images = [];

  List<File> get images => _images;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImages() async {
    if (_images.length >= 10) return;

    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      _images.add(File(pickedFile.path));
      notifyListeners();
    }
  }

  void removeImage(int index) {
    _images.removeAt(index);
    notifyListeners();
  }
}