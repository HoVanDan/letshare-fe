// Test file to debug location features
// Run this to test Google Places API

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:letshare/src/services/location/google_places_service.dart';
import 'package:letshare/src/services/location/location_service.dart';

Future<void> testGooglePlacesAPI() async {
  print('=== Testing Google Places API ===');

  // Check API key
  final apiKey = dotenv.env['GOOGLE_API_KEY_ANDROID'];
  print('API Key: ${apiKey?.substring(0, 10)}... (${apiKey?.length} chars)');

  if (apiKey == null || apiKey.isEmpty) {
    print('❌ ERROR: API key not found in .env file!');
    return;
  }

  final placesService = GooglePlacesService();

  // Test 1: Search places
  print('\n--- Test 1: Search Places ---');
  try {
    final results = await placesService.searchPlaces('Paris');
    print('✅ Search results: ${results.length} places found');
    if (results.isNotEmpty) {
      print('First result: ${results.first.description}');
    }
  } catch (e) {
    print('❌ Search error: $e');
  }

  // Test 2: Get place details
  print('\n--- Test 2: Get Place Details ---');
  try {
    final results = await placesService.searchPlaces('Eiffel Tower');
    if (results.isNotEmpty) {
      final placeId = results.first.placeId;
      final details = await placesService.getPlaceDetails(placeId);
      if (details != null) {
        print('✅ Place details retrieved');
        print('Address: ${details.formattedAddress}');
        print('Coordinates: ${details.latitude}, ${details.longitude}');
      } else {
        print('❌ Failed to get place details');
      }
    }
  } catch (e) {
    print('❌ Place details error: $e');
  }

  // Test 3: Reverse geocoding
  print('\n--- Test 3: Reverse Geocoding ---');
  try {
    final address = await placesService.getAddressFromCoordinates(
      48.8584, // Eiffel Tower latitude
      2.2945, // Eiffel Tower longitude
    );
    if (address != null) {
      print('✅ Address: $address');
    } else {
      print('❌ Failed to get address');
    }
  } catch (e) {
    print('❌ Reverse geocoding error: $e');
  }

  print('\n=== Test Complete ===');
}

Future<void> testLocationService() async {
  print('=== Testing Location Service ===');

  final locationService = LocationService();

  // Test: Get current position
  print('\n--- Test: Get Current Position ---');
  try {
    final position = await locationService.getCurrentPosition();
    if (position != null) {
      print('✅ Current position retrieved');
      print('Latitude: ${position.latitude}');
      print('Longitude: ${position.longitude}');
    } else {
      print('❌ Failed to get current position');
      print('Make sure location permissions are granted');
    }
  } catch (e) {
    print('❌ Location error: $e');
  }

  print('\n=== Test Complete ===');
}

// Add this to your main() or a test button:
// await testGooglePlacesAPI();
// await testLocationService();
