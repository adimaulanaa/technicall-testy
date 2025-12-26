import 'package:equatable/equatable.dart';
import 'package:technical_test/src/features/auth/domain/entities/auth_entity.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final AuthEntity login;

  const LoginRequested(this.login);

  @override
  List<Object?> get props => [login];
}
