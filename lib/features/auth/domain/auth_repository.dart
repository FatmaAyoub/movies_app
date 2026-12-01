import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';


abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  });

  Future<Either<Failure, Unit>> resetPassword(String email);
    Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future <Either<Failure,UserEntity>> getCurrentUser();

  Future<Either<Failure, bool>> deleteAccount();

  Future<Either<Failure, bool>> logout();
}