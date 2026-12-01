import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/auth/domain/use_cases/get_current_user_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/profile_cubit.dart';
import 'package:movies_app/features/update_profile/data/repository/update_profile_repository_impl.dart';
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/repository/update_profile_repository.dart';
import 'package:movies_app/features/update_profile/domain/use_cases/update_profile_use_case.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import 'auth_di.dart';
import 'getit_service_locator.config.dart';

import '../../features/main_navigation/data/data_sources/home_tab_data_sources.dart';
import '../../features/main_navigation/data/repo_impl/home_tab_repo_impl.dart';
import '../../features/main_navigation/domain/repository/home_tab_repo.dart';
import '../../features/main_navigation/domain/use_cases/home_tab_use_case.dart';
import '../../features/main_navigation/presentation/view_model/home_tab_view_model/home_tab_cubit.dart';
import '../constants/api_constants.dart';

final getIt = GetIt.instance;

@InjectableInit()
void setupDependencies(){
  getIt.init();

  getIt.registerLazySingleton<UpdateProfileRepository>(
        ()=>UpdateProfileRepositoryImpl(
          getIt<FirebaseAuth>(),
          getIt<FirebaseFirestore>(),
        ),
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

  getIt.registerLazySingleton<HomeTabDataSources>(
        ()=> HomeTabDataSources(getIt<Dio>()),
  );

  getIt.registerLazySingleton<HomeTabRepo>(
        ()=> HomeTabRepoImpl(getIt<HomeTabDataSources>()),
  );

  getIt.registerLazySingleton<HomeTabUseCase>(
        ()=> HomeTabUseCase(getIt<HomeTabRepo>()),
  );

  getIt.registerFactoryParam<HomeCubit, String, void>(
        (genre, _) => HomeCubit(
      genre: genre,
      getMoviesUseCase: getIt<HomeTabUseCase>(),
    ),
  );

  registerAuthDependencies(getIt);

  getIt.registerFactory<ProfileCubit>(
          () => ProfileCubit(getIt<GetCurrentUserUseCase>())
  );
}