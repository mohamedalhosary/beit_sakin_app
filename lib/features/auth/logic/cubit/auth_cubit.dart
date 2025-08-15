import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> checkStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final isFirstTime = prefs.getBool('isFirstTime') ?? true;

    emit(AuthStatusChecked(isLoggedIn: isLoggedIn, isFirstTime: isFirstTime));
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1)); // simulate API call

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setBool('isFirstTime', false);

    emit(const AuthSuccess(message: 'Registration successful'));
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1)); // simulate API call

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setBool('isFirstTime', false);

    emit(const AuthSuccess(message: 'Login successful'));
  }

  Future<void> forgotPassword(String emailOrPhone) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(AuthSuccess(message: 'Reset code sent to $emailOrPhone'));
  }

  Future<void> verifyCode(String code) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(const AuthSuccess(message: 'Code verified successfully'));
  }

  Future<void> resetPassword(String newPassword) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(const AuthSuccess(message: 'Password reset successfully'));
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    emit(AuthLoggedOut());
  }
}
