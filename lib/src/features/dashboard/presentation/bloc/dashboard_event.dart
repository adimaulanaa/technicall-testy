import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class GetDashRequested extends DashboardEvent {
  @override
  List<Object?> get props => [];
}

class CheckinRequested extends DashboardEvent {
  @override
  List<Object?> get props => [];
}

class CheckoutRequested extends DashboardEvent {
  @override
  List<Object?> get props => [];
}


