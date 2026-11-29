
import 'package:dartz/dartz.dart' show Either;
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);
  final AuthRepository _repository;

  Future<Either<Failure, UserEntity>> call({
    required String email,
    required String password,
  }) =>
      _repository.login(email: email, password: password);
}