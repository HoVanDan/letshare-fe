import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/pages/authentication/change_password/change_password_page.dart';
import 'package:letshare/src/pages/authentication/forgot_password/step_1/forgot_password_01_page.dart';
import 'package:letshare/src/pages/authentication/otp/otp_page.dart';
import 'package:letshare/src/pages/authentication/signup/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/auth_guard.dart';
import 'package:letshare/src/pages/authentication/signin/signin_page.dart';
import 'package:letshare/src/pages/main/chat/list_chat_page.dart';
import 'package:letshare/src/pages/main/chat/page/chat_setting/chat_setting_page.dart';
import 'package:letshare/src/pages/main/chat/page/chat/chat_page.dart';
import 'package:letshare/src/pages/main/discovery/discovery_page.dart';
import 'package:letshare/src/pages/main/discovery/page/create_project/create_project_page.dart';
import 'package:letshare/src/pages/main/main_page.dart';
import 'package:letshare/src/pages/main/notification/notification_page.dart';
import 'package:letshare/src/pages/main/profile/profile_page.dart';
import 'package:letshare/src/pages/main/theme_setting/choose_theme/theme_page.dart';
import 'package:letshare/src/pages/main/theme_setting/review_theme/review_theme_page.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_page.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';
import 'package:letshare/src/pages/main/chat/page/group_member/group_member_page.dart';
import 'package:letshare/src/pages/main/discovery/page/discovery_project/discovery_project_page.dart';
import 'package:letshare/src/pages/main/discovery/page/view_project_detail/view_project_detail_page.dart';
import 'package:letshare/src/pages/main/profile/page/your_interest/your_interest_page.dart';
import 'package:letshare/src/pages/main/profile/page/your_information/your_information_page.dart';
import 'package:letshare/src/pages/main/profile/page/location/location_page.dart';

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
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: DiscoveryRoute.page, initial: true),
        AutoRoute(page: ListChatRoute.page),
      ],
    ),
    AutoRoute(page: ChangePasswordRoute.page),
    AutoRoute(page: NotificationRoute.page),
    AutoRoute(page: CreateProjectRoute.page),
    AutoRoute(page: ChatRoute.page),
    AutoRoute(page: ChatSettingRoute.page),
    AutoRoute(page: ThemeRoute.page),
    AutoRoute(page: ReviewThemeRoute.page),
    AutoRoute(page: ChooseLayoutRoute.page),
    AutoRoute(page: GroupMemberRoute.page),
    AutoRoute(page: DiscoveryProjectRoute.page),
    AutoRoute(page: ViewProjectDetailRoute.page),
    AutoRoute(page: YourInterestRoute.page),
    AutoRoute(page: YourInformationRoute.page),
    AutoRoute(page: LocationRoute.page),
  ];
}
