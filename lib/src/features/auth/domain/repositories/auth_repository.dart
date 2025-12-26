import 'package:dartz/dartz.dart';
import 'package:technical_test/src/core/hendler_failure.dart';
import 'package:technical_test/src/features/auth/data/models/auth_model.dart';
import 'package:technical_test/src/features/auth/domain/entities/auth_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, bool>> login(AuthEntity params);
}
