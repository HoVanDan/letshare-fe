import 'package:flutter/material.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';
import 'package:letshare/src/pages/main/profile/page/your_interest/your_interest_page.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class InterestWidget extends StatelessWidget {
  const InterestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final interests = [
      {'icon': '📷', 'label': 'Photography'},
      {'icon': '🎨', 'label': 'Painting or Drawing'},
      {'icon': '🚗', 'label': 'Road Trips'},
      {'icon': '⛸️', 'label': 'Roller Skating'},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: AppColor.coolgray20.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Interest',
                style: context.appStyle.display18Bold.copyWith(
                  fontFamily: 'Satoshi',
                  color: AppColor.black,
                ),
              ),
              GestureDetector(
                onTap: () async {
                  // Navigate to YourInterestPage
                  final result = await showModalBottomSheet<LayoutType>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    barrierColor: AppColor.black.withOpacity(0.5),
                    useSafeArea: false,
                    constraints: const BoxConstraints(
                      minWidth: double.infinity,
                    ),
                    builder:
                        (context) => DraggableScrollableSheet(
                          initialChildSize: 1,
                          minChildSize: 0.5,
                          maxChildSize: 1,
                          builder:
                              (context, scrollController) => YourInterestPage(),
                        ),
                  );
                  if (result != null) {
                    // Handle the result from YourInterestPage if needed
                  }
                },
                child: Row(
                  children: [
                    const Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: AppColor.coolgray50,
                    ),
                    4.sizedWidth,
                    Text(
                      'Update',
                      style: context.appStyle.display14Regular.copyWith(
                        fontFamily: 'Satoshi',
                        color: AppColor.coolgray50,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.sizedHeight,
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children:
                interests.map((interest) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.coolgray10,
                      borderRadius: BorderRadius.circular(15.0),
                      border: Border.all(
                        color: AppColor.coolgray20.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          interest['icon']!,
                          style: const TextStyle(fontSize: 16),
                        ),
                        6.sizedWidth,
                        Text(
                          interest['label']!,
                          style: context.appStyle.display14Regular.copyWith(
                            fontFamily: 'Satoshi',
                            color: AppColor.black,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}
