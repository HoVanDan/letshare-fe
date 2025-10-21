import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;

extension BuildContextExt on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  // size
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
  // padding
  EdgeInsets get padding => MediaQuery.of(this).padding;
  // mediaQuery
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  // viewInsets
  EdgeInsets get viewInsets => mediaQuery.viewInsets;
  // padding bottom + size
  SizedBox sizedBottom([double size = 24]) {
    return SizedBox(height: padding.bottom + size);
  }

  // padding top + size
  SizedBox sizedTop([double size = 12]) {
    return SizedBox(height: padding.top + size);
  }

  String get languageCode => Localizations.localeOf(this).languageCode;
}

extension ColorFilterExt on Color {
  ColorFilter get colorFilter => ColorFilter.mode(this, BlendMode.srcIn);
}

extension WidgetSliverBoxX on Widget {
  Widget get sliverBox => SliverToBoxAdapter(child: this);
}

extension SizeExt on num {
  SizedBox get sizedHeight => SizedBox(height: toDouble());
  SizedBox get sizedWidth => SizedBox(width: toDouble());
}

extension StringExt on String {
  String get toCapitalized =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1)}' : '';

  String get toTitleCase => split(' ')
      .map((word) {
        final firstLetter = word.substring(0, 1).toUpperCase();
        final remainLetters = word.substring(1).toLowerCase();
        return '$firstLetter$remainLetters';
      })
      .join(' ');
}

extension DateTimeExt on DateTime {
  // Format DateTime  newPattern: yyyy/MM/dd HH:mm
  String dateToString({String format = 'yyyy/MM/dd HH:mm', String? locale}) {
    try {
      final formatter = intl.DateFormat(
        format,
        locale ?? intl.Intl.getCurrentLocale(),
      );
      return formatter.format(this);
    } catch (e) {
      throw ArgumentError(
        'Invalid DateTime format: $format.\nError: ${e.toString()}',
      );
    }
  }

  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}

extension WaitExt on int {
  Future<void> get milliseconds => Future.delayed(Duration(milliseconds: this));
  Future<void> get seconds => Future.delayed(Duration(seconds: this));
  Future<void> get minutes => Future.delayed(Duration(minutes: this));
}

extension NullableExt on String? {
  /// Returns `true` if this string is `null` or empty.
  bool get isNullOrEmpty {
    return this?.isEmpty ?? true;
  }

  /// Returns `true` if this string is not `null` and not empty.
  bool get isNotNullNorEmpty {
    return this?.isNotEmpty ?? false;
  }
}

extension NullableText on String? {
  String orNA() {
    final value = this?.trim();
    return (value != null && value.isNotEmpty) ? value : 'N/A';
  }

  String orDash() {
    final value = this?.trim();
    return (value != null && value.isNotEmpty) ? value : '—';
  }
}
