import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/features/auth/data/auth_remote_data_source.dart';
import 'package:movies_app/features/auth/domain/auth_repository.dart';
import 'package:movies_app/features/auth/domain/user_entity.dart';


class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote);
  final AuthRemoteDataSource _remote;

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) =>
      _guard(() => _remote.login(email: email, password: password));

  @override
  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  }) =>
      _guard(() => _remote.register(
            name: name,
            email: email,
            password: password,
            phone: phone,
            avatarIndex: avatarIndex,
          ));

  @override
  Future<Either<Failure, Unit>> resetPassword(String email) =>
      _guard(() async {
        await _remote.resetPassword(email);
        return unit;
      });
  @override
Future<Either<Failure, UserEntity>> signInWithGoogle() =>
    _guard(() => _remote.signInWithGoogle());
 
  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } on FirebaseAuthException catch (e) {
      return Left(Failure(_authErrorKey(e.code)));
    } catch (_) {
      return const Left(Failure('errorUnknown'));
    }
  }

  String _authErrorKey(String code) {
    switch (code) {
      case 'invalid-email':
        return 'errorInvalidEmail';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'errorInvalidCredential';
      case 'email-already-in-use':
        return 'errorEmailInUse';
      case 'weak-password':
        return 'errorWeakPassword';
      case 'network-request-failed':
        return 'errorNetwork';
      case 'too-many-requests':
        return 'errorTooManyRequests';
      case 'user-disabled':
        return 'errorUserDisabled';
      default:
        return 'errorUnknown';

    }
  }

  // _guard() 3ashan yecatch any error , and returns failure or user entity
  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() => _guard(() => _remote.getCurrentUser(),);

  @override
  Future<Either<Failure,bool>> deleteAccount()
  => _guard(() async{
    await _remote.deleteAccount();
    return true;
  },);

  @override
  Future<Either<Failure, bool>> logout() => _guard(() async{
    await _remote.logout();
    return true;
  },);
}