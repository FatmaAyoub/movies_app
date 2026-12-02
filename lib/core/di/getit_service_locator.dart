import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:movies_app/features/auth/domain/use_cases/get_current_user_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/get_movies_list_count_use_case.dart';
import 'package:movies_app/features/main_navigation/tabs/profile_tab/presentation/cubit/profile_cubit.dart';
import 'package:movies_app/features/update_profile/data/repository/update_profile_repository_impl.dart';
import 'package:movies_app/features/update_profile/domain/entities/profile_entity.dart';
import 'package:movies_app/features/update_profile/domain/repository/update_profile_repository.dart';
import 'package:movies_app/features/update_profile/domain/use_cases/update_profile_use_case.dart';
import 'package:movies_app/features/update_profile/presentation/cubit/update_profile_cubit.dart';
import '../../features/main_navigation/tabs/profile_tab/domain/use_case/get_history_movies_use_case.dart';
import '../../features/main_navigation/tabs/profile_tab/domain/use_case/get_watchlist_movies_use_case.dart';
import '../../features/main_navigation/tabs/profile_tab/presentation/cubit/watch_list_cubit.dart';
import '../../features/movie_details/data/data_sources/movie_details_data_source.dart';
import '../../features/movie_details/data/data_sources/user_movies_data_source.dart';
import '../../features/movie_details/data/repo_impl/movie_details_repo_impl.dart';
import '../../features/movie_details/data/repo_impl/user_movies_repo_impl.dart';
import '../../features/movie_details/domain/repository/movie_details_repo.dart';
import '../../features/movie_details/domain/repository/user_movies_repo.dart';
import '../../features/movie_details/domain/use_cases/add_to_history_use_case.dart';
import '../../features/movie_details/domain/use_cases/get_movie_details_use_case.dart';
import '../../features/movie_details/domain/use_cases/get_similar_movies_use_case.dart';
import '../../features/movie_details/domain/use_cases/is_in_watchlist_use_case.dart';
import '../../features/movie_details/domain/use_cases/toggle_watchlist_use_case.dart';
import '../../features/movie_details/presentation/view_model/movie_details_cubit.dart';
import 'auth_di.dart';
import 'getit_service_locator.config.dart';

import '../../features/main_navigation/data/data_sources/home_tab_data_sources.dart';
import '../../features/main_navigation/data/repo_impl/home_tab_repo_impl.dart';
import '../../features/main_navigation/domain/repository/home_tab_repo.dart';
import '../../features/main_navigation/domain/use_cases/home_tab_use_case.dart';
import '../../features/main_navigation/presentation/view_model/home_tab_view_model/home_tab_cubit.dart';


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
  getIt.registerLazySingleton<MovieDetailsDataSource>(
        () => MovieDetailsDataSource(getIt<Dio>()),
  );

  getIt.registerLazySingleton<MovieDetailsRepo>(
        () => MovieDetailsRepoImpl(getIt<MovieDetailsDataSource>()),
  );

  getIt.registerLazySingleton<GetMovieDetailsUseCase>(
        () => GetMovieDetailsUseCase(getIt<MovieDetailsRepo>()),
  );

  getIt.registerLazySingleton<GetSimilarMoviesUseCase>(
        () => GetSimilarMoviesUseCase(getIt<MovieDetailsRepo>()),
  );

  getIt.registerFactoryParam<MovieDetailsCubit, int, void>(
        (movieId, _) => MovieDetailsCubit(
      movieId: movieId,
      getDetailsUseCase: getIt<GetMovieDetailsUseCase>(),
      getSimilarUseCase: getIt<GetSimilarMoviesUseCase>(),
      addToHistoryUseCase: getIt<AddToHistoryUseCase>(),
      isInWatchlistUseCase: getIt<IsInWatchlistUseCase>(),
      toggleWatchlistUseCase: getIt<ToggleWatchlistUseCase>(),
    ),
  );
  getIt.registerLazySingleton<UserMoviesDataSource>(
        () => UserMoviesDataSource(
      getIt<FirebaseAuth>(),
      getIt<FirebaseFirestore>(),
    ),
  );

  getIt.registerLazySingleton<UserMoviesRepo>(
        () => UserMoviesRepoImpl(getIt<UserMoviesDataSource>()),
  );

  getIt.registerLazySingleton<AddToHistoryUseCase>(
        () => AddToHistoryUseCase(getIt<UserMoviesRepo>()),
  );

  getIt.registerLazySingleton<IsInWatchlistUseCase>(
        () => IsInWatchlistUseCase(getIt<UserMoviesRepo>()),
  );

  getIt.registerLazySingleton<ToggleWatchlistUseCase>(
        () => ToggleWatchlistUseCase(getIt<UserMoviesRepo>()),
  );

  getIt.registerLazySingleton<GetWatchlistMoviesUseCase>(
        () => GetWatchlistMoviesUseCase(
          getIt<UserMoviesRepo>(),
          getIt<MovieDetailsRepo>(),
    ),
  );

  getIt.registerLazySingleton<GetHistoryMoviesUseCase>(
        () => GetHistoryMoviesUseCase(
      getIt<UserMoviesRepo>(),
      getIt<MovieDetailsRepo>(),
    ),
  );
  getIt.registerLazySingleton<GetMoviesListCountUseCase>(
        () => GetMoviesListCountUseCase(
      getIt<UserMoviesRepo>(),
    ),
  );
  getIt.registerFactory<WatchListCubit>(
        () => WatchListCubit(
          getIt<GetWatchlistMoviesUseCase>(),
          getIt<GetHistoryMoviesUseCase>(),
          getIt<GetMoviesListCountUseCase>(),
    ),
  );

  registerAuthDependencies(getIt);

  getIt.registerFactory<ProfileCubit>(
          () => ProfileCubit(getIt<GetCurrentUserUseCase>())
  );
}