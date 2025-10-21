import 'dart:async';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionsService {
  //Location permission
  static Future<bool> get location async {
    if (await Permission.locationWhenInUse.serviceStatus.isEnabled) {
      final permission = await Permission.locationWhenInUse.status;
      if (permission.isGranted) return true;

      await Permission.locationWhenInUse.request();
      if (await Permission.locationWhenInUse.isGranted) return true;

      if (await Permission.locationWhenInUse.isRestricted) return false;

      if (await Permission.locationWhenInUse.isPermanentlyDenied ||
          await Permission.locationWhenInUse.isDenied) {
        return false;
      }
      return false;
    } else {
      return false;
    }
  }

  // Storage permission
  static Future<bool> get storage async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      final sdkInt = androidInfo.version.sdkInt;
      if (sdkInt >= 30) {
        final permission = sdkInt >= 30
            ? await Permission.manageExternalStorage.status
            : await Permission.storage.status;
        if (permission.isGranted) return true;
        sdkInt >= 30
            ? await Permission.manageExternalStorage.request()
            : await Permission.storage.request();
        if (sdkInt >= 30
            ? await Permission.manageExternalStorage.isGranted
            : await Permission.storage.isGranted) {
          return true;
        }
        if (sdkInt >= 30
            ? await Permission.manageExternalStorage.isRestricted
            : await Permission.storage.isRestricted) {
          return false;
        }
        if (sdkInt >= 30
            ? await Permission.manageExternalStorage.isPermanentlyDenied
            : await Permission.storage.isPermanentlyDenied) {
          await openAppSettings();
        }
      }
    } else {
      final permission = await Permission.storage.status;
      if (permission.isGranted) return true;
      await Permission.storage.request();
      if (await Permission.storage.isGranted) return true;
      if (await Permission.storage.isRestricted) return false;
      if (await Permission.storage.isPermanentlyDenied) {
        await openAppSettings();
      }
    }
    return false;
  }

  // Camera permission
  static Future<bool> get camera async {
    final permission = await Permission.camera.status;
    if (permission.isGranted) return true;

    await Permission.camera.request();
    if (await Permission.camera.isGranted) return true;
    if (await Permission.camera.isRestricted) return false;

    if (await Permission.camera.isPermanentlyDenied ||
        await Permission.camera.isDenied) {}
    return false;
  }

  // Photos permission
  static Future<bool> get photos async {
    final permission = await Permission.photos.status;
    if (permission.isGranted) return true;

    await Permission.photos.request();
    if (await Permission.photos.isGranted) return true;

    if (await Permission.photos.isRestricted) return false;

    if (await Permission.photos.isPermanentlyDenied ||
        await Permission.photos.isDenied) {}
    return false;
  }

  // Contacts permission
  static Future<bool> get contacts async {
    final permission = await Permission.contacts.status;
    if (permission.isGranted) return true;

    await Permission.contacts.request();
    if (await Permission.contacts.isGranted) return true;

    if (await Permission.contacts.isRestricted) return false;

    if (await Permission.contacts.isPermanentlyDenied ||
        await Permission.contacts.isDenied) {}
    return false;
  }

  // Microphone permission
  static Future<bool> get microphone async {
    final permission = await Permission.microphone.status;
    if (permission.isGranted) return true;

    await Permission.microphone.request();
    if (await Permission.microphone.isGranted) return true;

    if (await Permission.microphone.isRestricted) return false;

    if (await Permission.microphone.isPermanentlyDenied ||
        await Permission.microphone.isDenied) {}
    return false;
  }

  // Notification permission
  static Future<bool> get notification async {
    final permission = await Permission.notification.status;
    if (permission.isGranted) return true;

    await Permission.notification.request();
    if (await Permission.notification.isGranted) return true;

    if (await Permission.notification.isRestricted) return false;

    if (await Permission.notification.isPermanentlyDenied ||
        await Permission.notification.isDenied) {}
    return false;
  }

  // Sim card permission
  static Future<bool> get simCard async {
    final permission = await Permission.phone.status;
    if (permission.isGranted) return true;

    await Permission.phone.request();
    if (await Permission.phone.isGranted) return true;

    if (await Permission.phone.isRestricted) return false;

    if (await Permission.phone.isPermanentlyDenied ||
        await Permission.phone.isDenied) {}
    return false;
  }

  static Future<void> openAppSettings() async {
    await openAppSettings();
  }

  static Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }
}
