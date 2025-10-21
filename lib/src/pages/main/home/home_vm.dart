import 'package:event_bus/event_bus.dart';
import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/models/app_user_model.dart';

EventBus appUserEventBus = EventBus();

class HomeVM extends BaseViewModel {
  AppUserModel _appUser = AppUserModel();
  AppUserModel get appUser => _appUser;

  @override
  void onInit() {
    _appUser = prefs.appUser ?? AppUserModel();
    notifyListeners();
    appUserEventBus.on<AppUserModel>().listen((event) {
      _appUser = event;
      notifyListeners();
    });
  }
}
