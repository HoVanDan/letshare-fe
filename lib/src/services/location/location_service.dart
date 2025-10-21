import 'dart:async';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal() {
    _geolocator = GeolocatorPlatform.instance;
  }

  GeolocatorPlatform _geolocator = GeolocatorPlatform.instance;
  StreamSubscription<Position>? _positionSubscription;

  final _locationSettings = defaultTargetPlatform == TargetPlatform.android
      ? AndroidSettings(distanceFilter: 1)
      : defaultTargetPlatform == TargetPlatform.iOS
          ? AppleSettings(
              activityType: ActivityType.fitness,
              distanceFilter: 1,
            )
          : const LocationSettings(distanceFilter: 1);

  Future<bool> handlePermission() async {
    final serviceEnabled = await _geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      log('[LocationService] Location service is disabled.');
      return false;
    }

    var permission = await _geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await _geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        log('[LocationService] Permission denied.');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      log('[LocationService] Permission denied forever.');
      return false;
    }

    return true;
  }

  /// Get current position one time
  Future<Position?> getCurrentPosition() async {
    if (!await handlePermission()) return null;

    try {
      return await _geolocator.getCurrentPosition(
          locationSettings: _locationSettings);
    } catch (e) {
      log('[LocationService] getCurrentPosition error: $e');
      return null;
    }
  }

  /// Start listening to position updates
  Future<void> startListening(Function(Position) onData) async {
    if (!await handlePermission()) return;

    _positionSubscription = _geolocator
        .getPositionStream(locationSettings: _locationSettings)
        .listen(onData, onError: (e) {
      log('[LocationService] Position stream error: $e');
    });

    log('[LocationService] Started position stream');
  }

  /// Stop listening to position updates
  Future<void> stopListening() async {
    await _positionSubscription?.cancel();
    _positionSubscription = null;
    log('[LocationService] Stopped position stream');
  }

  bool get isListening => _positionSubscription != null;

  void openLocationSettings() {
    _geolocator.openLocationSettings();
  }

  /// Calculates the distance between the supplied coordinates in meters.
  double distanceBetween(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return _geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }
}
