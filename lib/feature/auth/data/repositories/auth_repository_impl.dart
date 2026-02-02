import 'package:clean_arch_sample/core/error/exceptions.dart';
import 'package:clean_arch_sample/feature/auth/domain/entities/user.dart';
import 'package:clean_arch_sample/feature/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final List<User> _mockUsers = [
    User(id: "1", name: "Nimmy", email: "nimmy@gmail.com"),
    User(id: "2", name: "Nimmy", email: "n"),
  ];

  @override
  Future<User> login(String email, String password) async {
    print('Attempting login for: $email');
    final user = _mockUsers.firstWhere(
      (u) => u.email == email,
      orElse: () => throw AppException('User not found'),
    );
    print('Login successful for: $email');
    return user;
  }

  @override
  Future<User> signup(String name, String email, String password) async {
    print('Attempting signup for: $email');
    final newUser = User(
      id: DateTime.now().toString(),
      name: name,
      email: email,
    );
    _mockUsers.add(newUser);
    print('Signup successful for: $email');
    return newUser;
  }
}
