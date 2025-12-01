import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_vm.dart';

class YourInformationVm extends BaseViewModel {
  final firstNameController = TextEditingController(text: 'Kien');
  final lastNameController = TextEditingController(text: 'Kien');
  final locationController = TextEditingController(
    text: 'Cau Giay, Hanoi, Vietnam',
  );

  String? avatarImagePath;

  Future<void> pickImage() async {
    // TODO: Implement image picker
    // final ImagePicker picker = ImagePicker();
    // final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    // if (image != null) {
    //   avatarImagePath = image.path;
    //   notifyListeners();
    // }
  }

  void selectLocation() {
    // TODO: Navigate to location picker
  }

  @override
  void onInit() {
    // Initialize your information page
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    locationController.dispose();
    super.dispose();
  }
}
