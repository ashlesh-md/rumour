import 'package:get_it/get_it.dart';
import 'package:rumour/core/preferences/app_preferences.dart';
import 'package:rumour/feature/chat_room/data/datasource/chat_firestore_datasource.dart';
import 'package:rumour/feature/chat_room/data/repository/chat_repository_impl.dart';
import 'package:rumour/feature/chat_room/domain/repository/chat_repository.dart';
import 'package:rumour/feature/room_access/data/repository/user_repository_impl.dart';
import 'package:rumour/feature/room_access/domain/repository/user_repository.dart';
import 'package:rumour/feature/room_access/domain/usecase/resolve_user_identity_usecase.dart';

GetIt mainModule = GetIt.asNewInstance();

class Injection {
  void inject() {
    mainModule.registerLazySingleton<AppPreferences>(() => AppPreferences());
    mainModule.registerFactory<UserRepository>(
      () => UserRepositoryImpl(appPreferences: mainModule()),
    );
    mainModule.registerFactory<ResolveUserIdentityUsecase>(
      () => ResolveUserIdentityUsecase(userRepository: mainModule()),
    );
    mainModule.registerFactory<ChatFirestoreDataSource>(
      () => ChatFirestoreDataSource(),
    );
    mainModule.registerFactory<ChatRepository>(
      () => ChatRepositoryImpl(mainModule()),
    );
  }
}
