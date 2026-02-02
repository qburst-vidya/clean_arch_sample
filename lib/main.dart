import 'package:clean_arch_sample/core/di/service_locator.dart';
import 'package:clean_arch_sample/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:clean_arch_sample/feature/auth/presentation/pages/login_page.dart';
import 'package:clean_arch_sample/feature/employee/presentation/cubit/employee_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator.init();
  runApp(MultiBlocProvider(
        providers: [
            BlocProvider<AuthCubit>(
            create: (context) => AuthCubit(getIt()),
          ),
          BlocProvider<EmployeeCubit>(
            create: (context) => EmployeeCubit(getIt()),
          ),
        ],
        child: MyApp(),
      ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Employee Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginPage()
    );
  }
}
