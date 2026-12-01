
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:movies_app/features/auth/data/auth_remote_data_source.dart';
import 'package:movies_app/features/auth/data/auth_repository_impl.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';
import 'package:movies_app/features/auth/domain/use_cases/login_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/register_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:movies_app/features/auth/domain/sign_in_with_google_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/search_tab/domain/use_cases/search_movies_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/search_tab/presentation/view_model/search_tab_cubit.dart';


import '../../features/auth/domain/use_cases/delete_acc_use_case.dart';
import '../../features/auth/domain/use_cases/get_current_user_use_case.dart';
import '../../features/auth/domain/use_cases/logout_use_case.dart';

void registerAuthDependencies(GetIt getIt) {
  getIt
    ..registerLazySingleton<FirebaseAuth>(
          () => FirebaseAuth.instance,
    )
    ..registerLazySingleton<FirebaseFirestore>(
          () => FirebaseFirestore.instance,
    )
    ..registerLazySingleton<AuthRemoteDataSource>(
          () => AuthRemoteDataSourceImpl(getIt(), getIt()),
    )
    ..registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<LoginUseCase>(
          () => LoginUseCase(getIt()),
    )
    ..registerLazySingleton<RegisterUseCase>(
          () => RegisterUseCase(getIt()),
    )
    ..registerLazySingleton<ResetPasswordUseCase>(
          () => ResetPasswordUseCase(getIt()),
    )
     ..registerLazySingleton(() => SignInWithGoogleUseCase(getIt()))
    ..registerFactory<AuthCubit>(
          () => AuthCubit(
        loginUseCase: getIt(),
        registerUseCase: getIt(),
        resetPasswordUseCase: getIt(),
        signInWithGoogleUseCase: getIt(),
    // lazy singleton because  no need to store changing info between diff calls
    // it only request the current  user from repo
    ..registerLazySingleton<GetCurrentUserUseCase>(
          () => GetCurrentUserUseCase(getIt()),
    )
    ..registerLazySingleton<DeleteAccUseCase>(
          () => DeleteAccUseCase(getIt()),
    )
    ..registerLazySingleton<LogoutUseCase>(
          () => LogoutUseCase(getIt()),
    )

    ..registerFactory<AuthCubit>(
          () => AuthCubit(
            loginUseCase: getIt(),
            registerUseCase: getIt(),
            resetPasswordUseCase: getIt(),
            deleteAccUseCase: getIt(),
            logoutUseCase: getIt(),
      ),
    );
  
getIt
  ..registerLazySingleton(() => SearchMoviesUseCase(getIt()))
  ..registerFactory(() => SearchTabCubit(getIt()));
  
    
}
