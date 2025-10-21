import 'package:letshare/src/generated/l10n.dart';

const int permissionDenied = 403;
const int accessTokenIsInvalid = 401;
const String tokenExpired = 'Unauthorized--';
const int internalServerError = 500;
const String accessTokenInvalid = 'ACCESS_TOKEN_INVALID';
const String requestNotFound = 'REQUEST_NOT_FOUND';
const String userNotFound = 'USER_NOT_FOUND';
const String passwordIncorrect = 'PASSWORD_INCORRECT';
const String emailUnconfirmed = 'EMAIL_UNVERIFIED';
const String zeroResults = 'ZERO_RESULTS';
const String emailAlreadyExists = 'EMAIL_ALREADY_EXISTS';
const String usernameAlreadyExists = 'USERNAME_ALREADY_EXISTS';
const String emailNotFound = 'EMAIL_NOT_FOUND';

extension StringCodeExt on String {
  String? get valueError {
    switch (this) {
      case accessTokenInvalid:
        return accessTokenInvalid;
    }
    return this;
  }

  String? get toLang {
    switch (this) {
      case accessTokenInvalid:
        return S.current.errorCodeAccessTokenInvalid;
      case zeroResults:
        return S.current.txtNoResultFound;
      case emailAlreadyExists:
        return S.current.errorCodeEmailAlreadyExists;
      case usernameAlreadyExists:
        return S.current.errorCodeUsernameAlreadyExists;
      case emailUnconfirmed:
        return S.current.errorCodeEmailUnconfirmed;
    }
    return this;
  }
}
