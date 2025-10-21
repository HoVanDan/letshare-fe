import 'package:flutter/material.dart';
import 'package:letshare/src/components/button/app_bounce_button.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/enum.dart';
import 'package:letshare/src/utils/extension.dart';

class ActivityDay extends StatelessWidget {
  final List<DateType> selectedDays;
  final Function(DateType) onDaySelected;

  const ActivityDay({
    super.key,
    required this.selectedDays,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...DateType.values.map((e) {
          final isActive = selectedDays.contains(e);
          return Expanded(
            child: Column(
              children: [
                Text(
                  e.translate(context.languageCode).substring(0, 3),
                  textAlign: TextAlign.center,
                  style: context.appStyle.display12Regular.copyWith(
                    fontWeight: isActive ? FontWeight.w700 : null,
                    color:
                        isActive
                            ? AppColor.primaryText
                            : AppColor.secondaryText,
                  ),
                ),
                4.sizedHeight,
                AppBounceButton(
                  onTap: () => onDaySelected(e),
                  child: Container(
                    width: 16.0,
                    height: 16.0,
                    decoration: BoxDecoration(
                      color: isActive ? AppColor.hE7D54B : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            isActive ? Colors.transparent : AppColor.coolgray20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
