import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';

class SignInWithGoogleUseCase {
  const SignInWithGoogleUseCase(this._repository);
  final AuthRepository _repository;

  Future<Either<Failure, UserEntity>> call() => _repository.signInWithGoogle();
}









// import 'package:dartz/dartz.dart';
// import 'package:movies_app/core/errors/failure.dart';
// import 'package:movies_app/features/auth/domain/auth_repository.dart';
// import 'package:movies_app/features/auth/domain/user_entity.dart';

// class SignInWithGoogleUseCase {
//   const SignInWithGoogleUseCase(this._repository);
//   final AuthRepository _repository;

//   Future<Either<Failure, UserEntity>> call() => _repository.signInWithGoogle();
// }
