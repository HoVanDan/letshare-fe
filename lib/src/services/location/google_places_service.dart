import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geolocator/geolocator.dart';

class GooglePlacesService {
  static final GooglePlacesService _instance = GooglePlacesService._internal();
  factory GooglePlacesService() => _instance;
  GooglePlacesService._internal();

  final Dio _dio = Dio();
  String get _apiKey => dotenv.env['GOOGLE_API_KEY_ANDROID'] ?? '';

  /// Search places using autocomplete
  Future<List<PlacePrediction>> searchPlaces(String query) async {
    if (query.isEmpty) return [];

    log('[GooglePlacesService] Searching for: $query');
    log('[GooglePlacesService] API Key: ${_apiKey.substring(0, 10)}...');

    try {
      final url =
          'https://maps.googleapis.com/maps/api/place/autocomplete/json';
      final params = {
        'input': query,
        'key': _apiKey,
        'language': 'fr',
        // Add components to restrict to France (optional)
        // 'components': 'country:fr',
      };

      log('[GooglePlacesService] Calling: $url');
      log('[GooglePlacesService] Params: $params');

      final response = await _dio.get(url, queryParameters: params);

      log('[GooglePlacesService] Response status: ${response.statusCode}');
      log('[GooglePlacesService] Full response: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        final status = data['status'];

        log('[GooglePlacesService] API Status: $status');

        if (status == 'OK') {
          final predictions =
              (data['predictions'] as List)
                  .map((e) => PlacePrediction.fromJson(e))
                  .toList();
          log('[GooglePlacesService] Found ${predictions.length} predictions');
          return predictions;
        } else {
          // Log all error details
          log('[GooglePlacesService] ❌ API Error: $status');
          if (data.containsKey('error_message')) {
            log(
              '[GooglePlacesService] Error message: ${data['error_message']}',
            );
          }
          if (data.containsKey('predictions')) {
            log('[GooglePlacesService] Predictions: ${data['predictions']}');
          }

          // Common error statuses:
          // ZERO_RESULTS - No results found
          // OVER_QUERY_LIMIT - Quota exceeded
          // REQUEST_DENIED - API key invalid or API not enabled
          // INVALID_REQUEST - Missing required parameter
        }
      } else {
        log('[GooglePlacesService] HTTP Error: ${response.statusCode}');
        log('[GooglePlacesService] Response: ${response.data}');
      }
    } catch (e, stackTrace) {
      log('[GooglePlacesService] ❌ Exception: $e');
      log('[GooglePlacesService] StackTrace: $stackTrace');
    }

    return [];
  }

  /// Get place details by place_id
  Future<PlaceDetails?> getPlaceDetails(String placeId) async {
    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/place/details/json',
        queryParameters: {
          'place_id': placeId,
          'key': _apiKey,
          'language': 'fr',
          'fields': 'geometry,formatted_address,name,address_components',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'OK') {
          return PlaceDetails.fromJson(data['result']);
        } else {
          log('[GooglePlacesService] Error: ${data['status']}');
        }
      }
    } catch (e) {
      log('[GooglePlacesService] getPlaceDetails error: $e');
    }

    return null;
  }

  /// Reverse geocoding - get address from coordinates
  Future<String?> getAddressFromCoordinates(double lat, double lng) async {
    try {
      final response = await _dio.get(
        'https://maps.googleapis.com/maps/api/geocode/json',
        queryParameters: {
          'latlng': '$lat,$lng',
          'key': _apiKey,
          'language': 'fr',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'OK' && data['results'].isNotEmpty) {
          return data['results'][0]['formatted_address'];
        } else {
          log('[GooglePlacesService] Error: ${data['status']}');
        }
      }
    } catch (e) {
      log('[GooglePlacesService] getAddressFromCoordinates error: $e');
    }

    return null;
  }

  /// Get current location address
  Future<PlaceDetails?> getCurrentLocationAddress(Position position) async {
    final address = await getAddressFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (address != null) {
      return PlaceDetails(
        formattedAddress: address,
        latitude: position.latitude,
        longitude: position.longitude,
        name: 'Current Location',
      );
    }

    return null;
  }
}

class PlacePrediction {
  final String placeId;
  final String description;
  final String? mainText;
  final String? secondaryText;

  PlacePrediction({
    required this.placeId,
    required this.description,
    this.mainText,
    this.secondaryText,
  });

  factory PlacePrediction.fromJson(Map<String, dynamic> json) {
    return PlacePrediction(
      placeId: json['place_id'],
      description: json['description'],
      mainText: json['structured_formatting']?['main_text'],
      secondaryText: json['structured_formatting']?['secondary_text'],
    );
  }
}

class PlaceDetails {
  final String? placeId;
  final String? formattedAddress;
  final double latitude;
  final double longitude;
  final String? name;
  final List<AddressComponent>? addressComponents;

  PlaceDetails({
    this.placeId,
    this.formattedAddress,
    required this.latitude,
    required this.longitude,
    this.name,
    this.addressComponents,
  });

  factory PlaceDetails.fromJson(Map<String, dynamic> json) {
    final geometry = json['geometry'];
    final location = geometry['location'];

    return PlaceDetails(
      placeId: json['place_id'],
      formattedAddress: json['formatted_address'],
      latitude: location['lat'],
      longitude: location['lng'],
      name: json['name'],
      addressComponents:
          json['address_components'] != null
              ? (json['address_components'] as List)
                  .map((e) => AddressComponent.fromJson(e))
                  .toList()
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'place_id': placeId,
      'formatted_address': formattedAddress,
      'latitude': latitude,
      'longitude': longitude,
      'name': name,
    };
  }
}

class AddressComponent {
  final String longName;
  final String shortName;
  final List<String> types;

  AddressComponent({
    required this.longName,
    required this.shortName,
    required this.types,
  });

  factory AddressComponent.fromJson(Map<String, dynamic> json) {
    return AddressComponent(
      longName: json['long_name'],
      shortName: json['short_name'],
      types: List<String>.from(json['types']),
    );
  }
}
