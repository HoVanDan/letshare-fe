import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';

class CreateProjectVm extends BaseViewModel {
  final projectNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final participantsController = TextEditingController();
  final locationController = TextEditingController();

  final fieldProjectName = GlobalKey<FormFieldState>();
  final fieldDescription = GlobalKey<FormFieldState>();
  final fieldParticipants = GlobalKey<FormFieldState>();

  bool isDarkTheme = false;
  List<String> uploadedImages = [];
  LayoutType selectedLayout = LayoutType.grid3x2;

  @override
  void onInit() {
    // Initialize create project page
  }

  void onToggleTheme() {
    isDarkTheme = !isDarkTheme;
    notifyListeners();
  }

  void onLocationTap() {
    // TODO: Implement location picker
  }

  void selectLayout(LayoutType layout) {
    selectedLayout = layout;
    notifyListeners();
  }

  void onImageUpload(int index) {
    // TODO: Implement image picker
  }

  void onCreateProject() {
    // TODO: Implement create project logic
  }

  @override
  void dispose() {
    projectNameController.dispose();
    descriptionController.dispose();
    participantsController.dispose();
    locationController.dispose();
    super.dispose();
  }
}
