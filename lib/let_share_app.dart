import 'package:letshare/app/app_config.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/generated/l10n.dart';
import 'package:letshare/src/themes/app_theme.dart';
import 'package:letshare/src/utils/app_provider.dart';
import 'package:letshare/src/utils/locator.dart';

class LetShareApp extends StatelessWidget {
  const LetShareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppProvider(
      theme: AppTheme.lightTheme,
      locale: const Locale(AppConstants.defaultLang),
      builder: (theme, locale) {
        return MaterialApp.router(
          title: AppConfig.shared.appName,
          debugShowCheckedModeBanner: AppConfig.shared.showDebugBanner,
          theme: theme,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          locale: locale,
          builder: (context, child) {
            return MediaQuery(
              data: context.mediaQuery.copyWith(
                textScaler: TextScaler.linear(1.0),
              ),
              child: ScrollConfiguration(
                behavior: MyBehavior(),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          routerConfig: locator<AppRouter>().config(),
        );
      },
    );
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(context, child, details) {
    return child;
  }
}
