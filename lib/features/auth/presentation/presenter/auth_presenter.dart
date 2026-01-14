import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';
import '../provider/auth_providers.dart';

/// State class for Authentication.
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated(this.user);
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

/// Manages the state of authentication (Login).
class AuthNotifier extends Notifier<AuthState> {
  late final LoginUseCase _loginUseCase;

  @override
  AuthState build() {
    _loginUseCase = ref.read(loginUseCaseProvider);
    return AuthInitial();
  }

  Future<void> login(String email, String password) async {
    state = AuthLoading();
    final result = await _loginUseCase(email, password);
    result.fold((failure) {
      String message = 'Unknown Error';
      if (failure is AuthFailure) {
        message = failure.message;
      }
      state = AuthError(message);
    }, (user) => state = AuthAuthenticated(user));
  }

  void logout() {
    state = AuthInitial();
  }
}
