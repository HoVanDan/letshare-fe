import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';

import 'app_text_field.dart';

class AppSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final bool readOnly;
  final bool enabled;
  final EdgeInsetsGeometry? contentPadding;
  final Function()? onTap;

  const AppSearchField({
    super.key,
    this.controller,
    this.hintText,
    this.textInputAction,
    this.validator,
    this.suffixIcon,
    this.onChanged,
    this.onEditingComplete,
    this.readOnly = false,
    this.enabled = true,
    this.contentPadding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      textCapitalization: TextCapitalization.sentences,
      hintText: hintText,
      textInputAction: textInputAction,
      onEditingComplete: onEditingComplete,
      onChanged: onChanged,
      validator: validator,
      readOnly: readOnly,
      enabled: enabled,
      onTap: onTap,
      contentPadding: contentPadding,
      suffixIcon:
          suffixIcon ??
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: AppAsset.icons.icSearchNormal.svg(),
          ),
    );
  }
}
