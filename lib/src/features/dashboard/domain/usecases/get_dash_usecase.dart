import 'package:dartz/dartz.dart';
import 'package:technical_test/src/core/hendler_failure.dart';
import 'package:technical_test/src/features/dashboard/data/models/dashboard_model.dart';
import 'package:technical_test/src/features/dashboard/domain/repositories/dashboard_repository.dart';

class GetDashUseCase {
  final DashboardRepository repository;

  GetDashUseCase(this.repository);

  /// Parameter disesuaikan (misal username, password, dsb)
  Future<Either<Failure, DashboardModel>> call() async {
    return await repository.get();
  }
}
