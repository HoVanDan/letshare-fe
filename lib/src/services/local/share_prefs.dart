import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:letshare/src/models/app_user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static const String localeKey = 'locale';
  static const String themeKey = 'theme';
  static const String chatThemesKey = 'chatThemes'; // Map of chatId -> theme
  static const String accessTokenKey = 'accessToken';
  static const String refreshTokenKey = 'refreshToken';
  static const String appUserKey = 'appUser';

  SharedPreferences? _prefs;

  Future<void> initialise() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? get locale => _prefs?.getString(localeKey);
  set locale(String? locale) => _prefs?.setString(localeKey, locale ?? '');

  ThemeMode get theme {
    final themeString = _prefs?.getString(themeKey);
    switch (themeString) {
      case 'ThemeMode.light':
        return ThemeMode.light;
      case 'ThemeMode.dark':
        return ThemeMode.dark;
      case 'ThemeMode.system':
        return ThemeMode.system;
      default:
        return ThemeMode.system;
    }
  }

  set theme(ThemeMode mode) =>
      _prefs?.setString(themeKey, mode.toString().split('.').last);

  String? get chatThemes => _prefs?.getString(chatThemesKey);
  set chatThemes(String? themesJson) =>
      _prefs?.setString(chatThemesKey, themesJson ?? '{}');

  String? get accessToken {
    if (_prefs?.containsKey(accessTokenKey) ?? false) {
      return _prefs?.getString(accessTokenKey);
    } else {
      return null;
    }
  }

  set accessToken(String? token) {
    _prefs?.setString(accessTokenKey, token ?? '');
  }

  bool get isLogin => accessToken?.isNotEmpty ?? false;

  String? get refreshToken {
    if (_prefs?.containsKey(refreshTokenKey) ?? false) {
      return _prefs?.getString(refreshTokenKey);
    } else {
      return null;
    }
  }

  set refreshToken(String? token) {
    _prefs?.setString(refreshTokenKey, token ?? '');
  }

  AppUserModel? get appUser {
    try {
      if (_prefs?.containsKey(appUserKey) ?? false) {
        final json = jsonDecode(_prefs?.getString(appUserKey) ?? '');
        return AppUserModel.fromJson(json);
      } else {
        return null;
      }
    } catch (_) {
      return null;
    }
  }

  set appUser(AppUserModel? user) {
    _prefs?.setString(appUserKey, jsonEncode(user?.toJson()));
  }

  void removeSession() {
    _prefs?.remove(accessTokenKey);
    _prefs?.remove(refreshTokenKey);
    _prefs?.remove(appUserKey);
  }
}
