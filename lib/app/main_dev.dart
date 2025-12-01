import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:letshare/app/app_config.dart';
import 'package:letshare/let_share_app.dart';
import 'package:letshare/firebase_options.dart';
import 'package:letshare/src/constants/app_base_url.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/services/theme_service.dart';
import 'package:letshare/src/utils/locator.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {}

void main() {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      // Init env (try dev file first and fall back to default .env)
      try {
        await dotenv.load(fileName: '.env.dev');
      } catch (e) {
        // If .env.dev isn't available on the device/environment, fall back to .env
        debugPrint('dotenv: .env.dev not found or failed to load: $e — falling back to .env');
        try {
          await dotenv.load(fileName: '.env');
        } catch (e2) {
          debugPrint('dotenv: failed loading fallback .env as well: $e2');
        }
      }
      // App configuration
      AppConfig.create(
        appName: "Let Share dev",
        baseUrl: AppBaseUrl.baseUrl,
        baseSocketUrl: AppBaseUrl.socketUrl,
        flavor: Flavor.dev,
      );

      // Set status bar color
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppColor.primaryText,
          systemNavigationBarDividerColor: AppColor.primaryText,
        ),
      );

      // Set app orientation
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      // Set provider
      Provider.debugCheckInvalidValueType = null;

      WidgetsFlutterBinding.ensureInitialized();

      // Init locator
      setUpInjector();

      // Init shared prefs
      await locator<SharedPrefs>().initialise();

      // Init theme service
      locator<ThemeService>().initialize();

      // Firebase config
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // Set firebase background message
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      // Set default locale messages FR
      setLocaleMessages('fr', FrMessages());
      setLocaleMessages('fr_short', FrShortMessages());

      // Set default locale messages EN
      setLocaleMessages('en', EnMessages());
      setLocaleMessages('en_short', EnShortMessages());

      // run app
      runApp(const LetShareApp());
    },
    (error, stack) {
      // Print both error and stack so it's clear where exceptions come from
      debugPrint('Uncaught error during app init: $error');
      debugPrint('$stack');
    },
  );
}
