import 'package:flutter/material.dart';
import 'package:letshare/src/components/button/app_bounce_button.dart';
import 'package:letshare/src/models/notify_model.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.item,
    this.showHeader = false,
    this.headerText = '',
    this.onTap,
  });

  final NotifyModel item;
  final bool showHeader;
  final String headerText;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showHeader)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: Text(
              headerText.toUpperCase(),
              style: context.appStyle.display16Regular.copyWith(
                color: AppColor.h6F7276,
              ),
            ),
          ),
        AppBounceButton(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.all(
                Radius.circular(24.0),
              ).copyWith(topLeft: Radius.circular(4.0)),
              boxShadow: [
                BoxShadow(
                  color: AppColor.secondary100,
                  offset: const Offset(-3.0, 0.0),
                ),
                BoxShadow(
                  color: AppColor.hAFAFAF.withValues(alpha: 0.25),
                  blurRadius: 16.0,
                  spreadRadius: -2.0,
                  offset: const Offset(0.0, 4.0),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title.orDash(),
                        style: context.appStyle.display12Bold.copyWith(
                          color: AppColor.h616570,
                        ),
                      ),
                      2.sizedHeight,
                      Text(
                        item.body.orDash(),
                        style: context.appStyle.display20Regular.copyWith(
                          color: AppColor.secondary30,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      2.sizedHeight,
                      Text(
                        () {
                          final date = item.createdAt?.toLocal();
                          return date?.dateToString(format: 'hh:mm a') ?? '';
                        }(),
                        style: context.appStyle.display14Bold.copyWith(
                          color: AppColor.h9EA0A7,
                        ),
                      ),
                    ],
                  ),
                ),
                8.sizedWidth,
                if (item.readAt == null)
                  CircleAvatar(
                    backgroundColor: AppColor.hE7ECF8,
                    radius: 10.0,
                    child: CircleAvatar(
                      backgroundColor: AppColor.h1C438A,
                      radius: 3.0,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
