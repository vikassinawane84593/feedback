import 'package:firebase_auth/firebase_auth.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final UserCredential userCredential;

  LoginSuccess(this.userCredential);
}

class LoginError extends LoginState {
  final String message;

  LoginError(this.message);
}