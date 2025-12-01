import 'package:letshare/src/base/base_vm.dart';

class ViewProjectDetailVm extends BaseViewModel {
  String? imageUrl;
  String? title;
  String? description;
  String? distance;
  String? members;
  int? matchPercentage;

  void setProjectData({
    required String imageUrl,
    required String title,
    required String description,
    required String distance,
    required String members,
    required int matchPercentage,
  }) {
    this.imageUrl = imageUrl;
    this.title = title;
    this.description = description;
    this.distance = distance;
    this.members = members;
    this.matchPercentage = matchPercentage;
    notifyListeners();
  }

  @override
  void onInit() {
    // Initialize view project detail page
  }

  void onJoinChat() {
    // TODO: Implement join chat functionality
    print('Join chat pressed');
  }
}
