import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/employee_cubit.dart';
import '../../../../core/di/service_locator.dart';
import 'add_employee_page.dart';

class EmployeeListPage extends StatefulWidget {
  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  @override
  void initState() {
    context.read<EmployeeCubit>().fetchEmployees();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Employees')),
      body: BlocBuilder<EmployeeCubit, EmployeeState>(
        builder: (context, state) {
          if (state is EmployeeLoading)
            return Center(child: CircularProgressIndicator());
          if (state is EmployeeLoaded) {
            return ListView.builder(
              itemCount: state.employees.length,
              itemBuilder: (_, index) {
                final emp = state.employees[index];
                return ListTile(
                  title: Text(emp.name),
                  subtitle: Text(emp.position),
                );
              },
            );
          }
          if (state is EmployeeError) return Center(child: Text(state.message));
          return SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEmployeePage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
