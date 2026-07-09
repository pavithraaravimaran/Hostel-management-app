import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'StudentDashboard.dart';


class AttendanceChart extends StatelessWidget {
  // Sample data for student attendance
  final List<AttendanceData> attendanceData = [
    AttendanceData('Jan', 20),
    AttendanceData('Feb', 18),
    AttendanceData('Mar', 22),
    AttendanceData('Apr', 25),
    AttendanceData('May', 19),
    AttendanceData('Jun', 23),
    AttendanceData('Jul', 20),
    AttendanceData('Aug', 21),
    AttendanceData('Sep', 24),
    AttendanceData('Oct', 20),
    AttendanceData('Nov', 22),
    AttendanceData('Dec', 23),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Attendance'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => StudentDashboard()),
            );
          },
        ),
      ),
      body: Center(
        child: SfCartesianChart(
          title: ChartTitle(text: 'Attendance Overview'),
          legend: Legend(isVisible: false),
          tooltipBehavior: TooltipBehavior(enable: true),
          primaryXAxis: CategoryAxis(
            title: AxisTitle(text: 'Months'),
          ),
          primaryYAxis: NumericAxis(
            title: AxisTitle(text: 'Days Attended'),
            interval: 5,
            minimum: 0,
            maximum: 30, // Assuming a max of 30 days per month
          ),
          series: <CartesianSeries>[
            BarSeries<AttendanceData, String>(
              dataSource: attendanceData,
              xValueMapper: (AttendanceData data, _) => data.month,
              yValueMapper: (AttendanceData data, _) => data.attendedDays,
              name: 'Attendance',
              color: Colors.blue,
              dataLabelSettings: DataLabelSettings(isVisible: true),
            ),
          ],
        ),
      ),
    );
  }
}

class AttendanceData {
  AttendanceData(this.month, this.attendedDays);
  final String month;
  final int attendedDays;
}