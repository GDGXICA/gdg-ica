part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}


class AuthSignInRequested extends AuthEvent {}

class AuthSignOutRequested extends AuthEvent {}

class AuthGuestSignInRequested extends AuthEvent {}

class AuthCheckStatus extends AuthEvent {}