import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../pages/login_page.dart';
import '../pages/home_page.dart';
import '../../domain/entities/user_entity.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _hasCheckedAuth = false;
  UserEntity? _currentUser;

  @override
  void initState() {
    super.initState();
    // Verificar el estado de autenticación al inicializar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthCubit>().checkAuthStatus();
      setState(() {
        _hasCheckedAuth = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          _currentUser = state.user;
        }
      },
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          // Debug: imprimir el estado actual
          developer.log('AuthWrapper - Current state: ${state.runtimeType}');
          
          // Si aún no hemos verificado la autenticación, mostrar loading
          if (!_hasCheckedAuth) {
            developer.log('AuthWrapper - Still checking auth status');
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          
          // Si tenemos un usuario guardado y el estado actual no es de error, usar el usuario guardado
          if (_currentUser != null && state is! AuthError) {
            developer.log('AuthWrapper - Using cached user: ${_currentUser!.email}');
            return const HomePage();
          }
          
          if (state is Authenticated) {
            developer.log('AuthWrapper - User authenticated: ${state.user.email}');
            return const HomePage();
          } else if (state is AuthError) {
            developer.log('AuthWrapper - Auth error: ${state.message}');
            _currentUser = null; // Limpiar usuario cacheado en caso de error
            return LoginPage();
          } else if (state is AuthLoading) {
            developer.log('AuthWrapper - Auth loading');
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          } else {
            developer.log('AuthWrapper - Unauthenticated or initial state');
            _currentUser = null; // Limpiar usuario cacheado
            return LoginPage();
          }
        },
      ),
    );
  }
}
