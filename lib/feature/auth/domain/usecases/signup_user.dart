import '../repositories/auth_repository.dart';
import '../entities/user.dart';

class SignupUser {
  final AuthRepository repository;

  SignupUser(this.repository);

  Future<User> call(String name, String email, String password) {
    return repository.signup(name, email, password);
  }
}
