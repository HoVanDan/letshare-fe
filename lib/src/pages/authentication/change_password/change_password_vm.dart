import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/services/remote/code_error.dart';

class ChangePasswordVM extends BaseViewModel {
  final fieldOldPassword = GlobalKey<FormFieldState>();
  final fieldNewPassword = GlobalKey<FormFieldState>();
  final fieldConfirmPassword = GlobalKey<FormFieldState>();

  bool get _valiOldPassword =>
      fieldOldPassword.currentState?.validate() ?? false;
  bool get _valiNewPassword =>
      fieldNewPassword.currentState?.validate() ?? false;
  bool get _valiConfirmPassword =>
      fieldConfirmPassword.currentState?.validate() ?? false;

  bool isValidated = false;

  Function(String? email)? onSuccess;

  @override
  void onInit() {}

  void onChangeValidate([String? value]) {
    isValidated = _valiOldPassword && _valiNewPassword && _valiConfirmPassword;
    notifyListeners();
  }

  Future<void> submit() async {
    isLoading = true;
    notifyListeners();
    FocusManager.instance.primaryFocus?.unfocus();
    final body = {
      'currentPassword': fieldOldPassword.currentState?.value,
      'newPassword': fieldNewPassword.currentState?.value,
    };
    api.authServices
        ?.changePassword(body)
        .then((response) {
          if (response.success) {
            final email = prefs.appUser?.email;
            prefs.removeSession();
            onSuccess?.call(email);
          }
        })
        .catchError((onError) {
          final message = onError.message as String;
          showError(message.toLang ?? message);
        })
        .whenComplete(() {
          isLoading = false;
          notifyListeners();
        });
  }
}
