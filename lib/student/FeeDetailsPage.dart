import 'package:flutter/material.dart';
class FeeDetailsPage extends StatelessWidget {
  final List<Map<String, dynamic>> feeDetails = [
    {"name": "Admission Fees", "amount": 3000},
    {"name": "Caution Deposit", "amount": 7500},
    {"name": "Amenities  Charges", "amount": 20000},
    {"name": "Establishment Charges", "amount": 19500},
    {"name": "Mess Charges", "amount": 28000},
  ];

  int calculateTotalAmount() {
    return feeDetails.fold(0, (sum, fee) => sum + fee['amount'] as int);
  }

  @override
  Widget build(BuildContext context) {
    int totalAmount = calculateTotalAmount();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Hostel Fee Details', style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: feeDetails.length,
              itemBuilder: (context, index) {
                final fee = feeDetails[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      fee['name'],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      "₹ ${fee['amount']}",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Total Amount: ₹ $totalAmount",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    // Add your payment logic here
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Paying Total Amount: ₹ $totalAmount'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    backgroundColor: Colors.blue,
                  ),
                  child: Text(
                    "Pay Now",
                    style: TextStyle(fontSize: 14, color: Colors.black),
                  )
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}