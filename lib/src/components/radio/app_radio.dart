import 'package:letshare/src/resources/app_color.dart';
import 'package:flutter/material.dart';

class AppRadio extends StatelessWidget {
  const AppRadio({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged.call(!value),
      child: Container(
        width: 20.0,
        height: 20.0,
        padding: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: value ? AppColor.primary100 : AppColor.border,
            width: 1.5,
          ),
        ),
        child: CircleAvatar(
          backgroundColor: value ? AppColor.primary100 : Colors.transparent,
        ),
      ),
    );
  }
}
