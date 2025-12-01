import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:letshare/src/components/widget/easy_debounce.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppTextField extends StatefulWidget {
  final Key? keyField;
  final TextEditingController? controller;
  final bool isRequired;
  final String? title;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final TextStyle? style;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final Widget? suffix;
  final Widget? suffixIcon;
  final Widget? prefix;
  final Widget? prefixIcon;
  final bool readOnly;
  final bool? enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;
  final List<TextInputFormatter>? inputFormatters;
  final GestureTapCallback? onTap;
  final AutovalidateMode? autoValidateMode;
  final ValueChanged<String>? onChanged;
  final Color colorBorder;
  final double borderWidth;
  final Color fillColor;
  final Color? cursorColor;
  final String? initialValue;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final InputCounterWidgetBuilder? buildCounter;
  final String? suffixText;
  final TextStyle? suffixStyle;
  final String? prefixText;
  final TextStyle? prefixStyle;
  final BorderRadius borderRadius;
  final Function(String)? onFieldSubmitted;
  final EdgeInsetsGeometry? contentPadding;
  final TextCapitalization textCapitalization;
  final FormFieldSetter? onSaved;

  const AppTextField({
    super.key,
    this.keyField,
    this.controller,
    this.isRequired = false,
    this.hintText,
    this.hintStyle,
    this.errorStyle,
    this.style,
    this.keyboardType,
    this.textInputAction,
    this.readOnly = false,
    this.enabled,
    this.focusNode,
    this.onTap,
    this.validator,
    this.suffix,
    this.suffixIcon,
    this.suffixText,
    this.suffixStyle,
    this.prefix,
    this.prefixIcon,
    this.prefixText,
    this.prefixStyle,
    this.obscureText = false,
    this.onEditingComplete,
    this.onChanged,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    this.inputFormatters,
    this.title,
    this.colorBorder = AppColor.border,
    this.borderWidth = 1.0,
    this.fillColor = AppColor.white,
    this.cursorColor = AppColor.black,
    this.initialValue,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.buildCounter,
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.onFieldSubmitted,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 14.0,
      vertical: 12.5,
    ),
    this.textCapitalization = TextCapitalization.none,
    this.onSaved,
  });

  @override
  State<StatefulWidget> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!_focusNode.hasFocus) {
      setState(() {
        widget.onEditingComplete?.call();
      });
    }
  }

  void _onChanged(String value) {
    EasyDebounce.debounce(
      'onChanged',
      const Duration(milliseconds: 20),
      () => widget.onChanged?.call(value),
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _focusNode.removeListener(_handleFocusChange);
    EasyDebounce.cancel('onChanged');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Text(
              widget.title ?? '-',
              style: context.appStyle.display12Regular.copyWith(
                color: AppColor.primaryText,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        TextFormField(
          key: widget.keyField,
          onTap: widget.onTap,
          onSaved: widget.onSaved,
          onFieldSubmitted: widget.onFieldSubmitted,
          textCapitalization: widget.textCapitalization,
          focusNode: _focusNode,
          readOnly: widget.readOnly,
          enabled: widget.enabled,
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          inputFormatters: widget.inputFormatters,
          onChanged: _onChanged,
          controller: widget.controller,
          validator: widget.validator,
          autovalidateMode: widget.autoValidateMode,
          initialValue: widget.initialValue,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          buildCounter: widget.buildCounter,
          style:
              widget.style ??
              context.appStyle.display14Regular.copyWith(
                color: AppColor.primaryText,
              ),
          cursorRadius: const Radius.circular(8.0),
          cursorColor: widget.cursorColor,
          cursorWidth: 2.0,
          cursorOpacityAnimates: true,
          decoration: InputDecoration(
            contentPadding: widget.contentPadding,
            isDense: true,
            hintText: widget.hintText,
            hintStyle:
                widget.hintStyle ??
                context.appStyle.display14Regular.copyWith(
                  color: AppColor.secondaryText,
                ),
            errorStyle:
                widget.errorStyle ??
                context.appStyle.display14Regular.copyWith(
                  color: AppColor.error,
                ),
            suffix: widget.suffix,
            suffixIcon: widget.suffixIcon,
            suffixIconConstraints: const BoxConstraints(),
            suffixText: widget.suffixText,
            suffixStyle: widget.suffixStyle,
            prefix: widget.prefix,
            prefixIcon: widget.prefixIcon,
            prefixIconConstraints: const BoxConstraints(),
            prefixText: widget.prefixText,
            prefixStyle: widget.prefixStyle,
            fillColor: widget.fillColor,
            filled: true,
            enabledBorder: _outlineInputBorder(widget.colorBorder),
            border: _outlineInputBorder(widget.colorBorder),
            disabledBorder: _outlineInputBorder(AppColor.divider),
            focusedBorder: _outlineInputBorder(widget.colorBorder),
            errorBorder: _outlineInputBorder(AppColor.error),
            focusedErrorBorder: _outlineInputBorder(AppColor.error),
          ),
        ),
      ],
    );
  }

  InputBorder _outlineInputBorder(Color color) {
    return OutlineInputBorder(
      borderSide: BorderSide(color: color, width: widget.borderWidth),
      borderRadius: widget.borderRadius,
    );
  }
}
