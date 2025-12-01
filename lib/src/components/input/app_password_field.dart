import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';

import 'app_text_field.dart';

class AppPasswordField extends StatefulWidget {
  final TextEditingController? controller;
  final String? title;
  final TextStyle? styleTitle;
  final String? label;
  final String? hintText;
  final FocusNode? focusNode;
  final Key? keyField;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;

  const AppPasswordField({
    super.key,
    this.controller,
    this.title,
    this.styleTitle,
    this.label,
    this.hintText,
    this.focusNode,
    this.keyField,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onEditingComplete,
  });

  @override
  State<StatefulWidget> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _showPass = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      title: widget.title,
      keyField: widget.keyField,
      textInputAction: widget.textInputAction,
      obscureText: _showPass,
      controller: widget.controller,
      focusNode: widget.focusNode,
      hintText: widget.hintText,
      onEditingComplete: widget.onEditingComplete,
      onChanged: widget.onChanged,
      validator: widget.validator,
      suffixIcon: GestureDetector(
        child: Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: SvgPicture.asset(
            height: 20.0,
            colorFilter: ColorFilter.mode(
              _showPass ? AppColor.secondaryText : AppColor.secondaryText,
              BlendMode.srcIn,
            ),
            _showPass
                ? AppAsset.icons.icEyeSlash.path
                : AppAsset.icons.icEye.path,
          ),
        ),
        onTap: () {
          setState(() {
            _showPass = !_showPass;
          });
        },
      ),
    );
  }
}
