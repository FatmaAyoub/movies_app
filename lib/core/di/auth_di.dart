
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
    ..registerFactory<AuthCubit>(
          () => AuthCubit(
        loginUseCase: getIt(),
        registerUseCase: getIt(),
        resetPasswordUseCase: getIt(),
      ),
    );
}
