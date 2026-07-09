import 'package:flutter/material.dart';

class PaidStudentsListPage extends StatelessWidget {
  final List<Map<String, String>> paidStudents = [
    {'name': 'Alice', 'dept': 'CSE', 'roomNo': '101'},
    {'name': 'Bob', 'dept': 'ECE', 'roomNo': '102'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paid Students'),
      ),
      body: ListView.builder(
        itemCount: paidStudents.length,
        itemBuilder: (context, index) {
          final student = paidStudents[index];
          return ListTile(
            title: Text(student['name']!),
            subtitle: Text('Dept: ${student['dept']} | Room: ${student['roomNo']}'),
          );
        },
      ),
    );
  }
}
