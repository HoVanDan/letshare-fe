import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_card.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_config.dart';
import 'package:letshare/src/services/theme_service.dart';
import 'package:letshare/src/utils/locator.dart';

class ReviewThemeVm extends BaseViewModel {
  String _chatId = '';
  ThemeType _currentTheme = ThemeType.light;
  bool _isTyping = false;
  final _themeService = locator<ThemeService>();

  ThemeType get currentTheme => _currentTheme;
  bool get isTyping => _isTyping;

  void setChatId(String chatId) {
    _chatId = chatId;
  }

  void setTheme(ThemeType theme) {
    _currentTheme = theme;
    notifyListeners();
  }

  Future<void> saveTheme() async {
    if (_chatId.isNotEmpty) {
      await _themeService.saveThemeForChat(_chatId, _currentTheme);
    }
  }

  String getThemeName() {
    return ThemeConfig.getThemeName(_currentTheme);
  }

  @override
  Future<void> onInit() async {
    // Simulate typing indicator after 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      _isTyping = true;
      notifyListeners();

      // Hide typing after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        _isTyping = false;
        notifyListeners();
      });
    });
  }
}
