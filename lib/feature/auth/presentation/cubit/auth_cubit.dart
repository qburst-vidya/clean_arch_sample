import 'package:clean_arch_sample/feature/auth/domain/entities/user.dart';
import 'package:clean_arch_sample/feature/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AuthState {}
class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {
  final User user;
  AuthSuccess(this.user);
}
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;
  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
try {
    final user = await repository.login(email, password);
    emit(AuthSuccess(user));
  } catch (e) {
    emit(AuthError(e.toString()));
  }
  }

    Future<void> signup(String name,String email, String password) async {
    emit(AuthLoading());
try {
    final user = await repository.signup(name, email, password);
    emit(AuthSuccess(user));
  } catch (e) {
    emit(AuthError(e.toString()));
  }
  }
}