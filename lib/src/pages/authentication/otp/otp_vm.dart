import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/services/remote/code_error.dart';

class OtpVM extends BaseViewModel {
  OtpVM({required this.email});
  final String email;

  TextEditingController verifyCodeController = TextEditingController();

  Duration expireDuration = const Duration(minutes: 5);
  bool isValidated = false;

  @override
  void onInit() {
    verifyCodeController.addListener(onChangeValidate);
    api.authServices?.sendEmailVerification({'email': email});
    startTimer();
  }

  void onChangeValidate([String? value]) {
    isValidated = verifyCodeController.text.length == AppConstants.lengthOtp;
    notifyListeners();
  }

  void startTimer() {
    expireDuration = const Duration(minutes: 5);
    notifyListeners();
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (expireDuration.inSeconds == 0) {
        timer.cancel();
      } else {
        expireDuration = Duration(seconds: expireDuration.inSeconds - 1);
        notifyListeners();
      }
    });
  }

  // Resend Code method
  Future<void> resendCode() async {
    if (expireDuration.inSeconds == 0) {
      startTimer();
      final body = {'email': email};
      api.authServices
          ?.sendEmailVerification(body)
          .then((response) {
            if (response.success) {}
          })
          .catchError((onError) {
            final message = onError.message as String;
            showError(message.toLang ?? message);
          });
    }
  }

  Future<void> verifyCodeAndGetUser() async {
    FocusManager.instance.primaryFocus?.unfocus();
    isSaved = true;
    notifyListeners();

    try {
      final body = {'email': email, 'code': verifyCodeController.text};

      final verifyResponse = await api.authServices?.verifyCode(body);
      if (verifyResponse?.success ?? false) {
        final userResponse = await api.userServices?.getUserMe();
        if (userResponse?.success ?? false) {
          prefs.appUser = userResponse?.data ?? AppUserModel();
          appRouter.pushAndPopUntil(MainRoute(), predicate: (route) => false);
        }
      }
    } catch (e) {
      final onError = e as DioException;
      final message = onError.message as String;
      showError(message.toLang ?? message);
    } finally {
      isSaved = false;
      notifyListeners();
    }
  }
}
