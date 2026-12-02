import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';

class GetCurrentUserUseCase {
  final AuthRepository _repository ;

  GetCurrentUserUseCase(this._repository);

  Future<Either<Failure,UserEntity>> call (){
    return _repository.getCurrentUser();
  }
}