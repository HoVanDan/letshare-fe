import 'package:flutter/material.dart';

@immutable
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  final Color primaryText;
  final Color secondaryText;
  final Color background;
  final Color onPrimary;
  final Color coolgray10;
  final Color coolgray20;
  final Color coolgray30;
  final Color coolgray40;
  final Color coolgray60;
  final Color coolgray80;
  final Color coolgray100;
  final Color primary10;
  final Color primary20;
  final Color primary40;
  final Color primary60;
  final Color primary80;
  final Color primary100;
  final Color secondary10;
  final Color secondary20;
  final Color secondary40;
  final Color secondary50;
  final Color secondary60;
  final Color secondary80;
  final Color secondary100;
  final Color success;
  final Color info;
  final Color warning;
  final Color error;
  final Color shadow;
  final Color divider;
  final Color disabled;
  final Color border;

  const AppColorScheme({
    required this.primaryText,
    required this.secondaryText,
    required this.background,
    required this.onPrimary,
    required this.coolgray10,
    required this.coolgray20,
    required this.coolgray30,
    required this.coolgray40,
    required this.coolgray60,
    required this.coolgray80,
    required this.coolgray100,
    required this.primary10,
    required this.primary20,
    required this.primary40,
    required this.primary60,
    required this.primary80,
    required this.primary100,
    required this.secondary10,
    required this.secondary20,
    required this.secondary40,
    required this.secondary50,
    required this.secondary60,
    required this.secondary80,
    required this.secondary100,
    required this.success,
    required this.info,
    required this.warning,
    required this.error,
    required this.shadow,
    required this.divider,
    required this.disabled,
    required this.border,
  });

  @override
  AppColorScheme copyWith({
    Color? primaryText,
    Color? secondaryText,
    Color? background,
    Color? onPrimary,
    Color? coolgray10,
    Color? coolgray20,
    Color? coolgray30,
    Color? coolgray40,
    Color? coolgray60,
    Color? coolgray80,
    Color? coolgray100,
    Color? primary10,
    Color? primary20,
    Color? primary40,
    Color? primary60,
    Color? primary80,
    Color? primary100,
    Color? secondary10,
    Color? secondary20,
    Color? secondary40,
    Color? secondary50,
    Color? secondary60,
    Color? secondary80,
    Color? secondary100,
    Color? success,
    Color? info,
    Color? warning,
    Color? error,
    Color? shadow,
    Color? divider,
    Color? disabled,
    Color? border,
  }) {
    return AppColorScheme(
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      background: background ?? this.background,
      onPrimary: onPrimary ?? this.onPrimary,
      coolgray10: coolgray10 ?? this.coolgray10,
      coolgray20: coolgray20 ?? this.coolgray20,
      coolgray30: coolgray30 ?? this.coolgray30,
      coolgray40: coolgray40 ?? this.coolgray40,
      coolgray60: coolgray60 ?? this.coolgray60,
      coolgray80: coolgray80 ?? this.coolgray80,
      coolgray100: coolgray100 ?? this.coolgray100,
      primary10: primary10 ?? this.primary10,
      primary20: primary20 ?? this.primary20,
      primary40: primary40 ?? this.primary40,
      primary60: primary60 ?? this.primary60,
      primary80: primary80 ?? this.primary80,
      primary100: primary100 ?? this.primary100,
      secondary10: secondary10 ?? this.secondary10,
      secondary20: secondary20 ?? this.secondary20,
      secondary40: secondary40 ?? this.secondary40,
      secondary50: secondary50 ?? this.secondary50,
      secondary60: secondary60 ?? this.secondary60,
      secondary80: secondary80 ?? this.secondary80,
      secondary100: secondary100 ?? this.secondary100,
      success: success ?? this.success,
      info: info ?? this.info,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      shadow: shadow ?? this.shadow,
      divider: divider ?? this.divider,
      disabled: disabled ?? this.disabled,
      border: border ?? this.border,
    );
  }

  @override
  AppColorScheme lerp(ThemeExtension<AppColorScheme>? other, double t) {
    if (other is! AppColorScheme) return this;

    Color lerpColor(Color a, Color b) => Color.lerp(a, b, t) ?? Colors.white;

    return AppColorScheme(
      primaryText: lerpColor(primaryText, other.primaryText),
      secondaryText: lerpColor(secondaryText, other.secondaryText),
      background: lerpColor(background, other.background),
      onPrimary: lerpColor(onPrimary, other.onPrimary),
      coolgray10: lerpColor(coolgray10, other.coolgray10),
      coolgray20: lerpColor(coolgray20, other.coolgray20),
      coolgray30: lerpColor(coolgray30, other.coolgray30),
      coolgray40: lerpColor(coolgray40, other.coolgray40),
      coolgray60: lerpColor(coolgray60, other.coolgray60),
      coolgray80: lerpColor(coolgray80, other.coolgray80),
      coolgray100: lerpColor(coolgray100, other.coolgray100),
      primary10: lerpColor(primary10, other.primary10),
      primary20: lerpColor(primary20, other.primary20),
      primary40: lerpColor(primary40, other.primary40),
      primary60: lerpColor(primary60, other.primary60),
      primary80: lerpColor(primary80, other.primary80),
      primary100: lerpColor(primary100, other.primary100),
      secondary10: lerpColor(secondary10, other.secondary10),
      secondary20: lerpColor(secondary20, other.secondary20),
      secondary40: lerpColor(secondary40, other.secondary40),
      secondary50: lerpColor(secondary50, other.secondary50),
      secondary60: lerpColor(secondary60, other.secondary60),
      secondary80: lerpColor(secondary80, other.secondary80),
      secondary100: lerpColor(secondary100, other.secondary100),
      success: lerpColor(success, other.success),
      info: lerpColor(info, other.info),
      warning: lerpColor(warning, other.warning),
      error: lerpColor(error, other.error),
      shadow: lerpColor(shadow, other.shadow),
      divider: lerpColor(divider, other.divider),
      disabled: lerpColor(disabled, other.disabled),
      border: lerpColor(border, other.border),
    );
  }
}

extension SchemeExtension on BuildContext {
  AppColorScheme get appColors =>
      Theme.of(this).extension<AppColorScheme>() ??
      const AppColorScheme(
        primaryText: Colors.white,
        secondaryText: Colors.white,
        background: Colors.white,
        onPrimary: Colors.white,
        coolgray10: Colors.white,
        coolgray20: Colors.white,
        coolgray30: Colors.white,
        coolgray40: Colors.white,
        coolgray60: Colors.white,
        coolgray80: Colors.white,
        coolgray100: Colors.white,
        primary10: Colors.white,
        primary20: Colors.white,
        primary40: Colors.white,
        primary60: Colors.white,
        primary80: Colors.white,
        primary100: Colors.white,
        secondary10: Colors.white,
        secondary20: Colors.white,
        secondary40: Colors.white,
        secondary50: Colors.white,
        secondary60: Colors.white,
        secondary80: Colors.white,
        secondary100: Colors.white,
        success: Colors.white,
        info: Colors.white,
        warning: Colors.white,
        error: Colors.white,
        shadow: Colors.white,
        divider: Colors.white,
        disabled: Colors.white,
        border: Colors.white,
      );
}
