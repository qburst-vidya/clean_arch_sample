import 'package:clean_arch_sample/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:clean_arch_sample/feature/auth/domain/repositories/auth_repository.dart';
import 'package:clean_arch_sample/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:clean_arch_sample/feature/employee/data/repositories/employee_repository_impl.dart';
import 'package:clean_arch_sample/feature/employee/domain/repositories/employee_repository.dart';
import 'package:clean_arch_sample/feature/employee/presentation/cubit/employee_cubit.dart';
import 'package:get_it/get_it.dart';


final getIt = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());
    getIt.registerFactory(() => AuthCubit(getIt()));

    getIt.registerLazySingleton<EmployeeRepository>(() => EmployeeRepositoryImpl());
    getIt.registerFactory(() => EmployeeCubit(getIt()));
  }
}