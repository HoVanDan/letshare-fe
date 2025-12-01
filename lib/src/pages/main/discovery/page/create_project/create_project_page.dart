import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/input/app_text_field.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/discovery/page/create_project/create_project_vm.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_page.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class CreateProjectPage extends StatelessWidget
    with MixinBasePage<CreateProjectVm> {
  CreateProjectPage({super.key});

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
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            color: AppColor.coolgray5,
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(
                                              AppConstants.horizontalPadding,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                _buildProjectNameField(context),
                                                16.sizedHeight,
                                                _buildDescriptionField(context),
                                                16.sizedHeight,
                                                _buildParticipantsField(
                                                  context,
                                                ),
                                                16.sizedHeight,
                                                _buildLocationField(context),
                                              ],
                                            ),
                                          ),
                                        ),
                                        24.sizedHeight,
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            color: AppColor.coolgray5,
                                          ),

                                          child: Padding(
                                            padding: EdgeInsets.all(
                                              AppConstants.horizontalPadding,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                _buildThemeToggle(context),
                                              ],
                                            ),
                                          ),
                                        ),
                                        24.sizedHeight,
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            color: AppColor.coolgray5,
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(
                                              AppConstants.horizontalPadding,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                _buildUploadImages(context),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                _buildCreateButton(context),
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
              'Create a project',
              style: context.appStyle.display20Bold.copyWith(
                color: AppColor.primaryText,
              ),
            ),
          ),
          Positioned(
            right: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: AppConstants.closeButtonSize,
                height: AppConstants.closeButtonSize,
                decoration: BoxDecoration(
                  color: AppColor.coolgray10,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.close, size: 20, color: AppColor.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectNameField(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: provider.projectNameController,
      builder: (context, value, child) {
        return AppTextField(
          keyField: provider.fieldProjectName,
          controller: provider.projectNameController,
          title: 'Project name',
          hintText: 'Enter a description...',
          minLines: 2,
          maxLines: 5,
          maxLength: 100,
          buildCounter: (
            context, {
            currentLength = 0,
            maxLength,
            isFocused = false,
          }) {
            return SizedBox.shrink(); // Hide default counter
          },
          suffix: Padding(
            padding: EdgeInsets.only(bottom: 2),
            child: Text(
              '${value.text.length}/100',
              style: context.appStyle.display12Regular.copyWith(
                color: AppColor.secondaryText,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDescriptionField(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: provider.descriptionController,
      builder: (context, value, child) {
        return AppTextField(
          keyField: provider.fieldDescription,
          controller: provider.descriptionController,
          title: 'Description',
          hintText: 'Describe your project...',
          minLines: 3,
          maxLines: 5,
          maxLength: 100,
          buildCounter: (
            context, {
            currentLength = 0,
            maxLength,
            isFocused = false,
          }) {
            return SizedBox.shrink(); // Hide default counter
          },
          suffix: Padding(
            padding: EdgeInsets.only(bottom: 2),
            child: Text(
              '${value.text.length}/100',
              style: context.appStyle.display12Regular.copyWith(
                color: AppColor.secondaryText,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildParticipantsField(BuildContext context) {
    return AppTextField(
      keyField: provider.fieldParticipants,
      controller: provider.participantsController,
      title: 'Number of participants',
      hintText: 'Enter number of participants',
      keyboardType: TextInputType.number,
    );
  }

  Widget _buildLocationField(BuildContext context) {
    return AppTextField(
      controller: provider.locationController,
      title: 'Location',
      hintText: '37 Rue de Rivoli,75001 Paris, Île-de-Fran...',
      readOnly: true,
      onTap: provider.onLocationTap,
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 14.0, right: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppAsset.icons.icLocation.svg(width: 16.0, height: 16.0),
            SizedBox(width: 8),
            // divider after icon
            Container(width: 1, height: 20, color: AppColor.coolgray20),
            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Theme',
          style: context.appStyle.display14Regular.copyWith(
            color: AppColor.primaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
        GestureDetector(
          onTap: provider.onToggleTheme,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColor.hF3F4F6,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color:
                        provider.isDarkTheme
                            ? AppColor.black
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColor.primary30, width: 1),
                  ),
                ),
                4.sizedWidth,
                Text(
                  provider.isDarkTheme ? 'Dark' : 'Light',
                  style: context.appStyle.display14Regular.copyWith(
                    color: AppColor.primaryText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadImages(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upload images',
              style: context.appStyle.display14Regular.copyWith(
                color: AppColor.primaryText,
                fontWeight: FontWeight.w500,
              ),
            ),
            GestureDetector(
              onTap: () async {
                final result = await showModalBottomSheet<LayoutType>(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  barrierColor: Colors.black.withOpacity(0.5),
                  useSafeArea: false,
                  constraints: const BoxConstraints(minWidth: double.infinity),
                  builder:
                      (context) => DraggableScrollableSheet(
                        initialChildSize: 1,
                        minChildSize: 0.5,
                        maxChildSize: 1,
                        builder:
                            (context, scrollController) => ChooseLayoutPage(
                              initialLayout: provider.selectedLayout,
                              onSave: (layout) {
                                Navigator.pop(context, layout);
                              },
                            ),
                      ),
                );

                if (result != null) {
                  provider.selectLayout(result);
                }
              },
              child: Row(
                children: [
                  AppAsset.icons.icGrid2x2.svg(width: 16, height: 16),
                  4.sizedWidth,
                  Text(
                    'Choose layout',
                    style: context.appStyle.display14Regular.copyWith(
                      color: AppColor.coolgray50,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        16.sizedHeight,
        _buildImageGridByLayout(),
      ],
    );
  }

  Widget _buildImageGridByLayout() {
    switch (provider.selectedLayout) {
      case LayoutType.grid3x2:
        return _buildImageGrid3x2();
      case LayoutType.largeTop:
        return _buildImageLargeTop();
      case LayoutType.grid4_2:
        return _buildImageGrid4_2();
      case LayoutType.grid4_2_1x2:
        return _buildImageGrid4_2_1x2();
    }
  }

  Widget _buildImageGrid3x2() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return _buildImagePlaceholder();
      },
    );
  }

  Widget _buildImageLargeTop() {
    return Column(
      children: [
        _buildImagePlaceholder(height: 200),
        12.sizedHeight,
        Row(
          children: List.generate(4, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index < 3 ? 12 : 0),
                child: _buildImagePlaceholder(height: 80),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildImageGrid4_2() {
    return Column(
      children: [
        Row(
          children: List.generate(4, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index < 3 ? 12 : 0),
                child: _buildImagePlaceholder(height: 80),
              ),
            );
          }),
        ),
        12.sizedHeight,
        Row(
          children: [
            Expanded(child: _buildImagePlaceholder(height: 120)),
            12.sizedWidth,
            Expanded(child: _buildImagePlaceholder(height: 120)),
          ],
        ),
      ],
    );
  }

  Widget _buildImageGrid4_2_1x2() {
    return Column(
      children: [
        Row(
          children: List.generate(4, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index < 3 ? 12 : 0),
                child: _buildImagePlaceholder(height: 80),
              ),
            );
          }),
        ),
        12.sizedHeight,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: _buildImagePlaceholder(height: 120)),
            12.sizedWidth,
            Expanded(
              child: Column(
                children: [
                  _buildImagePlaceholder(height: 54),
                  12.sizedHeight,
                  _buildImagePlaceholder(height: 54),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildImagePlaceholder({double? height}) {
    return GestureDetector(
      onTap: () => provider.onImageUpload(0),
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: AppAsset.icons.icImagePlus.svg(
            width: 32,
            height: 32,
            color: AppColor.coolgray50,
          ),
        ),
      ),
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppConstants.horizontalPadding,
        right: AppConstants.horizontalPadding,
        bottom: context.padding.bottom + 20,
        top: 16,
      ),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border(top: BorderSide(color: AppColor.coolgray10, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppMonoButton(
              text: 'Create',
              colors: const [AppColor.hB8F29E, AppColor.hB8F29E],
              fontColor: AppColor.black,
              onPressed: provider.onCreateProject,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Create',
                    style: context.appStyle.display16Bold.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                  8.sizedWidth,
                  Icon(Icons.arrow_forward, color: AppColor.black, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  CreateProjectVm create() => CreateProjectVm();

  @override
  void initialise(BuildContext context) {}
}
