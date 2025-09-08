part of 'auth_bloc.dart';

enum AuthStatus { checking, authenticated, notAuthenticated, guest }

class AuthState extends Equatable {
  final UserEntity? user;
  final AuthStatus authStatus;

  const AuthState({this.authStatus = AuthStatus.checking, this.user});

  AuthState copyWith({UserEntity? user, AuthStatus? authStatus}) {
    return AuthState(
      user: user ?? this.user,
      authStatus: authStatus ?? this.authStatus,
    );
  }

  @override
  List<Object?> get props => [user, authStatus];
}
