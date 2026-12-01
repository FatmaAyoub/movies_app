import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';

class DeleteAccUseCase {
  final AuthRepository _repository;

  DeleteAccUseCase(this._repository);

  Future<Either<Failure,bool>> call(){
    return _repository.deleteAccount();
  }
}