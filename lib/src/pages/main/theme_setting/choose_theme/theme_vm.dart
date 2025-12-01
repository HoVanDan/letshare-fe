import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_card.dart';
import 'package:letshare/src/services/theme_service.dart';
import 'package:letshare/src/utils/locator.dart';

class ThemeVm extends BaseViewModel {
  ThemeType _selectedTheme = ThemeType.light;

  ThemeType get selectedTheme => _selectedTheme;

  void setChatId(String chatId) {
    // Load saved theme for this chat
    _selectedTheme = locator<ThemeService>().getThemeForChat(chatId);
    notifyListeners();
  }

  void selectTheme(ThemeType theme) {
    _selectedTheme = theme;
    notifyListeners();
  }

  @override
  Future<void> onInit() async {
    // TODO: Load saved theme preference
    // For example:
    // final savedTheme = prefs.getTheme();
    // _selectedTheme = ThemeType.values.firstWhere(
    //   (e) => e.name == savedTheme,
    //   orElse: () => ThemeType.light,
    // );
  }
}
