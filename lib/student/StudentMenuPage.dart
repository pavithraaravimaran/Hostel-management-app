import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StudentMenuPage extends StatefulWidget {
  @override
  _StudentMenuPageState createState() => _StudentMenuPageState();
}

class _StudentMenuPageState extends State<StudentMenuPage> {
  List<Map<String, dynamic>> menuItems = [
    {'name': 'Breakfast: Idli & Sambhar', 'time': '7:00 AM - 9:00 AM', 'isOpen': true},
    {'name': 'Lunch: Rajma Chawal', 'time': '12:30 PM - 2:30 PM', 'isOpen': false},
    {'name': 'Dinner: Butter Chicken & Naan', 'time': '7:00 PM - 9:00 PM', 'isOpen': true},
    {'name': 'Snacks: Samosa & Tea', 'time': '4:30 PM - 5:30 PM', 'isOpen': false},
  ];

  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    // Format the selected date
    String formattedDate = DateFormat('dd-MMM-yyyy').format(selectedDate);

    return Scaffold(
      appBar: AppBar(
        title: Text('Mess Menu'),
        //centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Today's Menu with Icon and Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.restaurant_menu, color: Colors.blue, size: 20),
                    SizedBox(width: 10),
                    Text(
                      'Today\'s Menu',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
                    ),
                  ],
                ),
                Expanded(
                  child: Text(
                    formattedDate,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
                    overflow: TextOverflow.ellipsis, // Prevent overflow
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView( // Enable scrolling for content if it's too long
                child: Column(
                  children: List.generate(menuItems.length, (index) {
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: Icon(
                          menuItems[index]['isOpen']
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: menuItems[index]['isOpen'] ? Colors.blue : Colors.red,
                          size: 28,
                        ),
                        title: Text(
                          menuItems[index]['name'],
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          overflow: TextOverflow.ellipsis, // Prevent overflow
                        ),
                        subtitle: Text(
                          'Timing: ${menuItems[index]['time']}',
                          style: TextStyle(color: Colors.grey[700]),
                          overflow: TextOverflow.ellipsis, // Prevent overflow
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
