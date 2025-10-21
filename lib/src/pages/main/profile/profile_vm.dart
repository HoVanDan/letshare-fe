import 'package:letshare/src/base/base_vm.dart';
import 'package:letshare/src/models/app_user_model.dart';
import 'package:letshare/src/models/common_model.dart';
import 'package:letshare/src/models/onboarding_model.dart';
import 'package:letshare/src/models/profile_model.dart';
import 'package:letshare/src/pages/main/home/home_vm.dart';
import 'package:letshare/src/services/remote/code_error.dart';
import 'package:letshare/src/utils/enum.dart';

class ProfileVm extends BaseViewModel {
  AppUserModel _appUser = AppUserModel();
  AppUserModel get appUser => _appUser;
  ProfileModel get profile => _appUser.profile ?? ProfileModel();

  List<DateType> selectedDay = [];

  OnboardingModel _onboarding = OnboardingModel();
  OnboardingModel get onboarding => _onboarding;

  List<CommonModel>? get preferredMeals {
    return _onboarding.foodPreferences?.map((e) {
      return CommonModel()
        ..id = e.hashCode
        ..value = e
        ..name = e;
    }).toList();
  }

  @override
  void onInit() {
    _appUser = prefs.appUser ?? AppUserModel();
    notifyListeners();
    appUserEventBus.on<AppUserModel>().listen((event) {
      _appUser = event;
      notifyListeners();
    });
    getOnboardUser();
  }

  void setDayType(DateType dateType) {
    if (selectedDay.contains(dateType)) {
      selectedDay.remove(dateType);
    } else {
      selectedDay.add(dateType);
    }
    notifyListeners();
  }

  Future<void> getOnboardUser() async {
    api.userServices
        ?.getOnboardUser()
        .then((response) {
          if (response.success) {
            _onboarding = response.data ?? OnboardingModel();
            notifyListeners();
          }
        })
        .catchError((onError) {
          final message = onError.message as String;
          showError(message.toLang ?? message);
        });
  }
}
