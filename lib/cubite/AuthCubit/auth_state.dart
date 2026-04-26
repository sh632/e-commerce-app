part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

class RegisterLoading extends AuthState{}
class RegisterSuccessful extends AuthState{}
class RegisterError extends AuthState{
  String message;
  RegisterError({required this.message});
}

class LoginLoading extends AuthState{}
class LoginSuccessful extends AuthState{}
class LoginError extends AuthState{
  String message;
  LoginError({required this.message});
}


