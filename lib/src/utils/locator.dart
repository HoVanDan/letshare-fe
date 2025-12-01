import 'package:get_it/get_it.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/router/auth_guard.dart';
import 'package:letshare/src/services/firebase/notification_service.dart';
import 'package:letshare/src/services/local/share_prefs.dart';
import 'package:letshare/src/services/location/location_service.dart';
import 'package:letshare/src/services/remote/api_client.dart';
import 'package:letshare/src/services/firebase/messaging_service.dart';
import 'package:letshare/src/services/socket/socket_service.dart';
import 'package:letshare/src/services/storage/storage_s3_uploader.dart';
import 'package:letshare/src/services/theme_service.dart';

GetIt locator = GetIt.instance;

void setUpInjector() {
  locator.registerLazySingleton(() => SharedPrefs());
  locator.registerLazySingleton(() => ThemeService());
  locator.registerLazySingleton(() => ApiClient());
  locator.registerLazySingleton(() => NotificationService());
  locator.registerLazySingleton(() => MessagingService());
  locator.registerLazySingleton(() => LocationService());
  locator.registerLazySingleton(() => SocketService());
  locator.registerLazySingleton(() => AppRouter(authGuard: AuthGuard()));
  locator.registerLazySingleton(() => StorageS3Uploader());
}
