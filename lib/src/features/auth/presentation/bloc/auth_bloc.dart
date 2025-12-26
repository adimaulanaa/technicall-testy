import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technical_test/src/features/auth/domain/usecases/auth_usecase.dart';
import 'package:technical_test/src/features/auth/presentation/bloc/auth_event.dart';
import 'package:technical_test/src/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase login;

  AuthBloc({required this.login}) : super(AuthInitial()) {
    on<LoginRequested>(_onLogin);
  }

  Future<void> _onLogin(LoginRequested event, Emitter<AuthState> emit) async {
    emit(LoginLoading());

    final result = await login(event.login);

    result.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (success) => emit(LoginLoaded(data: success)),
    );
  }
}
