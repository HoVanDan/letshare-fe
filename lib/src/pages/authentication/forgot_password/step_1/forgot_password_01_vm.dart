import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/services/remote/code_error.dart';

class ForgotPassword01VM extends BaseViewModel {
  final fieldEmail = GlobalKey<FormFieldState>();
  get _validateEmail => fieldEmail.currentState?.validate() ?? false;

  bool isValidated = false;

  @override
  void onInit() {}

  void onChangeValidate([String? value]) {
    isValidated = _validateEmail;
    notifyListeners();
  }

  // Forgot Password method
  Future<void> submitForgot() async {
    FocusManager.instance.primaryFocus?.unfocus();
    isSaved = true;
    notifyListeners();
    final body = {'email': fieldEmail.currentState?.value};
    api.authServices
        ?.forgotPassword(body)
        .then((response) {
          if (response.success) {}
        })
        .catchError((onError) {
          final message = onError.message as String;
          showError(message.toLang ?? message);
        })
        .whenComplete(() {
          isSaved = false;
          notifyListeners();
        });
  }
}
