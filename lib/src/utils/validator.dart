import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/generated/l10n.dart';

import 'form_field_validator_app.dart';

class Validator {
  static final notEmpty = MultiValidator([
    RequiredValidator(errorText: S.current.messageErrorRequire),
  ]);

  static final age = MultiValidator([
    RequiredValidator(errorText: S.current.messageErrorRequire),
    MinValueValidator(
      AppConstants.minAge,
      errorText: S.current.messageErrorAgeMin(AppConstants.minAge),
    ),
    MaxValueValidator(
      AppConstants.maxAge,
      errorText: S.current.messageErrorAgeMax(AppConstants.maxAge),
    ),
  ]);

  static final number = MultiValidator([
    RequiredValidator(errorText: S.current.messageErrorRequire),
    NumberValidator(errorText: S.current.messageErrorNumberInvalid),
  ]);

  static final email = MultiValidator([
    RequiredValidator(errorText: S.current.messageErrorRequire),
    EmailValidator(errorText: S.current.messageErrorEmailInvalid),
  ]);

  static final phone = MultiValidator([
    RequiredValidator(errorText: S.current.messageErrorRequire),
    // MinLengthValidator(AppConstants.minLengthPhone,
    //     errorText:
    //         S.current.message_error_phone_min_length(AppConstants.minLengthPhone)),
    // FirstZeroValidator(errorText: S.current.message_error_phone_first_zero),
    PhoneValidator(errorText: S.current.messageErrorInvalidPhoneNumber),
  ]);

  static final password = MultiValidator([
    RequiredValidator(errorText: S.current.messageErrorRequire),
    MinLengthValidator(
      AppConstants.minLengthPassword,
      errorText: S.current.messageErrorPasswordMinLength(
        AppConstants.minLengthPassword,
      ),
    ),
    PasswordValidator(errorText: S.current.messageErrorPasswordInvalid),
  ]);

  static newPassword(String value, String value2) {
    if (value.isEmpty) {
      return S.current.messageErrorRequire;
    }
    if (value.length < AppConstants.minLengthPassword) {
      return S.current.messageErrorPasswordMinLength(
        AppConstants.minLengthPassword,
      );
    }
    if (value == value2) {
      return S.current.messageErrorOldPassword;
    }
    return null;
  }

  static confirmPassword(String? value, String value2) => MatchValidator(
    errorText: S.current.messageErrorConfirmationPassword,
  ).validateMatch(value, value2);
}
