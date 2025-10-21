import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/pages/authentication/change_password/change_password_page.dart';
import 'package:letshare/src/pages/authentication/forgot_password/step_1/forgot_password_01_page.dart';
import 'package:letshare/src/pages/authentication/otp/otp_page.dart';
import 'package:letshare/src/pages/authentication/signup/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/auth_guard.dart';
import 'package:letshare/src/pages/authentication/signin/signin_page.dart';
import 'package:letshare/src/pages/main/home/home_page.dart';
import 'package:letshare/src/pages/main/main_page.dart';
import 'package:letshare/src/pages/main/notification/notification_page.dart';
import 'package:letshare/src/pages/main/profile/profile_page.dart';
import 'package:letshare/src/pages/splash/splash_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({required AuthGuard authGuard}) : _authGuard = authGuard;
  final AuthGuard _authGuard;

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    CupertinoRoute(page: SplashRoute.page, initial: true),
    CustomRoute(
      page: SigninRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    AutoRoute(page: SignupRoute.page),
    AutoRoute(page: OtpRoute.page),
    AutoRoute(page: ForgotPassword01Route.page),
    CustomRoute(
      page: MainRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      guards: [_authGuard],
      children: [
        AutoRoute(page: HomeRoute.page, initial: true),
        AutoRoute(page: ProfileRoute.page),
      ],
    ),
    AutoRoute(page: ChangePasswordRoute.page),
    AutoRoute(page: NotificationRoute.page),
  ];
}
