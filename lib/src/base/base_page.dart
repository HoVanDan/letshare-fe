import 'package:auto_route/auto_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/components/snack_bar/app_snack_bar.dart';
import 'package:letshare/src/components/snack_bar/top_snack_bar.dart';
import 'package:letshare/src/components/widget/app_loading.dart';
import 'package:letshare/src/components/widget/page_error.dart';
import 'package:letshare/src/services/firebase/messaging_service.dart';
import 'package:letshare/src/utils/locator.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'base_vm.dart';

mixin MixinBasePage<T extends BaseViewModel> {
  late T _provider;

  T get provider => _provider;

  @protected
  T create();

  @protected
  void initialise(BuildContext context);

  Widget builder(Widget Function() builder) => ChangeNotifierProvider<T>(
    create: (context) {
      _provider = create();

      _provider.onShowLoading = () {
        AppLoading.show(context);
      };

      _provider.onHideLoading = () {
        Navigator.of(context).pop();
      };

      _provider.onShowInfo = (message) {
        showTopSnackBar(context, AppSnackBar.info(message: message));
      };

      _provider.onShowWarning = (message) {
        showTopSnackBar(context, AppSnackBar.warning(message: message));
      };

      _provider.onShowSuccess = (message) {
        showTopSnackBar(context, AppSnackBar.success(message: message));
      };

      _provider.onShowError = (message) {
        showTopSnackBar(context, AppSnackBar.error(message: message));
      };

      _provider.onLogOut = (countryCode) {
        _provider.prefs.removeSession();
        // Delete device token
        locator<MessagingService>().deleteDeviceToken;
        // Logout from firebase
        FirebaseAuth.instance.signOut();
        // Revenue cat logout
        Purchases.logOut();
        // Push to sign in page
        context.router.pushAndPopUntil(SigninRoute(), predicate: (_) => false);
      };

      initialise(context);

      return _provider;
    },
    child: Consumer<T>(
      builder: (context, provider, _) {
        _provider = provider;

        Widget state() {
          switch (provider.state) {
            case ChangeState.clone:
              return Container(child: builder.call());
            case ChangeState.blank:
              return const Scaffold();
            case ChangeState.loading:
              return const AppLoading();
            case ChangeState.serverError:
              return const PageError();
            case ChangeState.page:
              return builder.call();
          }
        }

        return VisibilityDetector(
          onVisibilityChanged: (info) {
            if (info.visibleFraction >= 1) {
              try {
                _provider.appear();
              } catch (_) {}
            } else if (info.visibleFraction <= 0) {
              try {
                _provider.disAppear();
              } catch (_) {}
            }
          },
          key: Key(T.toString()),
          child: GestureDetector(
            child: state(),
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
            },
          ),
        );
      },
    ),
  );
}
