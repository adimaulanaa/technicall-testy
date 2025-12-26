import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:technical_test/src/core/failure_mapper.dart';
import 'package:technical_test/src/core/hendler_failure.dart';
import 'package:technical_test/src/core/network_info.dart';
import 'package:technical_test/src/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:technical_test/src/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:technical_test/src/features/auth/data/models/auth_model.dart';
import 'package:technical_test/src/features/auth/domain/entities/auth_entity.dart';
import 'package:technical_test/src/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDatasource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl(
    this.remoteDataSource,
    this.localDatasource,
    this.networkInfo,
  );

  @override
  Future<Either<Failure, bool>> login(AuthEntity params) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await localDatasource.login(params); // remoteDataSource.get
        // final result = await localDatasource.get();
        return Right(result);
      } on Exception catch (e) {
        if (kDebugMode) {
          print('Error: ${mapExceptionToFailure(e)}');
        }
        return Left(mapExceptionToFailure(e));
      }
    } else {
      return const Left(NetworkFailure(message: "Error Jaringan "));
    }
  }
}
