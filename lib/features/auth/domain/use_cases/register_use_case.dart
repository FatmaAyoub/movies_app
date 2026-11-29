
import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);
  final AuthRepository _repository;

  Future<Either<Failure, UserEntity>> call({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  }) =>
      _repository.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
        avatarIndex: avatarIndex,
      );
}