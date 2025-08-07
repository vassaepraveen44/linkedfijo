import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// class ImageProviderModel with ChangeNotifier {
//   File? _image;

//   File? get image => _image;

//   Future<void> pickImage(ImageSource source) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: source);

//     if (pickedFile != null) {
//       _image = File(pickedFile.path);
//       notifyListeners();
//     }
//   }

//   void clearImage() {
//   _image = null;
//   notifyListeners();
// }
// }

// image_provider.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MainImageProvider with ChangeNotifier {
  File? _mainImage;

  File? get mainImage => _mainImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickMainImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      _mainImage = File(pickedFile.path);
      notifyListeners();
    }
  }

  void resetMainImage() {
    _mainImage = null;
    notifyListeners();
  }

  void deleteMainImage() {
    _mainImage = null;
    notifyListeners();
  }
}
