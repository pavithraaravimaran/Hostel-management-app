import 'package:flutter/material.dart';
import 'FeeManagementYearPage.dart';
import 'admin_dashboard_page.dart';

class AdminFeeManagementPage extends StatefulWidget {
  @override
  _AdminFeeManagementPageState createState() => _AdminFeeManagementPageState();
}

class _AdminFeeManagementPageState extends State<AdminFeeManagementPage> {
  final List<String> _years = ['1st Year', '2nd Year', '3rd Year', '4th Year'];
  String? _selectedYear;

  void _navigateToYearPage(String year) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FeeManagementYearPage(year: year),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fee Dashboard'),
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
      body: SingleChildScrollView( // Added SingleChildScrollView to handle overflow
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Dropdown above Online Payment Container
              DropdownButton<String>(
                value: _selectedYear,
                hint: Text('Select Year'),
                items: _years.map((year) {
                  return DropdownMenuItem(
                    value: year,
                    child: Text(year),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedYear = value;
                  });

                  if (value != null) {
                    _navigateToYearPage(value); // Navigate to the respective year page
                  }
                },
              ),

              SizedBox(height: 20),

              // Online Payment Container
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.credit_card, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          'Online Payment',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Online Transactions', style: TextStyle(fontSize: 16)),
                        Text('522', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Students', style: TextStyle(fontSize: 16)),
                        Text('605', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Fee Collection Container
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.money, color: Colors.blue),
                        SizedBox(width: 10),
                        Text(
                          'Fee Collection',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    _feeRow('Today (12-07-2019)', 'Rs. 10,000'),
                    Divider(color: Colors.grey[300]),
                    _feeRow('This Week', 'Rs. 20,000'),
                    Divider(color: Colors.grey[300]),
                    _feeRow('This Month', 'Rs. 70,000'),
                    Divider(color: Colors.grey[300]),
                    _feeRow('This AY 19-20', 'Rs. 2,50,000'),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Recent Payments Container
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Payments',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Table(
                      border: TableBorder.symmetric(
                        inside: BorderSide(color: Colors.grey[300]!, width: 1),
                      ),
                      columnWidths: {
                        0: FixedColumnWidth(40),
                        1: FlexColumnWidth(2),
                        2: FixedColumnWidth(80),
                        3: FixedColumnWidth(80),
                        4: FlexColumnWidth(2),
                        5: FixedColumnWidth(100),
                      },
                      children: [
                        _tableRow(['ID No.', 'Name', 'Paid Amount'],
                            isHeader: true),
                        _tableRow([ '1', 'Saurabh Joshi', '200.00']),
                        _tableRow([ '1', 'Saurabh Joshi', '5000.00']),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method for Fee Collection rows
  Widget _feeRow(String label, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 16)),
        Text(amount, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // Helper method for table rows
  TableRow _tableRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      children: cells.map((cell) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            cell,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
              color: isHeader ? Colors.black : Colors.grey[700],
            ),
            textAlign: isHeader ? TextAlign.center : TextAlign.left,
          ),
        );
      }).toList(),
    );
  }
}
