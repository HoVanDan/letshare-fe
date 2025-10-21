import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/utils/locator.dart';
import 'package:auto_route/auto_route.dart';

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final sharedPrefs = locator<SharedPrefs>();

    if (!sharedPrefs.isLogin) {
      resolver.redirectUntil(SigninRoute());
      return;
    }

    final appUser = sharedPrefs.appUser;
    final isMissingData = [
      appUser?.id,
    ].any((field) => field == null);

    if (isMissingData && resolver.route.name != SigninRoute.name) {
      resolver.redirectUntil(SigninRoute());
      return;
    }

    resolver.next(true);
  }
}
