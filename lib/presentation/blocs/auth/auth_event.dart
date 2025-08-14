part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class AuthCheckStatus extends AuthEvent {}

class AuthRegisterSubmitted extends AuthEvent {
  final String name;
  final String email;
  final String password;

  const AuthRegisterSubmitted({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, password];
}

class AuthLoginSubmitted extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthForgotPasswordSubmitted extends AuthEvent {
  final String emailOrPhone;
  const AuthForgotPasswordSubmitted(this.emailOrPhone);

  @override
  List<Object?> get props => [emailOrPhone];
}

class AuthVerifyCodeSubmitted extends AuthEvent {
  final String code;
  const AuthVerifyCodeSubmitted(this.code);

  @override
  List<Object?> get props => [code];
}

class AuthResetPasswordSubmitted extends AuthEvent {
  final String newPassword;
  const AuthResetPasswordSubmitted(this.newPassword);

  @override
  List<Object?> get props => [newPassword];
}

class AuthLogout extends AuthEvent {}
