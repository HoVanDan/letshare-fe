import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/pages/main/profile/page/location/location_vm.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';

@RoutePage()
class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage>
    with MixinBasePage<LocationVm> {
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    // Listen to VM changes to show/hide overlay
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.addListener(_onProviderChange);
    });
  }

  @override
  void dispose() {
    provider.removeListener(_onProviderChange);
    _removeOverlay();
    super.dispose();
  }

  void _onProviderChange() {
    if (!mounted) return;

    print(
      '[LocationPage] Provider changed - showOverlay: ${provider.showSearchOverlay}, results: ${provider.searchResults.length}',
    );

    if (provider.showSearchOverlay) {
      _showOverlay();
    } else {
      _hideOverlay();
    }
  }

  void _showOverlay() {
    _removeOverlay();

    print(
      '[LocationPage] Creating overlay with ${provider.searchResults.length} results',
    );

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          left: 16,
          right: 16,
          top: 200, // Fixed position below search field
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              constraints: const BoxConstraints(maxHeight: 250),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColor.coolgray10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: provider.searchResults.length,
                separatorBuilder:
                    (context, index) =>
                        Divider(height: 1, color: AppColor.coolgray10),
                itemBuilder: (context, index) {
                  final prediction = provider.searchResults[index];
                  return InkWell(
                    onTap: () => provider.selectPlace(prediction),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: AppColor.coolgray40,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (prediction.mainText != null)
                                  Text(
                                    prediction.mainText!,
                                    style: context.appStyle.display14Bold
                                        .copyWith(color: AppColor.primaryText),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                if (prediction.secondaryText != null)
                                  Text(
                                    prediction.secondaryText!,
                                    style: context.appStyle.display12Regular
                                        .copyWith(color: AppColor.coolgray40),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                if (prediction.mainText == null)
                                  Text(
                                    prediction.description,
                                    style: context.appStyle.display14Bold
                                        .copyWith(color: AppColor.primaryText),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    print('[LocationPage] Overlay inserted');
  }

  void _hideOverlay() {
    _removeOverlay();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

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
                                  child: Column(
                                    children: [
                                      _buildSearchField(context),
                                      Expanded(child: _buildMap(context)),
                                      _buildSelectButton(context),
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
              'Location',
              style: context.appStyle.display20Bold.copyWith(
                color: AppColor.primaryText,
              ),
            ),
          ),
          // Debug button (remove in production)
          // Positioned(
          //   left: 0,
          //   child: GestureDetector(
          //     onTap: () => provider.testAPI(),
          //     child: Container(
          //       padding: EdgeInsets.all(8),
          //       child: Icon(
          //         Icons.bug_report,
          //         size: 20,
          //         color: AppColor.coolgray40,
          //       ),
          //     ),
          //   ),
          // ),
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

  Widget _buildSearchField(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.coolgray5,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: provider.searchController,
          focusNode: provider.searchFocusNode,
          decoration: InputDecoration(
            hintText: 'Search location',
            hintStyle: TextStyle(color: AppColor.coolgray40, fontSize: 16),
            prefixIcon: Icon(
              Icons.search,
              color: AppColor.coolgray40,
              size: 20,
            ),
            suffixIcon:
                provider.isSearching
                    ? Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColor.primary100,
                          ),
                        ),
                      ),
                    )
                    : provider.searchController.text.isNotEmpty
                    ? IconButton(
                      icon: Icon(
                        Icons.close,
                        color: AppColor.coolgray40,
                        size: 20,
                      ),
                      onPressed: provider.clearSearch,
                    )
                    : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMap(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColor.coolgray10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Google Map
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child:
                provider.isLoadingLocation
                    ? Center(
                      child: CircularProgressIndicator(
                        color: AppColor.primary100,
                      ),
                    )
                    : GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: provider.initialPosition,
                        zoom: 15,
                      ),
                      onMapCreated: provider.onMapCreated,
                      onCameraMove: provider.onCameraMove,
                      onCameraIdle: provider.onCameraIdle,
                      markers: provider.markers,
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                      mapToolbarEnabled: false,
                      compassEnabled: false,
                    ),
          ),
          // Center pin indicator
          // Center(
          //   child: Icon(
          //     Icons.location_on,
          //     size: 48,
          //     color: AppColor.primary100,
          //   ),
          // ),
          // Current location button
          Positioned(
            bottom: 16,
            right: 16,
            child: GestureDetector(
              onTap: () => provider.getCurrentLocation(),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.my_location,
                  color: AppColor.primaryText,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () {
          final selectedLocation = provider.getSelectedLocation();
          Navigator.pop(context, selectedLocation);
        },
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            color: Color(0xFF8FE85C),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              'Select this location',
              style: context.appStyle.display16Bold.copyWith(
                color: AppColor.primaryText,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  LocationVm create() {
    print('[LocationPage] create() called - creating new LocationVm');
    return LocationVm();
  }

  @override
  void initialise(BuildContext context) {
    print('[LocationPage] initialise() called');
  }
}
