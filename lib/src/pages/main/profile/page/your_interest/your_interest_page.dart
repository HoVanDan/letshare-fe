import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/input/app_text_field.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/profile/page/your_interest/your_interest_vm.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class YourInterestPage extends StatelessWidget
    with MixinBasePage<YourInterestVm> {
  YourInterestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        backgroundColor: Colors.transparent,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: SizedBox(
                height: constraints.maxHeight,
                child: Stack(
                  children: [
                    Positioned(
                      top: AppConstants.bottomSheetShadowPosition,
                      left: AppConstants.horizontalPadding + 6,
                      right: AppConstants.horizontalPadding + 6,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          AppConstants.bottomSheetBorderRadius,
                        ),
                        child: Container(
                          height: AppConstants.bottomSheetShadowHeight,
                          decoration: BoxDecoration(
                            color: AppColor.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: AppConstants.bottomSheetTopPosition,
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(
                            AppConstants.bottomSheetBorderRadius,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x0D4A2714),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: SafeArea(
                            child: Column(
                              children: [
                                _buildHeader(context),
                                Expanded(
                                  child: SingleChildScrollView(
                                    padding: EdgeInsets.only(
                                      left: AppConstants.horizontalPadding,
                                      right: AppConstants.horizontalPadding,
                                      top: 32,
                                      bottom: context.padding.bottom,
                                    ), // Add space for bottom bar
                                    child: Column(
                                      children: [
                                        10.sizedHeight,
                                        _SearchProjectWidget(context),
                                        16.sizedHeight,
                                        _InterestListWidget(context),
                                        24.sizedHeight,
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: AppConstants.bottomSheetHeaderHeight + 20,
      padding: EdgeInsets.only(
        left: AppConstants.horizontalPadding,
        right: AppConstants.horizontalPadding,
        top: 20,
        bottom: 20,
      ),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border(
          bottom: BorderSide(color: AppColor.coolgray10, width: 1),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Text(
              'Interests',
              style: context.appStyle.display20Bold.copyWith(
                color: AppColor.primaryText,
              ),
            ),
          ),
          Positioned(
            left: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: context.appStyle.display14Regular.copyWith(
                  color: AppColor.coolgray50,
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            child: GestureDetector(
              onTap: () {},
              child: Text(
                'Save',
                style: context.appStyle.display14Regular.copyWith(
                  color: AppColor.primaryDefault,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _SearchProjectWidget(BuildContext context) {
    return AppTextField(
      fillColor: AppColor.hF3F4F6,
      controller: provider.searchController,
      hintText: 'Search your interests',
      readOnly: false,
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 14.0, right: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppAsset.icons.icSearch.svg(
              width: 18.0,
              height: 18.0,
              color: AppColor.dCoolgray10,
            ),
            SizedBox(width: 8),
            // divider after icon
            Container(width: 1, height: 20, color: AppColor.coolgray20),
            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  Widget _InterestListWidget(BuildContext context) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 12.0,
      children:
          provider.allInterests.map((interest) {
            final label = interest['label']!;
            final icon = interest['icon']!;
            final isSelected = provider.isSelected(label);

            return GestureDetector(
              onTap: () => provider.toggleInterest(label),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 10.0,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColor.black : AppColor.white,
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(
                    color:
                        isSelected
                            ? AppColor.black
                            : AppColor.coolgray20.withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: context.appStyle.display14Regular.copyWith(
                        color:
                            isSelected ? AppColor.white : AppColor.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
    );
  }

  @override
  YourInterestVm create() => YourInterestVm();

  @override
  void initialise(BuildContext context) {}
}
