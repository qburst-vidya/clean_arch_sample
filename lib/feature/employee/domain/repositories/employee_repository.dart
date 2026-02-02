import '../entities/employee.dart';
abstract class EmployeeRepository {
  Future<List<Employee>> getEmployees();
  Future<void> addEmployee(Employee employee);
  Future<void> editEmployee(Employee employee);
}
