import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/services/remote/code_error.dart';
import 'package:letshare/src/services/remote/response/auth_response.dart';
import 'package:letshare/src/base/base_vm.dart';

class SigninVM extends BaseViewModel {
  SigninVM({this.email});
  final String? email;

  final fieldEmail = GlobalKey<FormFieldState>();
  final fieldPassword = GlobalKey<FormFieldState>();
  bool get _validateEmail => fieldEmail.currentState?.validate() ?? false;
  bool get _validatePassword => fieldPassword.currentState?.validate() ?? false;

  bool isValidated = false;

  @override
  void onInit() {
    if (email != null) {
      fieldEmail.currentState?.didChange(email);
    }
  }

  void onChangeValidate([String? value]) {
    isValidated = _validateEmail && _validatePassword;
    notifyListeners();
  }

  Future<void> submitSignin() async {
    isSaved = true;
    notifyListeners();
    FocusManager.instance.primaryFocus?.unfocus();

    try {
      final response = await api.authServices?.signin({
        'email': fieldEmail.currentState?.value,
        'password': fieldPassword.currentState?.value,
      });

      final data = response?.data ?? AuthResponse();

      if (response?.success ?? false) {
        prefs.accessToken = data.accessToken;

        if (data.user?.isEmailVerified ?? false) {
          prefs.appUser = data.user;
          appRouter.pushAndPopUntil(MainRoute(), predicate: (route) => false);
        } else {
          appRouter.push(OtpRoute(email: data.user?.email ?? ''));
        }
      }
    } catch (error) {
      final onError = error as DioException;
      final message = onError.message as String;
      showError(message.toLang ?? message);
    } finally {
      isSaved = false;
      notifyListeners();
    }
  }
}
