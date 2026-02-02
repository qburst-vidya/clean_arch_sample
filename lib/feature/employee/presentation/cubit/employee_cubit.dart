import 'package:clean_arch_sample/feature/employee/domain/entities/employee.dart';
import 'package:clean_arch_sample/feature/employee/domain/repositories/employee_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class EmployeeState {}
class EmployeeInitial extends EmployeeState {}
class EmployeeLoading extends EmployeeState {}
class EmployeeLoaded extends EmployeeState {
  final List<Employee> employees;
  EmployeeLoaded(this.employees);
}
class EmployeeError extends EmployeeState {
  final String message;
  EmployeeError(this.message);
}

class EmployeeCubit extends Cubit<EmployeeState> {
  final EmployeeRepository repository;
  EmployeeCubit(this.repository) : super(EmployeeInitial());

Future<void> fetchEmployees() async {
  emit(EmployeeLoading());
  try {
    final list = await repository.getEmployees();
    emit(EmployeeLoaded(list));
  } catch (e) {
    emit(EmployeeError(e.toString()));
  }
}

Future<void> addEmployee(Employee employee) async {
  try {
    await repository.addEmployee(employee);
    if(state is  EmployeeLoaded) {
      final updatedList = List<Employee>.from((state as EmployeeLoaded).employees)..add(employee);
      emit(EmployeeLoaded(updatedList));
    }  
  } catch (e) {
    emit(EmployeeError(e.toString()));
  }
}

}
