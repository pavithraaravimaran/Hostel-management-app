import 'package:flutter/material.dart';

class UnpaidStudentsListPage extends StatelessWidget {
  final List<Map<String, String>> unpaidStudents = [
    {'name': 'Charlie', 'dept': 'MECH', 'roomNo': '201'},
    {'name': 'David', 'dept': 'CIVIL', 'roomNo': '202'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Unpaid Students'),
      ),
      body: ListView.builder(
        itemCount: unpaidStudents.length,
        itemBuilder: (context, index) {
          final student = unpaidStudents[index];
          return ListTile(
            title: Text(student['name']!),
            subtitle: Text('Dept: ${student['dept']} | Room: ${student['roomNo']}'),
          );
        },
      ),
    );
  }
}
