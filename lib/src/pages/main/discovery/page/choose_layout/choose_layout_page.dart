import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/main/discovery/page/choose_layout/choose_layout_vm.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class ChooseLayoutPage extends StatelessWidget
    with MixinBasePage<ChooseLayoutVm> {
  final LayoutType? initialLayout;
  final Function(LayoutType)? onSave;

  ChooseLayoutPage({super.key, this.initialLayout, this.onSave});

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
                                  child: ListView(
                                    padding: EdgeInsets.all(
                                      AppConstants.cardPadding,
                                    ),
                                    children: [
                                      _buildImages(context),
                                      24.sizedHeight,
                                      _buildLayoutSelector(context),
                                    ],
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
              'Choose layout',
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
              onTap: () {
                final selected =
                    provider.selectedLayout ??
                    initialLayout ??
                    LayoutType.grid3x2;
                if (onSave != null) {
                  onSave!(selected);
                } else {
                  Navigator.pop(context);
                }
              },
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

  Widget _buildImages(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload images',
          style: context.appStyle.display14Regular.copyWith(
            color: AppColor.primaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
        16.sizedHeight,
        _buildImageGridByLayout(context),
      ],
    );
  }

  Widget _buildImageGridByLayout(BuildContext context) {
    final selectedLayout = provider.selectedLayout ?? LayoutType.grid3x2;

    switch (selectedLayout) {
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
        // Large top image
        _buildImagePlaceholder(height: 200),
        12.sizedHeight,
        // Bottom 4 small images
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
        // Top 4 images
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
        // Bottom 2 large images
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
        // Top 4 images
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
        // Bottom: 1 large left + 2 small right stacked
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
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColor.coolgray10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: AppAsset.icons.icImagePlus.svg(
          width: 32,
          height: 32,
          color: AppColor.coolgray50,
        ),
      ),
    );
  }

  Widget _buildLayoutSelector(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose layout',
          style: context.appStyle.display14Regular.copyWith(
            color: AppColor.primaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
        16.sizedHeight,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLayoutOption(context, LayoutType.grid3x2),
            _buildLayoutOption(context, LayoutType.largeTop),
            _buildLayoutOption(context, LayoutType.grid4_2),
            _buildLayoutOption(context, LayoutType.grid4_2_1x2),
          ],
        ),
      ],
    );
  }

  Widget _buildLayoutOption(BuildContext context, LayoutType layoutType) {
    final isSelected = provider.selectedLayout == layoutType;
    return GestureDetector(
      onTap: () => provider.selectLayout(layoutType),
      child: Container(
        width: 85,
        height: 60,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(2),
          border: Border.all(
            color: isSelected ? AppColor.primaryDefault : AppColor.coolgray10,
            width: isSelected ? 1 : 1,
          ),
        ),
        child: _buildLayoutPattern(layoutType),
      ),
    );
  }

  Widget _buildLayoutPattern(LayoutType layoutType) {
    switch (layoutType) {
      case LayoutType.grid3x2:
        return _buildGrid3x2();
      case LayoutType.largeTop:
        return _buildLargeTop();
      case LayoutType.grid4_2:
        return _buildGrid4_2();
      case LayoutType.grid4_2_1x2:
        return _buildGrid4_2_1x2();
    }
  }

  Widget _buildGrid3x2() {
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 4,
      mainAxisSpacing: 5,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: List.generate(
        6,
        (index) => Container(
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: AppColor.coolgray50, width: 0.5),
          ),
        ),
      ),
    );
  }

  Widget _buildLargeTop() {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(3),
              border: Border.all(color: AppColor.coolgray30, width: 0.75),
            ),
          ),
        ),
        2.sizedHeight,
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGrid4_2() {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
            ],
          ),
        ),
        2.sizedHeight,
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGrid4_2_1x2() {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
            ],
          ),
        ),
        2.sizedHeight,
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: AppColor.coolgray30, width: 0.75),
                  ),
                ),
              ),
              2.sizedWidth,
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(3),
                          border: Border.all(
                            color: AppColor.coolgray30,
                            width: 0.75,
                          ),
                        ),
                      ),
                    ),
                    2.sizedHeight,
                    Expanded(
                      flex: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(3),
                          border: Border.all(
                            color: AppColor.coolgray30,
                            width: 0.75,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  ChooseLayoutVm create() => ChooseLayoutVm();

  @override
  void initialise(BuildContext context) {
    if (initialLayout != null) {
      provider.selectLayout(initialLayout!);
    }
  }
}
