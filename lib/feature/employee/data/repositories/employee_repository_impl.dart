import 'package:clean_arch_sample/core/error/exceptions.dart';
import 'package:clean_arch_sample/feature/employee/domain/entities/employee.dart';
import 'package:clean_arch_sample/feature/employee/domain/repositories/employee_repository.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final List<Employee> _mockEmployees = [
    Employee(id: 1, name: 'Alice', position: 'Developer'),
    Employee(id: 2, name: 'Bob', position: 'Manager'),
  ];

  @override
  Future<List<Employee>> getEmployees() async {
    print('Fetching employee list...');
    return List.from(_mockEmployees);
  }

  @override
  Future<void> addEmployee(Employee employee) async {
    print('Adding employee: ${employee.name}');
    _mockEmployees.add(employee);
  }

  @override
  Future<void> editEmployee(Employee employee) async {
    print('Editing employee with ID: ${employee.id}');
    final index = _mockEmployees.indexWhere((e) => e.id == employee.id);
    if (index != -1) {
      _mockEmployees[index] = employee;
      print('Employee updated: ${employee.name}');
    } else {
      print('Employee not found');
      throw AppException('Employee not found');
    }
  }
}
