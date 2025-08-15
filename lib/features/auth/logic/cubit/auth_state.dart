part of 'auth_cubit.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String message;
  const AuthSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class AuthFailure extends AuthState {
  final String error;
  const AuthFailure({required this.error});

  @override
  List<Object?> get props => [error];
}

class AuthStatusChecked extends AuthState {
  final bool isLoggedIn;
  final bool isFirstTime;
  const AuthStatusChecked({
    required this.isLoggedIn,
    required this.isFirstTime,
  });

  @override
  List<Object?> get props => [isLoggedIn, isFirstTime];
}

class AuthLoggedOut extends AuthState {}
