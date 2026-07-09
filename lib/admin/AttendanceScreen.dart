import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'admin_dashboard_page.dart';

void main() => runApp(MaterialApp(
  home: AttendanceScreen(),
  debugShowCheckedModeBanner: false, // Disable debug banner
));

class AttendanceScreen extends StatefulWidget {
  @override
  _AttendanceScreenState createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  // Sample data with room numbers and profile pictures
  List<Student> students = [
    Student(name: 'Andy Raj Kapoor', roomNo: '101', status: 'P', profilePicture: 'assets/andy.jpg'),
    Student(name: 'Alex Martin', roomNo: '102', status: 'P', profilePicture: 'assets/alex.jpg'),
    Student(name: 'Andria Martin', roomNo: '103', status: 'P', profilePicture: 'assets/andria.jpg'),
    Student(name: 'Bruna Sinsin', roomNo: '104', status: 'A', profilePicture: 'assets/bruna.jpg'),
    Student(name: 'Bhaskar Mishra', roomNo: '105', status: 'P', profilePicture: 'assets/bhaskar.jpg'),
    Student(name: 'Chris Martin', roomNo: '106', status: 'A', profilePicture: 'assets/chris.jpg'),
    Student(name: 'Carmen Martin', roomNo: '107', status: 'P', profilePicture: 'assets/carmen.jpg'),
  ];

  String selectedClass = '1st Floor';
  DateTime selectedDate = DateTime.now();

  // Format the selected date
  String getFormattedDate() {
    return DateFormat('dd-MMM-yyyy').format(selectedDate);
  }

  // Date picker
  void _pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null && pickedDate != selectedDate) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  // Submit Attendance
  void _submitAttendance() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Attendance Submitted Successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Attendance'),
        backgroundColor: Colors.blue, // AppBar color set to blue
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // Back arrow icon
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => AdminDashboardPage()), // Navigate to AdminDashboardPage
            );
          },
        ),
      ),
      body: Column(
        children: [
          // Header: Date and Class Selection
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => _pickDate(context),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, color: Colors.blue),
                      const SizedBox(width: 5),
                      Text(
                        getFormattedDate(),
                        style: const TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ],
                  ),
                ),
                DropdownButton<String>(
                  value: selectedClass,
                  items: const [
                    DropdownMenuItem(child: Text('1st Floor'), value: '1st Floor'),
                    DropdownMenuItem(child: Text('2nd Floor'), value: '2nd Floor'),
                    DropdownMenuItem(child: Text('3rd Floor'), value: '3rd Floor'),
                    DropdownMenuItem(child: Text('4th Floor'), value: '4th Floor'),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedClass = value!;
                    });
                  },
                ),
              ],
            ),
          ),
          // List of Students in Separate Cards
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                  color: Colors.lightBlue[50], // Light blue card background color
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 30, // Round shape
                          backgroundImage: AssetImage(student.profilePicture),
                          onBackgroundImageError: (exception, stackTrace) {
                            print('Error loading image: $exception');
                          },
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                student.name,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Room No: ${student.roomNo}',
                                style: const TextStyle(fontSize: 13, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            // Present Button
                            IconButton(
                              icon: Icon(
                                Icons.check,
                                color: student.status == 'P' ? Colors.green : Colors.grey,
                                size: 24, // Minimized size
                              ),
                              onPressed: () {
                                setState(() {
                                  student.status = 'P';
                                });
                              },
                            ),
                            const SizedBox(width: 5),
                            // Absent Button
                            IconButton(
                              icon: Icon(
                                Icons.close,
                                color: student.status == 'A' ? Colors.red : Colors.grey,
                                size: 24, // Minimized size
                              ),
                              onPressed: () {
                                setState(() {
                                  student.status = 'A';
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Submit Button
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: ElevatedButton(
              onPressed: _submitAttendance,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              ),
              child: const Text(
                'Submit Attendance',
                style: TextStyle(fontSize: 14, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Student {
  String name;
  String roomNo;
  String status;
  String profilePicture;

  Student({
    required this.name,
    required this.roomNo,
    required this.status,
    required this.profilePicture,
  });
}