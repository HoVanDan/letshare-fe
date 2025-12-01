import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/services/location/google_places_service.dart';
import 'package:letshare/src/services/location/location_service.dart';

class LocationVm extends BaseViewModel {
  final LocationService _locationService = LocationService();
  final GooglePlacesService _placesService = GooglePlacesService();

  // Controllers
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  GoogleMapController? mapController;

  LocationVm() {
    log('[LocationVm] Constructor called');
    // Add listeners immediately in constructor
    searchFocusNode.addListener(_onFocusChange);
    searchController.addListener(_onSearchChanged);
  }

  // State
  Position? currentPosition;
  PlaceDetails? selectedPlace;
  List<PlacePrediction> searchResults = [];
  bool isSearching = false;
  bool isLoadingLocation = false;
  bool showSearchOverlay = false;
  String? lastError; // For debugging

  // Map settings
  LatLng initialPosition = const LatLng(48.8566, 2.3522); // Paris default
  Set<Marker> markers = {};
  Timer? _debounce;

  @override
  void onInit() {
    log('[LocationVm] onInit called');
    // Listeners already added in constructor
    getCurrentLocation();
  }

  void _onFocusChange() {
    log('[LocationVm] Focus changed: ${searchFocusNode.hasFocus}');
    if (!searchFocusNode.hasFocus) {
      // Delay to allow tap on suggestion
      Future.delayed(const Duration(milliseconds: 200), () {
        showSearchOverlay = false;
        notifyListeners();
      });
    } else if (searchResults.isNotEmpty) {
      showSearchOverlay = true;
      notifyListeners();
    }
  }

  void _onSearchChanged() {
    log('[LocationVm] Search text: ${searchController.text}');
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      final query = searchController.text.trim();
      if (query.isNotEmpty) {
        _searchPlaces(query);
      } else {
        searchResults = [];
        isSearching = false;
        showSearchOverlay = false;
        notifyListeners();
      }
    });
  }

  Future<void> getCurrentLocation() async {
    log('[LocationVm] Getting current location...');
    isLoadingLocation = true;
    notifyListeners();

    final position = await _locationService.getCurrentPosition();
    if (position != null) {
      log(
        '[LocationVm] Got position: ${position.latitude}, ${position.longitude}',
      );
      currentPosition = position;
      initialPosition = LatLng(position.latitude, position.longitude);

      // Get address for current location
      final placeDetails = await _placesService.getCurrentLocationAddress(
        position,
      );
      if (placeDetails != null) {
        selectedPlace = placeDetails;
        _updateSearchTextSilently(placeDetails.formattedAddress ?? '');
      }

      // Update map camera
      mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(initialPosition, 15),
      );

      _updateMarker(initialPosition);
    } else {
      log('[LocationVm] Failed to get position');
    }

    isLoadingLocation = false;
    notifyListeners();
  }

  Future<void> _searchPlaces(String query) async {
    log('[LocationVm] Searching places: $query');
    isSearching = true;
    lastError = null;
    notifyListeners();

    try {
      final results = await _placesService.searchPlaces(query);
      log('[LocationVm] Found ${results.length} results');

      if (results.isNotEmpty) {
        log('[LocationVm] First result: ${results[0].description}');
        lastError = null;
      } else {
        lastError = 'No results found for "$query"';
        log('[LocationVm] $lastError');
      }

      searchResults = results;
      isSearching = false;
      showSearchOverlay = results.isNotEmpty && searchFocusNode.hasFocus;

      log(
        '[LocationVm] showSearchOverlay: $showSearchOverlay, hasFocus: ${searchFocusNode.hasFocus}',
      );
      notifyListeners();
    } catch (e) {
      log('[LocationVm] Error searching places: $e');
      lastError = 'Error: $e';
      searchResults = [];
      isSearching = false;
      showSearchOverlay = false;
      notifyListeners();
    }
  }

  Future<void> selectPlace(PlacePrediction prediction) async {
    log('[LocationVm] Selecting place: ${prediction.description}');

    // Hide overlay and unfocus
    showSearchOverlay = false;
    searchFocusNode.unfocus();
    searchResults = [];
    notifyListeners();

    // Get place details
    final details = await _placesService.getPlaceDetails(prediction.placeId);
    if (details != null) {
      log(
        '[LocationVm] Got details: ${details.latitude}, ${details.longitude}',
      );
      selectedPlace = details;
      _updateSearchTextSilently(
        details.formattedAddress ?? prediction.description,
      );

      final position = LatLng(details.latitude, details.longitude);

      // Update marker first
      _updateMarker(position);

      // Update map with animation
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(position, 16));

      notifyListeners();
    }
  }

  void _updateMarker(LatLng position) {
    markers.clear();
    markers.add(
      Marker(
        markerId: const MarkerId('selected_location'),
        position: position,
        infoWindow: InfoWindow(
          title: selectedPlace?.name ?? 'Selected Location',
          snippet: selectedPlace?.formattedAddress,
        ),
      ),
    );
  }

  void _updateSearchTextSilently(String text) {
    searchController.removeListener(_onSearchChanged);
    searchController.text = text;
    searchController.addListener(_onSearchChanged);
  }

  void onMapCreated(GoogleMapController controller) {
    log('[LocationVm] Map created');
    mapController = controller;
    if (currentPosition != null) {
      _updateMarker(
        LatLng(currentPosition!.latitude, currentPosition!.longitude),
      );
    }
    notifyListeners();
  }

  void onCameraMove(CameraPosition position) {
    // Update marker position as camera moves for visual feedback
    final newPosition = position.target;
    markers.clear();
    markers.add(
      Marker(
        markerId: const MarkerId('selected_location'),
        position: newPosition,
      ),
    );
    // Don't call notifyListeners here to avoid rebuilding during drag
  }

  Future<void> onCameraIdle() async {
    // Get the center of the visible map region
    if (mapController == null) return;

    try {
      final center = await mapController!.getVisibleRegion();
      final lat = (center.northeast.latitude + center.southwest.latitude) / 2;
      final lng = (center.northeast.longitude + center.southwest.longitude) / 2;

      log('[LocationVm] Camera idle at: $lat, $lng');

      // Get address for the new position
      final address = await _placesService.getAddressFromCoordinates(lat, lng);
      if (address != null && address.isNotEmpty) {
        log('[LocationVm] Got address: $address');
        selectedPlace = PlaceDetails(
          formattedAddress: address,
          latitude: lat,
          longitude: lng,
        );

        _updateSearchTextSilently(address);

        // Update marker with new info
        markers.clear();
        markers.add(
          Marker(
            markerId: const MarkerId('selected_location'),
            position: LatLng(lat, lng),
            infoWindow: InfoWindow(
              title: 'Selected Location',
              snippet: address,
            ),
          ),
        );

        notifyListeners();
      }
    } catch (e) {
      log('[LocationVm] Error in onCameraIdle: $e');
    }
  }

  void clearSearch() {
    searchController.clear();
    searchResults = [];
    isSearching = false;
    showSearchOverlay = false;
    notifyListeners();
  }

  void hideOverlay() {
    showSearchOverlay = false;
    notifyListeners();
  }

  // Debug method - remove in production
  Future<void> testAPI() async {
    log('[LocationVm] Testing API...');
    final results = await _placesService.searchPlaces('Paris');
    log('[LocationVm] Test results: ${results.length}');
    if (results.isNotEmpty) {
      log('[LocationVm] First result: ${results[0].description}');
    }
  }

  PlaceDetails? getSelectedLocation() {
    return selectedPlace;
  }

  @override
  void dispose() {
    log('[LocationVm] Disposing...');
    _debounce?.cancel();
    searchController.removeListener(_onSearchChanged);
    searchFocusNode.removeListener(_onFocusChange);
    searchController.dispose();
    searchFocusNode.dispose();
    // Don't dispose mapController here - GoogleMap widget handles it
    mapController = null;
    super.dispose();
  }
}
