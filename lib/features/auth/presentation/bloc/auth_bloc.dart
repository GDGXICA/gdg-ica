import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:gdg_ica/features/auth/data/repositories/auth_repository.dart';
import 'package:gdg_ica/features/auth/domain/entities/user_entity.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository) : super(AuthState()) {
    on<AuthSignInRequested>((event, emit) async {
      emit(state.copyWith(authStatus: AuthStatus.checking));
      try {
        final user = await _authRepository.signInWithGoogle();
        emit(state.copyWith(user: user, authStatus: AuthStatus.authenticated));
      } catch (e) {
        emit(state.copyWith(authStatus: AuthStatus.notAuthenticated));
      }
    });

    on<AuthCheckStatus>((event, emit) async {
      final checkAuth = await _authRepository.isSignedIn();
      if (checkAuth) {
        final user = await _authRepository.signInSilently();
        emit(state.copyWith(authStatus: AuthStatus.authenticated, user: user));
      } else {
        emit(state.copyWith(authStatus: AuthStatus.notAuthenticated));
      }
      FlutterNativeSplash.remove();
    });

    on<AuthGuestSignInRequested>((event, emit) async {
      emit(state.copyWith(authStatus: AuthStatus.checking));

      emit(state.copyWith(authStatus: AuthStatus.guest));
    });
  }

  void signInGoogle() {
    add(AuthSignInRequested());
  }

  void signInAsGuest() {
  add(AuthGuestSignInRequested());
}

  void checkAuthStatus() {
    add(AuthCheckStatus());
  }
}
