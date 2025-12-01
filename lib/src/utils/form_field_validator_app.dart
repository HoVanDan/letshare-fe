import 'package:intl/intl.dart';

/// same function signature as FormTextField's validator;
typedef FormFieldValidator<T> = T? Function(T? value);

abstract class FieldValidator<T> {
  /// the errorText to display when the validation fails
  FieldValidator(this.errorText);

  final String errorText;

  /// checks the input against the given conditions
  bool isValid(T value);

  /// call is a special function that makes a class callable
  /// returns null if the input is valid otherwise it returns the provided error errorText
  String? call(T value) {
    return isValid(value) ? null : errorText;
  }
}

abstract class TextFieldValidator extends FieldValidator<String?> {
  TextFieldValidator(super.errorText);

  // return false if you want the validator to return error
  // message when the value is empty.
  bool get ignoreEmptyValues => true;

  @override
  String? call(String? value) {
    return (ignoreEmptyValues && (value?.isEmpty ?? true))
        ? null
        : super.call(value);
  }

  /// helper function to check if an input matches a given pattern
  bool hasMatch(String pattern, String input, {bool caseSensitive = true}) =>
      RegExp(pattern, caseSensitive: caseSensitive).hasMatch(input);
}

class RequiredValidatorDropDown<T> extends TextFieldValidator {
  RequiredValidatorDropDown({required T errorText}) : super('');

  @override
  bool get ignoreEmptyValues => false;

  @override
  bool isValid(String? value) {
    return value?.isNotEmpty ?? false;
  }

  @override
  String? call(String? value) {
    return isValid(value) ? null : errorText;
  }
}

class RequiredValidator extends TextFieldValidator {
  RequiredValidator({required String errorText}) : super(errorText);

  @override
  bool get ignoreEmptyValues => false;

  @override
  bool isValid(String? value) {
    return value?.trim().isNotEmpty == true;
  }

  @override
  String? call(String? value) {
    return isValid(value) ? null : errorText;
  }
}

class MinValueValidator extends TextFieldValidator {
  final num min;

  MinValueValidator(this.min, {required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) {
    try {
      final numericValue = num.parse(value!);
      return numericValue >= min;
    } catch (_) {
      return false;
    }
  }
}

class MaxValueValidator extends TextFieldValidator {
  final num max;
  MaxValueValidator(this.max, {required String errorText}) : super(errorText);
  @override
  bool isValid(String? value) {
    try {
      final numericValue = num.parse(value!);
      return numericValue <= max;
    } catch (_) {
      return false;
    }
  }
}

class NumberValidator extends TextFieldValidator {
  NumberValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) {
    try {
      num.parse(value!);
      return true;
    } catch (_) {
      return false;
    }
  }
}

class SpecialCharsValidator extends TextFieldValidator {
  /// regex pattern to validate special inputs.
  final Pattern _specialRegex = r"[\'^£$%!&*()}{@#~?><>,.|=_+¬-]";

  SpecialCharsValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(_specialRegex.toString(), value!, caseSensitive: false);
}

class CapitalLetterValidator extends TextFieldValidator {
  /// regex pattern to validate capital letter inputs.
  final Pattern _capitalRegex = r"[A-Z]+";

  CapitalLetterValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(_capitalRegex.toString(), value!, caseSensitive: false);
}

class SmallLetterValidator extends TextFieldValidator {
  /// regex pattern to validate small letter inputs.
  final Pattern _smallRegex = r"[a-z]+";

  SmallLetterValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(_smallRegex.toString(), value!, caseSensitive: false);
}

class MaxLengthValidator extends TextFieldValidator {
  final int max;

  MaxLengthValidator(this.max, {required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) {
    return value!.length <= max;
  }
}

class MinLengthValidator extends TextFieldValidator {
  final int min;

  MinLengthValidator(this.min, {required String errorText}) : super(errorText);

  @override
  bool get ignoreEmptyValues => false;

  @override
  bool isValid(String? value) {
    return value!.length >= min;
  }
}

class PasswordValidator extends TextFieldValidator {
  PasswordValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) {
    if (value == null || value.isEmpty) {
      return false;
    }
    final hasUpperCase = RegExp(r'[A-Z]').hasMatch(value);
    final hasLowerCase = RegExp(r'[a-z]').hasMatch(value);
    final hasDigits = RegExp(r'\d').hasMatch(value);
    final hasSpecialCharacters = RegExp(
      r'[!@#$%^&*(),.?":{}|<>]',
    ).hasMatch(value);

    return hasUpperCase &&
        hasLowerCase &&
        hasDigits &&
        hasSpecialCharacters &&
        value.length >= 8;
  }
}

class LengthRangeValidator extends TextFieldValidator {
  final int min;
  final int max;

  @override
  bool get ignoreEmptyValues => false;

  LengthRangeValidator({
    required this.min,
    required this.max,
    required String errorText,
  }) : super(errorText);

  @override
  bool isValid(String? value) {
    return value!.length >= min && value.length <= max;
  }
}

class RangeValidator extends TextFieldValidator {
  final num min;
  final num max;

  RangeValidator({
    required this.min,
    required this.max,
    required String errorText,
  }) : super(errorText);

  @override
  bool isValid(String? value) {
    try {
      final numericValue = num.parse(value!);
      return (numericValue >= min && numericValue <= max);
    } catch (_) {
      return false;
    }
  }
}

class EmailValidator extends TextFieldValidator {
  /// regex pattern to validate email inputs.
  final Pattern _emailPattern =
      r"^((([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|[!#\$%&'\*\+\-\/=\?\^_`{\|}~]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*)|((\x22)((((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(([\x01-\x08\x0b\x0c\x0e-\x1f\x7f]|\x21|[\x23-\x5b]|[\x5d-\x7e]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(\\([\x01-\x09\x0b\x0c\x0d-\x7f]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF]))))*(((\x20|\x09)*(\x0d\x0a))?(\x20|\x09)+)?(\x22)))@((([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|\d|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))\.)+(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])|(([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])*([a-z]|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])))$";

  EmailValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(_emailPattern.toString(), value!, caseSensitive: false);
}

class PhoneValidator extends TextFieldValidator {
  /// regex pattern to validate phone inputs.
  final Pattern _phonePattern = r"^(?:[+0]9)?[0-9]{6,15}$";

  PhoneValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(_phonePattern.toString(), value!, caseSensitive: false);
}

class FirstZeroValidator extends TextFieldValidator {
  /// regex pattern to validate phone inputs.
  /// and the first number is not 0
  /// 0 is not allowed as first number
  /// 0 is allowed as second number
  final Pattern _zeroPattern = r"^[1-9][0-9]*$";

  FirstZeroValidator({required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(_zeroPattern.toString(), value!, caseSensitive: false);
}

class PatternValidator extends TextFieldValidator {
  final Pattern pattern;
  final bool caseSensitive;

  PatternValidator(
    this.pattern, {
    required String errorText,
    this.caseSensitive = true,
  }) : super(errorText);

  @override
  bool isValid(String? value) =>
      hasMatch(pattern.toString(), value!, caseSensitive: caseSensitive);
}

class DateValidator extends TextFieldValidator {
  final String format;

  DateValidator(this.format, {required String errorText}) : super(errorText);

  @override
  bool isValid(String? value) {
    try {
      final dateTime = DateFormat(format).parseStrict(value!);
      return dateTime.isUtc;
    } catch (_) {
      return false;
    }
  }
}

class MultiValidator extends FieldValidator<String?> {
  final List<FieldValidator> validators;
  static String _errorText = '';

  MultiValidator(this.validators) : super(_errorText);

  @override
  bool isValid(value) {
    for (FieldValidator validator in validators) {
      if (validator.call(value) != null) {
        _errorText = validator.errorText;
        return false;
      }
    }
    return true;
  }

  @override
  String? call(dynamic value) {
    return isValid(value) ? null : _errorText;
  }
}

/// a special match validator to check if the input equals another provided value;
class MatchValidator {
  final String errorText;

  MatchValidator({required this.errorText});

  String? validateMatch(String? value, String value2) {
    return value == value2 ? null : errorText;
  }

  String? validateNotMatch(String value, String value2) {
    return value != value2 ? null : errorText;
  }
}
