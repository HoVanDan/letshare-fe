import 'package:flutter/material.dart';

enum AppThemeMode {
  light,
  dark,
  kimia,
}

@immutable
class AppStyleScheme extends ThemeExtension<AppStyleScheme> {
  final AppThemeMode name;
  final TextStyle display36Bold;
  final TextStyle display36Regular;
  final TextStyle display34Bold;
  final TextStyle display34Regular;
  final TextStyle display32Bold;
  final TextStyle display32Regular;
  final TextStyle display28Bold;
  final TextStyle display28Regular;
  final TextStyle display24Bold;
  final TextStyle display24Regular;
  final TextStyle display22Bold;
  final TextStyle display22Regular;
  final TextStyle display20Bold;
  final TextStyle display20Regular;
  final TextStyle display18Bold;
  final TextStyle display18Regular;
  final TextStyle display16Bold;
  final TextStyle display16Regular;
  final TextStyle display14Bold;
  final TextStyle display14Regular;
  final TextStyle display13Bold;
  final TextStyle display13Regular;
  final TextStyle display12Bold;
  final TextStyle display12Regular;
  final TextStyle display10Bold;
  final TextStyle display10Regular;

  const AppStyleScheme({
    this.name = AppThemeMode.light,
    required this.display36Bold,
    required this.display36Regular,
    required this.display34Bold,
    required this.display34Regular,
    required this.display32Bold,
    required this.display32Regular,
    required this.display28Bold,
    required this.display28Regular,
    required this.display24Bold,
    required this.display24Regular,
    required this.display22Bold,
    required this.display22Regular,
    required this.display20Bold,
    required this.display20Regular,
    required this.display18Bold,
    required this.display18Regular,
    required this.display16Bold,
    required this.display16Regular,
    required this.display14Bold,
    required this.display14Regular,
    required this.display13Bold,
    required this.display13Regular,
    required this.display12Bold,
    required this.display12Regular,
    required this.display10Bold,
    required this.display10Regular,
  });

  @override
  AppStyleScheme copyWith({
    AppThemeMode? name,
    TextStyle? display36Bold,
    TextStyle? display36Regular,
    TextStyle? display34Bold,
    TextStyle? display34Regular,
    TextStyle? display32Bold,
    TextStyle? display32Regular,
    TextStyle? display28Bold,
    TextStyle? display28Regular,
    TextStyle? display24Bold,
    TextStyle? display24Regular,
    TextStyle? display22Bold,
    TextStyle? display22Regular,
    TextStyle? display20Bold,
    TextStyle? display20Regular,
    TextStyle? display18Bold,
    TextStyle? display18Regular,
    TextStyle? display16Bold,
    TextStyle? display16Regular,
    TextStyle? display14Bold,
    TextStyle? display14Regular,
    TextStyle? display13Bold,
    TextStyle? display13Regular,
    TextStyle? display12Bold,
    TextStyle? display12Regular,
    TextStyle? display10Bold,
    TextStyle? display10Regular,
  }) {
    return AppStyleScheme(
      name: name ?? this.name,
      display36Bold: display36Bold ?? this.display36Bold,
      display36Regular: display36Regular ?? this.display36Regular,
      display34Bold: display34Bold ?? this.display34Bold,
      display34Regular: display34Regular ?? this.display34Regular,
      display32Bold: display32Bold ?? this.display32Bold,
      display32Regular: display32Regular ?? this.display32Regular,
      display28Bold: display28Bold ?? this.display28Bold,
      display28Regular: display28Regular ?? this.display28Regular,
      display24Bold: display24Bold ?? this.display24Bold,
      display24Regular: display24Regular ?? this.display24Regular,
      display22Bold: display22Bold ?? this.display22Bold,
      display22Regular: display22Regular ?? this.display22Regular,
      display20Bold: display20Bold ?? this.display20Bold,
      display20Regular: display20Regular ?? this.display20Regular,
      display18Bold: display18Bold ?? this.display18Bold,
      display18Regular: display18Regular ?? this.display18Regular,
      display16Bold: display16Bold ?? this.display16Bold,
      display16Regular: display16Regular ?? this.display16Regular,
      display14Bold: display14Bold ?? this.display14Bold,
      display14Regular: display14Regular ?? this.display14Regular,
      display13Bold: display13Bold ?? this.display13Bold,
      display13Regular: display13Regular ?? this.display13Regular,
      display12Bold: display12Bold ?? this.display12Bold,
      display12Regular: display12Regular ?? this.display12Regular,
      display10Bold: display10Bold ?? this.display10Bold,
      display10Regular: display10Regular ?? this.display10Regular,
    );
  }

  @override
  AppStyleScheme lerp(ThemeExtension<AppStyleScheme>? other, double t) {
    if (other is! AppStyleScheme) return this;

    TextStyle lerpStyle(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;

    return AppStyleScheme(
      name: other.name,
      display36Bold: lerpStyle(display36Bold, other.display36Bold),
      display36Regular: lerpStyle(display36Regular, other.display36Regular),
      display34Bold: lerpStyle(display34Bold, other.display34Bold),
      display34Regular: lerpStyle(display34Regular, other.display34Regular),
      display32Bold: lerpStyle(display32Bold, other.display32Bold),
      display32Regular: lerpStyle(display32Regular, other.display32Regular),
      display28Bold: lerpStyle(display28Bold, other.display28Bold),
      display28Regular: lerpStyle(display28Regular, other.display28Regular),
      display24Bold: lerpStyle(display24Bold, other.display24Bold),
      display24Regular: lerpStyle(display24Regular, other.display24Regular),
      display22Bold: lerpStyle(display22Bold, other.display22Bold),
      display22Regular: lerpStyle(display22Regular, other.display22Regular),
      display20Bold: lerpStyle(display20Bold, other.display20Bold),
      display20Regular: lerpStyle(display20Regular, other.display20Regular),
      display18Bold: lerpStyle(display18Bold, other.display18Bold),
      display18Regular: lerpStyle(display18Regular, other.display18Regular),
      display16Bold: lerpStyle(display16Bold, other.display16Bold),
      display16Regular: lerpStyle(display16Regular, other.display16Regular),
      display14Bold: lerpStyle(display14Bold, other.display14Bold),
      display14Regular: lerpStyle(display14Regular, other.display14Regular),
      display13Bold: lerpStyle(display13Bold, other.display13Bold),
      display13Regular: lerpStyle(display13Regular, other.display13Regular),
      display12Bold: lerpStyle(display12Bold, other.display12Bold),
      display12Regular: lerpStyle(display12Regular, other.display12Regular),
      display10Bold: lerpStyle(display10Bold, other.display10Bold),
      display10Regular: lerpStyle(display10Regular, other.display10Regular),
    );
  }
}

extension StyleExtension on BuildContext {
  AppStyleScheme get appStyle {
    return Theme.of(this).extension<AppStyleScheme>() ??
        AppStyleScheme(
          name: AppThemeMode.light,
          display36Bold: const TextStyle(),
          display36Regular: const TextStyle(),
          display34Bold: const TextStyle(),
          display34Regular: const TextStyle(),
          display32Bold: const TextStyle(),
          display32Regular: const TextStyle(),
          display28Bold: const TextStyle(),
          display28Regular: const TextStyle(),
          display24Bold: const TextStyle(),
          display24Regular: const TextStyle(),
          display22Bold: const TextStyle(),
          display22Regular: const TextStyle(),
          display20Bold: const TextStyle(),
          display20Regular: const TextStyle(),
          display18Bold: const TextStyle(),
          display18Regular: const TextStyle(),
          display16Bold: const TextStyle(),
          display16Regular: const TextStyle(),
          display14Bold: const TextStyle(),
          display14Regular: const TextStyle(),
          display12Bold: const TextStyle(),
          display13Bold: const TextStyle(),
          display13Regular: const TextStyle(),
          display12Regular: const TextStyle(),
          display10Bold: const TextStyle(),
          display10Regular: const TextStyle(),
        );
  }

  bool get isLight => appStyle.name == AppThemeMode.light;
  bool get isDark => appStyle.name == AppThemeMode.dark;
  bool get isKimia => appStyle.name == AppThemeMode.kimia;
}
