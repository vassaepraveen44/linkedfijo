import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UserDetailsProvider extends ChangeNotifier {
  String _name = "";
  String _contactno = "";
  String _age = "";
  String? _imagePath;

  String get name => _name;
  String get contactno => _contactno;
  String get age => _age;
  String? get imagePath => _imagePath;

  setname(String value) {
    _name = value;
    notifyListeners();
  }

  setcontactno(String value) {
    _contactno = value;
    notifyListeners();
  }

  setgender(String value) {
    _age = value;
    notifyListeners();
  }

  Future<void> showImagePickerBottomSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 150,
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Take Photo'),
                onTap: () async {
                  Navigator.pop(context);
                  await pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  await pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        imageQuality: 80,
      );
      
      if (image != null) {
        _imagePath = image.path;
        notifyListeners();
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  
}
