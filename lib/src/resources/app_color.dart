import 'package:flutter/material.dart';

class AppColor {
  const AppColor._();

  // LIGHT COLORS
  static const background = Color(0xFFFFFFFF); //
  static const primaryText = Color(0xFF0F172A); //
  static const secondaryText = Color(0xFF94A3B8); //
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF181818);
  static const coolgray5 = Color(0xFFF9FAFB);
  static const coolgray10 = Color(0xFFF7F8F9);
  static const coolgray20 = Color(0xFFCCCCCC); //
  static const coolgray30 = Color(0xFFB3B3B3); //
  static const coolgray40 = Color(0xFF5A5A5A);
  static const coolgray50 = Color(0xFF64748B);
  static const coolgray60 = Color(0xFF666666); //
  static const coolgray80 = Color(0xFF4D4D4D);
  static const coolgray100 = Color(0xFF383B3F);
  static const primary10 = Color(0xFFD2D7F9); //
  static const primary20 = Color(0xFF0C2331);
  static const primary30 = Color(0xFF0F172A);
  static const primary40 = Color(0xFF7886ED); //
  static const primary60 = Color(0xFF7F7FA6);
  static const primary80 = Color(0xFF383B3F);
  static const primary100 = Color(0xFF45B931); //
  static const secondary10 = Color(0xFFFEF4F2);
  static const secondary20 = Color(0xFFF1EDE0);
  static const secondary30 = Color(0xFF466FAB);
  static const secondary40 = Color(0xFFE67A30);
  static const secondary50 = Color(0xFFE67A30);
  static const secondary60 = Color(0xFFFAAB9A);
  static const secondary80 = Color(0xFFF88E77);
  static const secondary100 = Color(0xFF1C438A);
  static const success = Color(0xFF5A9B3D);
  static const info = Color(0xFF146CE8);
  static const warning = Color(0xFFF2A202);
  static const error = Color(0xFFD1242F); //
  static const shadow = Color(0xFF878787);
  static const divider = Color(0xFFEBECED);
  static const disabled = Color(0xFF8B8F95);
  static const border = Color(0xFFE5E7EB); //

  // DARK COLORS
  static const dBackground = Color(0xFF181818);
  static const dPrimaryText = Color(0xFFE0E0E1);
  static const dSecondaryText = Color(0xFFB7B8BA);
  static const dCoolgray10 = Color(0xFF1F1F1F);
  static const dCoolgray20 = Color(0xFF2A2A2A);
  static const dCoolgray30 = Color(0xFF383B3F);
  static const dCoolgray40 = Color(0xFF494949);
  static const dCoolgray60 = Color(0xFFFFFFFF);
  static const dCoolgray80 = Color(0xFFB7B8BA);
  static const dCoolgray100 = Color(0xFFE0E0E1);
  static const dPrimary10 = Color(0xFF292865);
  static const dPrimary20 = Color(0xFF353535);
  static const dPrimary40 = Color(0xFF545387);
  static const dPrimary60 = Color(0xFF7F7FA6);
  static const dPrimary80 = Color(0xFFFFFFFF);
  static const dPrimary100 = Color(0xFFFFFFFF);
  static const dSecondary10 = Color(0xFF5AC3B0);
  static const dSecondary20 = Color(0xFF222222);
  static const dSecondary40 = Color(0xFFFFFFFF);
  static const dSecondary50 = Color(0xFFFAAB9A);
  static const dSecondary60 = Color(0xFFFAAB9A);
  static const dSecondary80 = Color(0xFFFEE9E4);
  static const dSecondary100 = Color(0xFFFFFFFF);
  static const dSuccess = Color(0xFF7ABC09);
  static const dInfo = Color(0xFF146CE8);
  static const dWarning = Color(0xFFF2A202);
  static const dError = Color(0xFFDB2820);
  static const dShadow = Color(0xFF878787);
  static const dDivider = Color(0xFF383B3F);
  static const dDisabled = Color(0xFF8B8F95);
  static const dBorder = Color(0xFF292865);

  // CUSTOM COLORS
  static const orange_6 = Color(0xFFFE5811); //
  static const green_5 = Color(0xFFB8F29E); //
  static const purple_5 = Color(0xFFE19AD9); //
  static const red_5 = Color(0xFFFF6464); //
  static const primaryDefault = Color(0xFF8FE76E); //
  static const hF3F4F6 = Color(0xFFF3F4F6);
  static const hE2E8F0 = Color(0xFFE2E8F0);
  static const hCBD5E1 = Color(0xFFCBD5E1);
  static const h111927 = Color(0xFF111927);
  static const h334155 = Color(0xFF334155);
  static const h64748B = Color(0xFF64748B);
  static const h084C2E = Color(0xFF084C2E);
  static const h45B931 = Color(0xFF45B931);
  static const hB8F29E = Color(0xFFB8F29E); //
  static const hF9F9F9 = Color(0xFFF9F9F9); //
  static const h063AD5 = Color(0xFF063AD5); //
  static const h6B3DEF = Color(0xFF6B3DEF); //
  static const h613EEA = Color(0xFF613EEA); //
  static const hF8844E = Color(0xFFF8844E); //
  static const hE7D54B = Color(0xFFE7D54B); //
  static const hE8EBFC = Color(0xFFE8EBFC); //
  static const hF2F2F2 = Color(0xFFF2F2F2);
  static const hC9CACE = Color(0xFFC9CACE);
  static const h999999 = Color(0xFF999999);
  static const h474C58 = Color(0xFF474C58);
  static const h1C438A = Color(0xFF1C438A);
  static const h9EA0A7 = Color(0xFF9EA0A7);
  static const h6F7276 = Color(0xFF6F7276);
  static const hAFAFAF = Color(0xFFAFAFAF);
  static const h616570 = Color(0xFF616570);
  static const hE7ECF8 = Color(0xFFE7ECF8);
  static const hAEDDAA = Color(0xFFAEDDAA);
  static const hF5F5F5 = Color(0xFFF5F5F5);
  static const h6139DE = Color(0xFF6139DE);

  static final splashColor = AppColor.black.withValues(alpha: 0.1);
  static final highlightColor = AppColor.black.withValues(alpha: 0.0);

  static final gradientColorsInput = <Color>[
    AppColor.primary100.withValues(alpha: 0.0),
    AppColor.primary100.withValues(alpha: 0.0),
  ];

  static final boxShadow = [
    BoxShadow(
      color: AppColor.coolgray100.withValues(alpha: 0.25),
      blurRadius: 10.0,
      offset: const Offset(0.0, 4.0),
    ),
  ];

  static Color getShade(Color color, {bool darker = false, double value = .1}) {
    assert(value >= 0 && value <= 1);

    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness(
      (darker ? (hsl.lightness - value) : (hsl.lightness + value)).clamp(
        0.0,
        1.0,
      ),
    );

    return hslDark.toColor();
  }
}
