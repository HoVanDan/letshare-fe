import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/services/remote/code_error.dart';
import 'package:letshare/src/utils/extension.dart';

class SplashVM extends BaseViewModel {
  bool get isLogin => prefs.isLogin && prefs.appUser != null;

  Function(String languageCode)? onLoadLocale;

  @override
  void onInit() {
    getUserMe();
    messaging.initialize();
    notification.initialize();
  }

  Future<void> getUserMe() async {
    if (!prefs.isLogin) return;
    api.userServices
        ?.getUserMe()
        .then((response) async {
          if (response.success) {
            final data = response.data ?? AppUserModel();
            final lang = data.profile?.languageCode;
            if (data.isEmailVerified ?? false) {
              prefs.appUser = data;
            } else {
              appRouter.push(SigninRoute(email: data.email ?? ''));
              await 850.milliseconds;
              appRouter.push(OtpRoute(email: data.email ?? ''));
            }
            onLoadLocale?.call(lang ?? AppConstants.defaultLang);
          }
        })
        .catchError((onError) {
          final message = onError.message as String;
          showError(message.toLang ?? message);
        });
  }
}
