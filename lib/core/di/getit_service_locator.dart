import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/update_profile/data/repository/update_profile_repository_impl.dart';
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/repository/update_profile_repository.dart';
import 'package:movies_app/features/update_profile/domain/use_cases/update_profile_use_case.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import 'auth_di.dart';
import 'getit_service_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
void setupDependencies(){
  getIt.init();

  getIt.registerLazySingleton<UpdateProfileRepository>(
        ()=>UpdateProfileRepositoryImpl(),
  );

  getIt.registerLazySingleton<UpdateProfileUseCase>(
        ()=>UpdateProfileUseCase(getIt<UpdateProfileRepository>()),
  );

  getIt.registerCachedFactoryParam<UpdateProfileCubit,ProfileEntity,void>(
    (profile, _) => UpdateProfileCubit(
        name: profile.name,
        phone: profile.phone,
        avatarId: profile.avatarId,
        updateProfileUseCase: getIt<UpdateProfileUseCase>(),
    ),
  );

  registerAuthDependencies(getIt);
}