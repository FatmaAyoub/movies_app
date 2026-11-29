
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movies_app/features/auth/domain/use_cases/login_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/register_use_case.dart';
import 'package:movies_app/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:movies_app/features/auth/presentation/cubit/auth_state.dart';


class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _resetPasswordUseCase = resetPasswordUseCase,
        super(const AuthInitial());

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;

  Future<void> login({required String email, required String password}) async {
    emit(const AuthLoading());
    final result = await _loginUseCase(email: email, password: password);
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
}