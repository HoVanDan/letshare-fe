import 'package:flutter/material.dart';
import 'package:letshare/src/components/input/app_search_field.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppSearchLocationField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;

  const AppSearchLocationField({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return AppSearchField(
      controller: controller,
      hintText: hintText ?? 'Search location',
      onChanged: onChanged,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      suffixIcon:
          controller?.text.isNotEmpty ?? false
              ? GestureDetector(
                onTap: onClear,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(
                    Icons.close,
                    size: 20,
                    color: AppColor.coolgray40,
                  ),
                ),
              )
              : Padding(
                padding: const EdgeInsets.all(12.0),
                child: Icon(Icons.search, size: 20, color: AppColor.coolgray40),
              ),
    );
  }
}
