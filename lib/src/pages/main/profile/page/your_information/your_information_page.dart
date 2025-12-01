import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/input/app_text_field.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';
import 'package:letshare/src/pages/main/profile/page/location/location_page.dart';
import 'package:letshare/src/pages/main/profile/page/your_information/your_information_vm.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class YourInformationPage extends StatelessWidget
    with MixinBasePage<YourInformationVm> {
  YourInformationPage({super.key});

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
                                        _buildAvatarSection(context),
                                        24.sizedHeight,
                                        _buildFormFields(context),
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
              'Your Information',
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

  Widget _buildAvatarSection(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 140,
            height: 170,
            decoration: BoxDecoration(
              color: Color(0xFFB8F4D3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child:
                  provider.avatarImagePath != null
                      ? Image.network(
                        provider.avatarImagePath!,
                        fit: BoxFit.cover,
                      )
                      : Icon(
                        Icons.person,
                        size: 80,
                        color: AppColor.coolgray30,
                      ),
            ),
          ),
          Positioned(
            bottom: -12,
            right: -12,
            child: GestureDetector(
              onTap: provider.pickImage,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColor.coolgray20.withOpacity(0.5),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.image_outlined,
                  size: 18,
                  color: AppColor.coolgray60,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormFields(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          title: 'First Name',
          controller: provider.firstNameController,
          hintText: 'Enter first name',
          colorBorder: AppColor.coolgray20.withOpacity(0.5),
          style: context.appStyle.display16Regular.copyWith(
            color: AppColor.primaryText,
          ),
          hintStyle: context.appStyle.display16Regular.copyWith(
            color: AppColor.coolgray40,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        20.sizedHeight,
        AppTextField(
          title: 'Last Name',
          controller: provider.lastNameController,
          hintText: 'Enter last name',
          colorBorder: AppColor.coolgray20.withOpacity(0.5),
          style: context.appStyle.display16Regular.copyWith(
            color: AppColor.primaryText,
          ),
          hintStyle: context.appStyle.display16Regular.copyWith(
            color: AppColor.coolgray40,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        20.sizedHeight,
        AppTextField(
          title: 'Location',
          controller: provider.locationController,
          readOnly: true,
          onTap: () async {
            final result = await showModalBottomSheet<LayoutType>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              barrierColor: AppColor.black.withOpacity(0.5),
              useSafeArea: false,
              constraints: const BoxConstraints(minWidth: double.infinity),
              builder:
                  (context) => DraggableScrollableSheet(
                    initialChildSize: 1,
                    minChildSize: 0.5,
                    maxChildSize: 1,
                    builder: (context, scrollController) => LocationPage(),
                  ),
            );
            if (result != null) {
              // Handle the result from YourInformationPage if needed
            }
          },
          colorBorder: AppColor.coolgray20.withOpacity(0.5),
          style: context.appStyle.display16Regular.copyWith(
            color: AppColor.primaryText,
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.chevron_right,
              color: AppColor.coolgray40,
              size: 20,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ],
    );
  }

  @override
  YourInformationVm create() => YourInformationVm();

  @override
  void initialise(BuildContext context) {}
}
