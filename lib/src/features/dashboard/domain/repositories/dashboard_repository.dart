import 'package:dartz/dartz.dart';
import 'package:technical_test/src/core/hendler_failure.dart';
import 'package:technical_test/src/features/dashboard/data/models/dashboard_model.dart';

abstract class DashboardRepository {
  Future<Either<Failure, DashboardModel>> get();
  Future<Either<Failure, bool>> checkin();
  Future<Either<Failure, bool>> checkout();
}
