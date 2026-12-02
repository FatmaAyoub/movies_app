import 'package:equatable/equatable.dart';

import 'package:movies_app/features/auth/domain/user_entity.dart';


sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthSuccess extends AuthState {
  const AuthSuccess(this.user);
  final UserEntity user;

  @override
  List<Object?> get props => [user];
}

class AuthPasswordResetSent extends AuthState {
  const AuthPasswordResetSent();
}

class AuthAccDeleted extends AuthState {
  const AuthAccDeleted();
}

class AuthLoggedOut extends AuthState {
  const AuthLoggedOut();
}

class AuthFailure extends AuthState {
  const AuthFailure(this.messageKey);
  final String messageKey;

  @override
  List<Object?> get props => [messageKey];
}

class AuthGoogleLoading extends AuthState {
  const AuthGoogleLoading();
}