// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:movies_app/core/di/register_module.dart' as _i114;
import 'package:movies_app/features/main_navigation/tabs/browse_tab/data/data_source/remote/browse_remote_data_source.dart'
    as _i370;
import 'package:movies_app/features/main_navigation/tabs/browse_tab/data/repositories/browse_repository_impl.dart'
    as _i631;
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/repositories/browse_repository.dart'
    as _i140;
import 'package:movies_app/features/main_navigation/tabs/browse_tab/domain/use_cases/get_movies_by_genre_use_case.dart'
    as _i841;
import 'package:movies_app/features/main_navigation/tabs/browse_tab/presentation/cubit/browse_cubit.dart'
    as _i844;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i370.BrowseRemoteDataSource>(
      () => _i370.BrowseRemoteDataSource(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i140.BrowseRepository>(
      () => _i631.BrowseRepositoryImpl(
        remoteDataSource: gh<_i370.BrowseRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i841.GetMoviesByGenreUseCase>(
      () => _i841.GetMoviesByGenreUseCase(
        repository: gh<_i140.BrowseRepository>(),
      ),
    );
    gh.factory<_i844.BrowseCubit>(
      () => _i844.BrowseCubit(
        getMoviesByGenreUseCase: gh<_i841.GetMoviesByGenreUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i114.RegisterModule {}
