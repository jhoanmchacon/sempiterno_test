import 'dart:async';
import 'dart:developer' as developer;
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  StreamSubscription<UserEntity?>? _authStateSubscription;

  AuthCubit({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(AuthInitial()) {
    _authStateSubscription = _authRepository.authStateChanges.listen((user) {
      developer.log('AuthCubit - authStateChanges: user = ${user?.email}');
      
      // Solo emitir estados de auth si no estamos en un estado de error
      if (state is! AuthError) {
        if (user != null) {
          // Solo emitir si el usuario es diferente o si estamos en estado inicial
          if (state is! Authenticated || (state as Authenticated).user.id != user.id) {
            developer.log('AuthCubit - Emitting Authenticated state');
            emit(Authenticated(user));
          } else {
            developer.log('AuthCubit - User already authenticated, not emitting');
          }
        } else {
          // Solo emitir si no estamos ya en UnAuthenticated
          if (state is! UnAuthenticated) {
            developer.log('AuthCubit - Emitting UnAuthenticated state');
            emit(UnAuthenticated());
          } else {
            developer.log('AuthCubit - Already unauthenticated, not emitting');
          }
        }
      } else {
        developer.log('AuthCubit - Not emitting due to AuthError state');
      }
    });
  }

  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signInWithEmailAndPassword(
        email,
        password,
      );
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthError('Sign in failed'));
      }
    } catch (e) {
      String errorMessage = 'Sign in failed';
      if (e.toString().contains('Exception: ')) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      } else {
        errorMessage = e.toString();
      }
      emit(AuthError(errorMessage));
    }
  }

  Future<void> signUp(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signUpWithEmailAndPassword(
        email,
        password,
      );
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(const AuthError('Sign up failed'));
      }
    } catch (e) {
      String errorMessage = 'Sign up failed';
      if (e.toString().contains('Exception: ')) {
        errorMessage = e.toString().replaceAll('Exception: ', '');
      } else {
        errorMessage = e.toString();
      }
      emit(AuthError(errorMessage));
    }
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    try {
      await _authRepository.signOut();
      emit(UnAuthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(UnAuthenticated());
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  void clearError() {
    emit(AuthLoading());
  }

  @override
  Future<void> close() {
    _authStateSubscription?.cancel();
    return super.close();
  }
}
