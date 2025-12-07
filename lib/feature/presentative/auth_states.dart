import 'package:cafe/feature/models/app_user.dart';

abstract class AuthStates {}

class SplashState extends AuthStates {}

class AuthInitial extends AuthStates{}

class AuthLoading extends AuthStates{}

class Authenticated extends AuthStates{
  final AppUser user;
  Authenticated(this.user);
}

class Unauthenticated extends AuthStates{}

class AuthError extends AuthStates{
  final String message;
  AuthError(this.message);
}

class AuthUpdateSuccess extends AuthStates {}
