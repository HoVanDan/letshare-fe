import 'package:letshare/src/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/themes/app_theme.dart';
import 'package:letshare/src/utils/locator.dart';

typedef AppProviderBuilder = Widget Function(ThemeData theme, Locale locale);

class AppProvider extends StatefulWidget {
  const AppProvider({
    super.key,
    required this.theme,
    required this.locale,
    required this.builder,
  });

  final ThemeData theme;
  final Locale locale;
  final AppProviderBuilder builder;

  @override
  State<AppProvider> createState() => _AppProviderState();

  /// Sets the theme
  static void setTheme(BuildContext context, ThemeData newTheme) {
    final state = context.findAncestorStateOfType<_AppProviderState>();
    state?.setTheme(newTheme);
    state?.saveTheme(newTheme);
  }

  /// Returns current theme
  static ThemeData currentTheme(BuildContext context) {
    final state = context.findAncestorStateOfType<_AppProviderState>();
    return state?.theme ?? ThemeData();
  }

  /// Sets the locale
  static void setLocale(BuildContext context, Locale newLocale) {
    final state = context.findAncestorStateOfType<_AppProviderState>();
    state?.setLocale(newLocale);
    state?.saveLocale(newLocale);
  }

  /// Returns current locale
  static Locale currentLocale(BuildContext context) {
    final state = context.findAncestorStateOfType<_AppProviderState>();
    return state?.locale ?? const Locale(AppConstants.defaultLang);
  }
}

class _AppProviderState extends State<AppProvider> with WidgetsBindingObserver {
  ThemeData theme = AppTheme.lightTheme;
  Locale locale = const Locale(AppConstants.defaultLang);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getTheme();
    getLocale();
  }

  /// sets the current theme preferences
  void setTheme(ThemeData newTheme) {
    setState(() {
      theme = newTheme;
    });
  }

  /// saves the current theme preferences to the shared-preferences
  void saveTheme(ThemeData theme) async {
    final prefs = locator<SharedPrefs>();
    if (theme == AppTheme.lightTheme) {
      prefs.theme = ThemeMode.light;
    } else if (theme == AppTheme.darkTheme) {
      prefs.theme = ThemeMode.dark;
    } else {
      prefs.theme = ThemeMode.system;
    }
  }

  /// loads the current theme preferences from the shared-preferences
  Future<void> getTheme() async {
    final prefs = locator<SharedPrefs>();

    switch (prefs.theme) {
      case ThemeMode.light:
        setTheme(AppTheme.lightTheme);
        break;
      case ThemeMode.dark:
        setTheme(AppTheme.darkTheme);
        break;
      case ThemeMode.system:
        setTheme(AppTheme.lightTheme);
        break;
    }
  }

  /// sets the current theme preferences
  void setLocale(Locale newLocale) {
    setState(() {
      locale = newLocale;
    });
  }

  /// saves the current theme preferences to the shared-preferences
  void saveLocale(Locale locale) async {
    final prefs = locator<SharedPrefs>();
    prefs.locale = locale.languageCode;
  }

  /// loads the current theme preferences from the shared-preferences
  Future<void> getLocale() async {
    final prefs = locator<SharedPrefs>();
    final localeCode = prefs.locale;
    if (localeCode != null && localeCode.isNotEmpty) {
      setLocale(Locale(localeCode));
    }
  }

  @override
  void didUpdateWidget(covariant AppProvider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.theme != widget.theme) {
      setTheme(widget.theme);
    }
    if (oldWidget.locale != widget.locale) {
      setLocale(widget.locale);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return widget.builder(theme, locale);
      },
    );
  }
}
