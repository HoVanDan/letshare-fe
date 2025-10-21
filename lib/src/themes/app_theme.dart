import 'package:letshare/src/resources/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:letshare/src/gen/fonts.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_color_scheme.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';

class AppTheme {
  AppTheme._();

  ///* Light theme *///
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColor.background,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    primaryColor: AppColor.primary100,
    hoverColor: Colors.transparent,
    canvasColor: Colors.transparent,
    splashFactory: InkRipple.splashFactory,
    splashColor: AppColor.splashColor,
    highlightColor: AppColor.highlightColor,
    appBarTheme: const AppBarTheme(
      elevation: 0.0,
      backgroundColor: AppColor.white,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: AppColor.primaryText.withValues(alpha: 0.2),
      cursorColor: AppColor.primaryText,
      selectionHandleColor: AppColor.primaryText.withValues(alpha: 0.5),
    ),
    fontFamily: FontFamily.poppins,
    extensions: <ThemeExtension<dynamic>>[
      AppColorScheme(
        primaryText: AppColor.primaryText,
        secondaryText: AppColor.secondaryText,
        background: AppColor.background,
        onPrimary: AppColor.white,
        coolgray10: AppColor.coolgray10,
        coolgray20: AppColor.coolgray20,
        coolgray30: AppColor.coolgray30,
        coolgray40: AppColor.coolgray40,
        coolgray60: AppColor.coolgray60,
        coolgray80: AppColor.coolgray80,
        coolgray100: AppColor.coolgray100,
        primary10: AppColor.primary10,
        primary20: AppColor.primary20,
        primary40: AppColor.primary40,
        primary60: AppColor.primary60,
        primary80: AppColor.primary80,
        primary100: AppColor.primary100,
        secondary10: AppColor.secondary10,
        secondary20: AppColor.secondary20,
        secondary40: AppColor.secondary40,
        secondary50: AppColor.secondary50,
        secondary60: AppColor.secondary60,
        secondary80: AppColor.secondary80,
        secondary100: AppColor.secondary100,
        success: AppColor.success,
        info: AppColor.info,
        warning: AppColor.warning,
        error: AppColor.error,
        shadow: AppColor.shadow.withValues(alpha: 0.25),
        divider: AppColor.divider,
        disabled: AppColor.disabled,
        border: AppColor.border,
      ),
      AppStyleScheme(
        name: AppThemeMode.light,
        display36Bold: AppStyle.display36Bold,
        display36Regular: AppStyle.display36Regular,
        display34Bold: AppStyle.display34Bold,
        display34Regular: AppStyle.display34Regular,
        display32Bold: AppStyle.display32Bold,
        display32Regular: AppStyle.display32Regular,
        display28Bold: AppStyle.display28Bold,
        display28Regular: AppStyle.display28Regular,
        display24Bold: AppStyle.display24Bold,
        display24Regular: AppStyle.display24Regular,
        display22Bold: AppStyle.display22Bold,
        display22Regular: AppStyle.display22Regular,
        display20Bold: AppStyle.display20Bold,
        display20Regular: AppStyle.display20Regular,
        display18Bold: AppStyle.display18Bold,
        display18Regular: AppStyle.display18Regular,
        display16Bold: AppStyle.display16Bold,
        display16Regular: AppStyle.display16Regular,
        display14Bold: AppStyle.display14Bold,
        display14Regular: AppStyle.display14Regular,
        display13Bold: AppStyle.display13Bold,
        display13Regular: AppStyle.display13Regular,
        display12Bold: AppStyle.display12Bold,
        display12Regular: AppStyle.display12Regular,
        display10Bold: AppStyle.display10Bold,
        display10Regular: AppStyle.display10Regular,
      ),
    ],
    buttonTheme: const ButtonThemeData(
      height: 56.0,
      buttonColor: AppColor.primary100,
      textTheme: ButtonTextTheme.primary,
      disabledColor: AppColor.coolgray40,
    ),
    dividerTheme: const DividerThemeData(
      space: 1.0,
      thickness: 1.0,
      color: AppColor.divider,
      indent: 0.0,
      endIndent: 0.0,
    ),
    unselectedWidgetColor: AppColor.primary100,
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColor.white,
      elevation: 0.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: AppColor.white,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
    ),
  );

  //* Dark theme *///
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColor.dBackground,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    primaryColor: AppColor.primary100,
    hoverColor: Colors.transparent,
    canvasColor: Colors.transparent,
    splashFactory: InkRipple.splashFactory,
    splashColor: AppColor.splashColor,
    highlightColor: AppColor.highlightColor,
    appBarTheme: const AppBarTheme(
      elevation: 0.0,
      backgroundColor: AppColor.black,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: AppColor.primary100.withValues(alpha: 0.2),
      cursorColor: AppColor.primary100,
      selectionHandleColor: AppColor.primary100.withValues(alpha: 0.5),
    ),
    fontFamily: FontFamily.poppins,
    extensions: <ThemeExtension<dynamic>>[
      AppColorScheme(
        primaryText: AppColor.dPrimaryText,
        secondaryText: AppColor.dSecondaryText,
        background: AppColor.dBackground,
        onPrimary: AppColor.black,
        coolgray10: AppColor.dCoolgray10,
        coolgray20: AppColor.dCoolgray20,
        coolgray30: AppColor.dCoolgray30,
        coolgray40: AppColor.dCoolgray40,
        coolgray60: AppColor.dCoolgray60,
        coolgray80: AppColor.dCoolgray80,
        coolgray100: AppColor.dCoolgray100,
        primary10: AppColor.dPrimary10,
        primary20: AppColor.dPrimary20,
        primary40: AppColor.dPrimary40,
        primary60: AppColor.dPrimary60,
        primary80: AppColor.dPrimary80,
        primary100: AppColor.dPrimary100,
        secondary10: AppColor.dSecondary10,
        secondary20: AppColor.dSecondary20,
        secondary40: AppColor.dSecondary40,
        secondary50: AppColor.dSecondary50,
        secondary60: AppColor.dSecondary60,
        secondary80: AppColor.dSecondary80,
        secondary100: AppColor.dSecondary100,
        success: AppColor.dSuccess,
        info: AppColor.dInfo,
        warning: AppColor.dWarning,
        error: AppColor.dError,
        shadow: AppColor.dShadow.withValues(alpha: 0.25),
        divider: AppColor.dDivider,
        disabled: AppColor.dDisabled,
        border: AppColor.dBorder,
      ),
      AppStyleScheme(
        name: AppThemeMode.dark,
        display36Bold: AppStyle.display36Bold.copyWith(color: AppColor.white),
        display36Regular: AppStyle.display36Regular.copyWith(
          color: AppColor.white,
        ),
        display34Bold: AppStyle.display34Bold.copyWith(color: AppColor.white),
        display34Regular: AppStyle.display34Regular.copyWith(
          color: AppColor.white,
        ),
        display32Bold: AppStyle.display32Bold.copyWith(color: AppColor.white),
        display32Regular: AppStyle.display32Regular.copyWith(
          color: AppColor.white,
        ),
        display28Bold: AppStyle.display28Bold.copyWith(color: AppColor.white),
        display28Regular: AppStyle.display28Regular.copyWith(
          color: AppColor.white,
        ),
        display24Bold: AppStyle.display24Bold.copyWith(color: AppColor.white),
        display24Regular: AppStyle.display24Regular.copyWith(
          color: AppColor.white,
        ),
        display22Bold: AppStyle.display22Bold.copyWith(color: AppColor.white),
        display22Regular: AppStyle.display22Regular.copyWith(
          color: AppColor.white,
        ),
        display20Bold: AppStyle.display20Bold.copyWith(color: AppColor.white),
        display20Regular: AppStyle.display20Regular.copyWith(
          color: AppColor.white,
        ),
        display18Bold: AppStyle.display18Bold.copyWith(color: AppColor.white),
        display18Regular: AppStyle.display18Regular.copyWith(
          color: AppColor.white,
        ),
        display16Bold: AppStyle.display16Bold.copyWith(color: AppColor.white),
        display16Regular: AppStyle.display16Regular.copyWith(
          color: AppColor.white,
        ),
        display14Bold: AppStyle.display14Bold.copyWith(color: AppColor.white),
        display14Regular: AppStyle.display14Regular.copyWith(
          color: AppColor.white,
        ),
        display13Bold: AppStyle.display13Bold.copyWith(color: AppColor.white),
        display13Regular: AppStyle.display13Regular.copyWith(
          color: AppColor.white,
        ),
        display12Bold: AppStyle.display12Bold.copyWith(color: AppColor.white),
        display12Regular: AppStyle.display12Regular.copyWith(
          color: AppColor.white,
        ),
        display10Bold: AppStyle.display10Bold.copyWith(color: AppColor.white),
        display10Regular: AppStyle.display10Regular.copyWith(
          color: AppColor.white,
        ),
      ),
    ],
    buttonTheme: const ButtonThemeData(
      height: 56.0,
      buttonColor: AppColor.primary100,
      textTheme: ButtonTextTheme.primary,
      disabledColor: AppColor.coolgray40,
    ),
    dividerTheme: const DividerThemeData(
      space: 1.0,
      thickness: 1.0,
      color: AppColor.dDivider,
      indent: 0.0,
      endIndent: 0.0,
    ),
    unselectedWidgetColor: AppColor.dPrimary100,
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColor.black,
      elevation: 0.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: AppColor.black,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
    ),
  );
}
