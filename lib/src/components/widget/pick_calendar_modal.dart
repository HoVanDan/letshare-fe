import 'package:letshare/src/components/modal/app_modal.dart';
import 'package:letshare/src/components/widget/app_calendar.dart';
import 'package:letshare/src/generated/l10n.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/button/app_outlined_button.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style.dart';
import 'package:letshare/src/utils/extension.dart';

class PickCalendar extends StatelessWidget {
  const PickCalendar({
    super.key,
    this.initialDate,
    this.onChanged,
  });
  final DateTime? initialDate;
  final Function(DateTime)? onChanged;

  static Future<dynamic> show(
    BuildContext context, {
    DateTime? initialDate,
    Function(DateTime)? onChanged,
  }) {
    return appModal(
      context,
      isDraggable: false,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(),
      builder: (context, scrollController) {
        return PickCalendar(
          initialDate: initialDate,
          onChanged: onChanged,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    DateTime startDate = initialDate ?? DateTime.now();
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          margin: EdgeInsets.only(top: 14.0),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(32.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              24.sizedHeight,
              Text(
                'Choose Date',
                style: AppStyle.display20Bold,
              ),
              24.sizedHeight,
              Container(
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColor.background,
                  borderRadius: BorderRadius.circular(4.0),
                ),
                child: AppCalendar(
                  initialStartDate: initialDate,
                  onDateChange: (start, end) {
                    startDate = start;
                  },
                ),
              ),
              24.sizedHeight,
              Row(
                children: [
                  Expanded(
                    child: AppOutlinedButton(
                      text: S.of(context).btnCancel,
                      onPressed: context.maybePop,
                    ),
                  ),
                  16.sizedWidth,
                  Expanded(
                    child: AppMonoButton(
                      text: 'Confirm',
                      onPressed: () {
                        context.maybePop();
                        onChanged?.call(startDate);
                      },
                    ),
                  ),
                ],
              ),
              context.sizedBottom(),
            ],
          ),
        ),
        Positioned(
          top: 0.0,
          left: 0.0,
          right: 0.0,
          child: AppCircleButton(
            AppAsset.icons.icCloseX,
            size: 16.0,
            padding: EdgeInsets.all(6.0),
            onPressed: context.maybePop,
          ),
        ),
      ],
    );
  }
}
