import 'package:equatable/equatable.dart';
import 'package:technical_test/src/features/dashboard/data/models/dashboard_model.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class GetDashLoading extends DashboardState {}
class CheckinLoading extends DashboardState {}
class CheckoutLoading extends DashboardState {}

class GetDashLoaded extends DashboardState {
  final DashboardModel data;

  const GetDashLoaded({required this.data});

  @override
  List<Object?> get props => [data];
}

class GetDashFailure extends DashboardState {
  final String message;

  const GetDashFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class CheckinLoaded extends DashboardState {
  final DashboardModel data;

  const CheckinLoaded({required this.data});

  @override
  List<Object?> get props => [data];
}

class CheckinFailure extends DashboardState {
  final String message;

  const CheckinFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class CheckoutLoaded extends DashboardState {
  final DashboardModel data;

  const CheckoutLoaded({required this.data});

  @override
  List<Object?> get props => [data];
}

class CheckoutFailure extends DashboardState {
  final String message;

  const CheckoutFailure(this.message);

  @override
  List<Object?> get props => [message];
}
