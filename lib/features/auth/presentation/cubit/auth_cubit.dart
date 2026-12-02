
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:movies_app/features/auth/domain/use_cases/login_use_case.dart';
// import 'package:movies_app/features/auth/domain/use_cases/register_use_case.dart';
// import 'package:movies_app/features/auth/domain/use_cases/reset_password_use_case.dart';
// import 'package:movies_app/features/auth/presentation/cubit/auth_state.dart';
// import 'package:movies_app/features/auth/domain/sign_in_with_google_use_case.dart';

// import '../../domain/use_cases/delete_acc_use_case.dart';
// import '../../domain/use_cases/logout_use_case.dart';


// class AuthCubit extends Cubit<AuthState> {
//   AuthCubit({
//     required LoginUseCase loginUseCase,
//     required RegisterUseCase registerUseCase,
//     required ResetPasswordUseCase resetPasswordUseCase,
//     required SignInWithGoogleUseCase signInWithGoogleUseCase,
//     required DeleteAccUseCase deleteAccUseCase,
//     required LogoutUseCase logoutUseCase,
//   })  : _loginUseCase = loginUseCase,
//         _registerUseCase = registerUseCase,
//         _resetPasswordUseCase = resetPasswordUseCase,
//         _signInWithGoogleUseCase = signInWithGoogleUseCase,
//         _deleteAccUseCase = deleteAccUseCase,
//         _logoutUseCase = logoutUseCase,
//         super(const AuthInitial());

//   final LoginUseCase _loginUseCase;
//   final RegisterUseCase _registerUseCase;
//   final ResetPasswordUseCase _resetPasswordUseCase;
//   final SignInWithGoogleUseCase _signInWithGoogleUseCase;
//   final DeleteAccUseCase _deleteAccUseCase;
//   final LogoutUseCase _logoutUseCase;

//   Future<void> login({required String email, required String password}) async {
//     emit(const AuthLoading());
//     final result = await _loginUseCase(email: email, password: password);
//     if (isClosed) return;
//     result.fold(
//       (failure) => emit(AuthFailure(failure.messageKey)),
//       (user) => emit(AuthSuccess(user)),
//     );
//   }

//   Future<void> register({
//     required String name,
//     required String email,
//     required String password,
//     required String phone,
//     required int avatarIndex,
//   }) async {
//     emit(const AuthLoading());
//     final result = await _registerUseCase(
//       name: name,
//       email: email,
//       password: password,
//       phone: phone,
//       avatarIndex: avatarIndex,
//     );
//     if (isClosed) return;
//     result.fold(
//       (failure) => emit(AuthFailure(failure.messageKey)),
//       (user) => emit(AuthSuccess(user)),
//     );
//   }

//   Future<void> resetPassword(String email) async {
//     emit(const AuthLoading());
//     final result = await _resetPasswordUseCase(email);
//     if (isClosed) return;
//     result.fold(
//       (failure) => emit(AuthFailure(failure.messageKey)),
//       (_) => emit(const AuthPasswordResetSent()),
//     );
//   }

//   Future<void> deleteAccount() async{
//     emit(const AuthLoading());

//     final result = await _deleteAccUseCase();
//     if (isClosed) return;
//     result.fold(
//           (failure) => emit(AuthFailure(failure.messageKey)),
//           (_) => emit(const AuthAccDeleted()),
//     );
//   }

//   Future<void> logout()async{
//     emit(const AuthLoading());
    
//     final result = await _logoutUseCase();
    
//     if(isClosed)return ;

//     result.fold(
//           (failure) => emit(AuthFailure(failure.messageKey)),
//           (_) => emit(const AuthLoggedOut()),
//     );
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movies_app/features/auth/domain/use_cases/login_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/register_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:movies_app/features/auth/domain/sign_in_with_google_use_case.dart';

import '../../domain/use_cases/delete_acc_use_case.dart';
import '../../domain/use_cases/logout_use_case.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required SignInWithGoogleUseCase signInWithGoogleUseCase,
    required DeleteAccUseCase deleteAccUseCase,
    required LogoutUseCase logoutUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _resetPasswordUseCase = resetPasswordUseCase,
        _signInWithGoogleUseCase = signInWithGoogleUseCase,
        _deleteAccUseCase = deleteAccUseCase,
        _logoutUseCase = logoutUseCase,
        super(const AuthInitial());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  final DeleteAccUseCase _deleteAccUseCase;
  final LogoutUseCase _logoutUseCase;

  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading());
    final result = await _loginUseCase(email: email, password: password);
    if (isClosed) return;
    result.fold(
      (failure) => emit(AuthFailure(failure.messageKey)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthLoading());
    final result = await _signInWithGoogleUseCase();
    if (isClosed) return;
    result.fold(
      (failure) => emit(AuthFailure(failure.messageKey)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String phone,
    required int avatarIndex,
  }) async {
    emit(const AuthLoading());
    final result = await _registerUseCase(
      name: name,
      email: email,
      password: password,
      phone: phone,
      avatarIndex: avatarIndex,
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(AuthFailure(failure.messageKey)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> resetPassword(String email) async {
    emit(const AuthLoading());
    final result = await _resetPasswordUseCase(email);
    if (isClosed) return;
    result.fold(
      (failure) => emit(AuthFailure(failure.messageKey)),
      (_) => emit(const AuthPasswordResetSent()),
    );
  }

  Future<void> deleteAccount() async {
    emit(const AuthLoading());

    final result = await _deleteAccUseCase();
    if (isClosed) return;
    result.fold(
      (failure) => emit(AuthFailure(failure.messageKey)),
      (_) => emit(const AuthAccDeleted()),
    );
  }

  Future<void> logout() async {
    emit(const AuthLoading());

    final result = await _logoutUseCase();

    if (isClosed) return;

    result.fold(
      (failure) => emit(AuthFailure(failure.messageKey)),
      (_) => emit(const AuthLoggedOut()),
    );
  }
}