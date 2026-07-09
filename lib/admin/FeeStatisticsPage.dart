import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'PaidStudentsListPage.dart';
import 'UnpaidStudentsListPage.dart';
class FeeStatisticsPage extends StatefulWidget {
  final String year;
  final String feeAmount;

  FeeStatisticsPage({required this.year, required this.feeAmount});

  @override
  _FeeStatisticsPageState createState() => _FeeStatisticsPageState();
}

class _FeeStatisticsPageState extends State<FeeStatisticsPage> {
  late List<FeeStatusData> feeStatusData;

  @override
  void initState() {
    super.initState();
    _generateFeeStatusData();
  }

  void _generateFeeStatusData() {
    setState(() {
      feeStatusData = [
        FeeStatusData(
          'Paid',
          70,
          _generateRandomGradientColors(),
        ),
        FeeStatusData(
          'Unpaid',
          30,
          _generateRandomGradientColors(),
        ),
      ];
    });
  }

  List<Color> _generateRandomGradientColors() {
    return [
      _generateLightColor(),
      _generateLightColor(),
    ];
  }

  Color _generateLightColor() {
    final Random random = Random();
    final int red = 200 + random.nextInt(55);
    final int green = 200 + random.nextInt(55);
    final int blue = 200 + random.nextInt(55);

    return Color.fromRGBO(red, green, blue, 1.0);
  }

  void _onChartTapped(BuildContext context, String category) {
    if (category == 'Paid') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PaidStudentsListPage(),
        ),
      );
    } else if (category == 'Unpaid') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UnpaidStudentsListPage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.year} Fee Statistics'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SfCircularChart(
          title: ChartTitle(text: 'Fee Payment Status'),
          legend: Legend(
            isVisible: true,
            overflowMode: LegendItemOverflowMode.wrap,
          ),
          tooltipBehavior: TooltipBehavior(enable: true),
          series: <PieSeries<FeeStatusData, String>>[
            PieSeries<FeeStatusData, String>(
              dataSource: feeStatusData,
              xValueMapper: (FeeStatusData data, _) => data.status,
              yValueMapper: (FeeStatusData data, _) => data.count,
              pointShaderMapper: (dynamic data, int index, Color color, Rect bounds) {
                return ui.Gradient.linear(
                  bounds.topLeft,
                  bounds.bottomRight,
                  data.gradientColors,
                );
              },
              dataLabelSettings: DataLabelSettings(isVisible: true),
              // onPointTap: (PointTapArgs args) {
              //   final category = feeStatusData[args.pointIndex!].status;
              //   _onChartTapped(context, category);
              // },
            ),
          ],
        ),
      ),
    );
  }
}

class FeeStatusData {
  FeeStatusData(this.status, this.count, this.gradientColors);

  final String status;
  final int count;
  final List<Color> gradientColors;
}
