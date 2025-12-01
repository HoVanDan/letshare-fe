import 'package:letshare/src/base/base_vm.dart';

class ChatSettingVm extends BaseViewModel {
  String _chatId = '';
  String get chatId => _chatId;

  String _chatTitle = '';
  String get chatTitle => _chatTitle;

  String? _chatAvatar;
  String? get chatAvatar => _chatAvatar;

  String _projectName = 'Traveling & feeling nature';
  String get projectName => _projectName;

  @override
  void onInit() {
    notifyListeners();
  }

  void initChatSetting({
    required String chatId,
    required String title,
    String? avatar,
  }) {
    _chatId = chatId;
    _chatTitle = title;
    _chatAvatar = avatar;
    notifyListeners();
  }
}
