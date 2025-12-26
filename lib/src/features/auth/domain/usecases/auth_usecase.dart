import 'package:dartz/dartz.dart';
import 'package:technical_test/src/core/hendler_failure.dart';
import 'package:technical_test/src/features/auth/data/models/auth_model.dart';
import 'package:technical_test/src/features/auth/domain/entities/auth_entity.dart';
import 'package:technical_test/src/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  /// Parameter disesuaikan (misal username, password, dsb)
  Future<Either<Failure, bool>> call(AuthEntity params) async {
    return await repository.login(params);
  }
}

