import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: StudentDashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class StudentDashboardPage extends StatelessWidget {
  final String profileImage = 'assets/profile.jpg'; // Add profile image path here
  final String studentName = 'John Doe';
  final String department = 'Computer Science';
  final String roomNumber = '101A';
  final int daysPresent = 18;
  final int daysAbsent = 2;

  @override
  Widget build(BuildContext context) {
    return _buildDashboard(context);
  }

  Widget _buildDashboard(BuildContext context) {
    final List<AttendanceData> attendanceData = [
      AttendanceData('Present', daysPresent, _generateRandomGradientColors()),
      AttendanceData('Absent', daysAbsent, _generateRandomGradientColors()),
    ];

    return Scaffold(

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.blue.shade50,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(profileImage),
                    ),
                    SizedBox(width: 16),
                    Expanded( // Prevents overflow
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            studentName,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black, // Change name to black
                            ),
                            overflow: TextOverflow.ellipsis, // Handle long names
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Department: $department',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue.shade700,
                            ),
                            overflow: TextOverflow.ellipsis, // Handle overflow
                          ),
                          Text(
                            'Room No: $roomNumber',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              // Attendance Pie Chart with Gradient Effect
              Text(
                'Attendance Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Change to black
                ),
              ),
              SizedBox(height: 4),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(16.0),
                height: 200,
                child: SfCircularChart(
                  legend: Legend(
                    isVisible: true,
                    overflowMode: LegendItemOverflowMode.wrap,
                  ),
                  tooltipBehavior: TooltipBehavior(enable: true),
                  series: <PieSeries<AttendanceData, String>>[
                    PieSeries<AttendanceData, String>(
                      dataSource: attendanceData,
                      xValueMapper: (AttendanceData data, _) => data.status,
                      yValueMapper: (AttendanceData data, _) => data.count,
                      pointShaderMapper: (dynamic data, int index, Color color, Rect bounds) {
                        return ui.Gradient.linear(
                          bounds.topLeft,
                          bounds.bottomRight,
                          data.gradientColors,
                        );
                      },
                      dataLabelSettings: DataLabelSettings(isVisible: true),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),

              // Emergency Alert Section
              _buildInfoSection(
                title: 'Emergency Alert',
                description: 'In case of emergency, please contact the warden immediately.',
                descriptionColor: Colors.red,
                icon: Icons.warning_amber_rounded,
                iconColor: Colors.red,
              ),
              SizedBox(height: 16),

              // Warden Contact Info
              _buildInfoSection(
                title: 'Warden Contact Info',
                description: 'Phone: +1234567890\nEmail: warden@example.com',
                icon: Icons.phone,
                iconColor: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection({
    required String title,
    required String description,
    Color descriptionColor = Colors.black,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.blue.shade50,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(16.0),
      child: Row(
        children: [
          Icon(icon, size: 40, color: iconColor),
          SizedBox(width: 16),
          Expanded( // Prevents overflow
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // Change to black
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(fontSize: 16, color: descriptionColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Generate random gradient colors for the pie chart segments
  List<Color> _generateRandomGradientColors() {
    return [
      _generateLightColor(),
      _generateLightColor(),
    ];
  }

  Color _generateLightColor() {
    final Random random = Random();
    final int red = 100 + random.nextInt(155);
    final int green = 100 + random.nextInt(155);
    final int blue = 100 + random.nextInt(155);
    return Color.fromRGBO(red, green, blue, 1.0);
  }
}

// Attendance data class
class AttendanceData {
  AttendanceData(this.status, this.count, this.gradientColors);
  final String status;
  final int count;
  final List<Color> gradientColors;
}