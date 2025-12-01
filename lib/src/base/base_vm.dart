import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/generated/l10n.dart';
import 'package:letshare/src/services/firebase/messaging_service.dart';
import 'package:letshare/src/services/firebase/notification_service.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/services/location/location_service.dart';
import 'package:letshare/src/services/remote/api_client.dart';
import 'package:letshare/src/utils/locator.dart';

enum ChangeState { loading, blank, page, serverError, clone }

abstract class BaseViewModel extends ChangeNotifier {
  final api = locator<ApiClient>();
  final prefs = locator<SharedPrefs>();
  final messaging = locator<MessagingService>();
  final notification = locator<NotificationService>();
  final geolocator = locator<LocationService>();
  final appRouter = locator<AppRouter>();

  bool _disposed = false;
  bool _isFirst = true;
  bool _showLoading = false;
  bool isLoading = false;
  bool isSaved = false;
  ChangeState state = ChangeState.page;
  VoidCallback? onShowLoading, onHideLoading;
  Function(String?)? onLogOut;

  void Function(String)? onShowInfo;
  void Function(String)? onShowWarning;
  void Function(String)? onShowSuccess;
  void Function(String)? onShowError;

  BaseViewModel() {
    WidgetsBinding.instance.addPostFrameCallback((_) => onInit());
  }

  @protected
  void onInit();

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  void showLoading() {
    if (!_showLoading) {
      _showLoading = true;
      isLoading = true;
      onShowLoading?.call();
    }
  }

  void hideLoading() {
    if (_showLoading) {
      _showLoading = false;
      isLoading = false;
      onHideLoading?.call();
    }
  }

  void changeState(ChangeState newState) {
    state = newState;
    notifyListeners();
  }

  void showInfo(String message) {
    hideLoading();
    onShowInfo?.call(message);
  }

  void showWarning(String message) {
    hideLoading();
    onShowWarning?.call(message);
  }

  void showSuccess(String message) {
    hideLoading();
    onShowSuccess?.call(message);
  }

  void showError(String message) {
    hideLoading();
    onShowError?.call(message);
  }

  void appLogOut({String? email}) {
    onLogOut?.call(email);
  }

  void showErrorConnection() {
    hideLoading();
    (Connectivity().checkConnectivity()).then((result) {
      if (result.contains(ConnectivityResult.none)) {
        showError(S.current.messageErrorLostConnect);
        return;
      }
      showError(S.current.messageErrorProcessFailed);
    });
  }

  void appear() {
    if (_isFirst) {
      _isFirst = false;
      return;
    }
    try {
      onAppear.call();
    } catch (_) {}
  }

  external void onAppear();

  void disAppear() {
    if (_isFirst) return;
    try {
      onDisAppear();
    } catch (_) {}
  }

  external void onDisAppear();
}
