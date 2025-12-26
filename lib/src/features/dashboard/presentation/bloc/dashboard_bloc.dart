import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technical_test/src/features/dashboard/domain/usecases/checkin_usecase.dart';
import 'package:technical_test/src/features/dashboard/domain/usecases/checkout_usecase.dart';
import 'package:technical_test/src/features/dashboard/domain/usecases/get_dash_usecase.dart';
import 'package:technical_test/src/features/dashboard/presentation/bloc/dashboard_event.dart';
import 'package:technical_test/src/features/dashboard/presentation/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetDashUseCase get;
  final CheckinUseCase checkin;
  final CheckoutUseCase checkout;

  DashboardBloc({
    required this.get,
    required this.checkin,
    required this.checkout,
  }) : super(DashboardInitial()) {
    on<GetDashRequested>(_onGet);
    on<CheckinRequested>(_onCheckin);
    on<CheckoutRequested>(_onCheckout);
  }

  Future<void> _onGet(
    GetDashRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(GetDashLoading());

    final result = await get();

    result.fold(
      (failure) => emit(GetDashFailure(failure.message)),
      (success) => emit(GetDashLoaded(data: success)),
    );
  }

  Future<void> _onCheckin(
    CheckinRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(CheckinLoading());

    final result = await get();

    result.fold(
      (failure) => emit(CheckinFailure(failure.message)),
      (success) => emit(CheckinLoaded(data: success)),
    );
  }

  Future<void> _onCheckout(
    CheckoutRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(CheckoutLoading());

    final result = await get();

    result.fold(
      (failure) => emit(CheckoutFailure(failure.message)),
      (success) => emit(CheckoutLoaded(data: success)),
    );
  }
}
