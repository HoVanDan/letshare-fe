import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/widgets/theme_config.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/utils/locator.dart';

class ThemeService extends ChangeNotifier {
  final _prefs = locator<SharedPrefs>();

  // Map of chatId -> ThemeType for per-chat themes
  Map<String, ThemeType> _chatThemes = {};

  // Current active chat theme (for UI rendering)
  String? _activeChatId;
  ThemeType _activeTheme = ThemeType.light;
  ThemeConfig _activeThemeConfig = ThemeConfig.light;

  // Initialize themes from preferences
  void initialize() {
    final savedThemesJson = _prefs.chatThemes;
    if (savedThemesJson != null && savedThemesJson.isNotEmpty) {
      try {
        final Map<String, dynamic> decoded = jsonDecode(savedThemesJson);
        _chatThemes = decoded.map(
          (key, value) => MapEntry(key, _getThemeTypeFromString(value)),
        );
      } catch (e) {
        _chatThemes = {};
      }
    }
  }

  // Set active chat (call when entering a chat)
  void setActiveChatId(String chatId) {
    _activeChatId = chatId;
    _activeTheme = _chatThemes[chatId] ?? ThemeType.light;
    _activeThemeConfig = ThemeConfig.getConfig(_activeTheme);
    notifyListeners();
  }

  // Get theme for specific chat
  ThemeType getThemeForChat(String chatId) {
    return _chatThemes[chatId] ?? ThemeType.light;
  }

  // Get current active theme
  ThemeType get currentTheme => _activeTheme;
  String? get activeChatId => _activeChatId;

  // Get current theme configuration
  ThemeConfig get config => _activeThemeConfig;

  // Save theme for specific chat
  Future<void> saveThemeForChat(String chatId, ThemeType theme) async {
    _chatThemes[chatId] = theme;

    // Update active theme if this is the active chat
    if (_activeChatId == chatId) {
      _activeTheme = theme;
      _activeThemeConfig = ThemeConfig.getConfig(theme);
    }

    // Save to preferences
    final themesMap = _chatThemes.map(
      (key, value) => MapEntry(key, value.name),
    );
    _prefs.chatThemes = jsonEncode(themesMap);
    notifyListeners();
  }

  // Reload theme for active chat
  void reloadActiveTheme() {
    if (_activeChatId != null) {
      _activeTheme = _chatThemes[_activeChatId] ?? ThemeType.light;
      _activeThemeConfig = ThemeConfig.getConfig(_activeTheme);
      notifyListeners();
    }
  }

  // ===== Convenient getter methods for colors =====

  // Message bubble colors
  Color getSenderBubbleColor() => _activeThemeConfig.primaryMessageColor;
  Color getReceiverBubbleColor() => _activeThemeConfig.secondaryMessageColor;

  // Text colors
  Color getSenderTextColor() => _activeThemeConfig.primaryTextColor;
  Color getReceiverTextColor() => _activeThemeConfig.secondaryTextColor;
  Color getHeaderTextColor() => _activeThemeConfig.headerTextColor;
  Color getHintTextColor() => _activeThemeConfig.hintTextColor;
  Color getTimeTextColor() => _activeThemeConfig.timeTextColor;

  // Background colors
  Color getBackgroundColor() => _activeThemeConfig.backgroundColor;
  Color getHeaderBackgroundColor() => _activeThemeConfig.headerBackgroundColor;
  Color getInputBackgroundColor() => _activeThemeConfig.inputBackgroundColor;

  // Button colors
  Color getSendButtonColor() => _activeThemeConfig.sendButtonColor;
  Color getCloseButtonBackgroundColor() =>
      _activeThemeConfig.closeButtonBackgroundColor;
  Color getCloseButtonIconColor() => _activeThemeConfig.closeButtonIconColor;

  // Border and divider colors
  Color getBorderColor() => _activeThemeConfig.borderColor;
  Color getDividerBackgroundColor() =>
      _activeThemeConfig.dividerBackgroundColor;
  Color getDividerTextColor() => _activeThemeConfig.dividerTextColor;

  ThemeType _getThemeTypeFromString(String theme) {
    switch (theme.toLowerCase()) {
      case 'dark':
        return ThemeType.dark;
      case 'letshare':
        return ThemeType.letshare;
      default:
        return ThemeType.light;
    }
  }
}
