import 'package:json_annotation/json_annotation.dart';

enum AuthTypeError {
  @JsonValue('EMAIL_UNCONFIRMED')
  emailUnconfirmed,
  @JsonValue('USERNAME_ALREADY_EXISTS')
  usernameAlreadyExists,
}
