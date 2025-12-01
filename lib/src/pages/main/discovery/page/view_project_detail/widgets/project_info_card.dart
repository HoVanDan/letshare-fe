import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class ProjectInfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const ProjectInfoCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.coolgray5,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColor.primary100, size: 24),
          12.sizedWidth,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.appStyle.display12Regular.copyWith(
                  color: AppColor.coolgray50,
                ),
              ),
              4.sizedHeight,
              Text(
                value,
                style: context.appStyle.display14Bold.copyWith(
                  color: AppColor.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
