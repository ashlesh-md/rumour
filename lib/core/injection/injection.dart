import 'package:get_it/get_it.dart';
import 'package:rumour/core/preferences/app_preferences.dart';

GetIt mainModule = GetIt.asNewInstance();

class Injection {
  void inject() {
    mainModule.registerLazySingleton<AppPreferences>(() => AppPreferences());
  }
}
