import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:technical_test/src/core/failure_mapper.dart';
import 'package:technical_test/src/core/hendler_failure.dart';
import 'package:technical_test/src/core/network_info.dart';
import 'package:technical_test/src/features/dashboard/data/datasources/dashboard_local_datasource.dart';
import 'package:technical_test/src/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:technical_test/src/features/dashboard/data/models/dashboard_model.dart';
import 'package:technical_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;
  final DashboardLocalDataSource localDatasource;
  final NetworkInfo networkInfo;

  DashboardRepositoryImpl(
    this.remoteDataSource,
    this.localDatasource,
    this.networkInfo,
  );

  @override
  Future<Either<Failure, DashboardModel>> get() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await localDatasource.get(); // remoteDataSource.get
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
  
  @override
  Future<Either<Failure, bool>> checkin() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await localDatasource.checkin(); // remoteDataSource.get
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
  
  @override
  Future<Either<Failure, bool>> checkout() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await localDatasource.checkout(); // remoteDataSource.get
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
