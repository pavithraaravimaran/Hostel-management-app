import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import for date formatting

class MessMenuPage extends StatefulWidget {
  @override
  _MessMenuPageState createState() => _MessMenuPageState();
}

class _MessMenuPageState extends State<MessMenuPage> {
  List<Map<String, dynamic>> menuItems = [
    {'name': 'Breakfast: Idli & Sambhar', 'time': '7:00 AM - 9:00 AM', 'isOpen': true},
    {'name': 'Lunch: Rajma Chawal', 'time': '12:30 PM - 2:30 PM', 'isOpen': false},
    {'name': 'Dinner: Butter Chicken & Naan', 'time': '7:00 PM - 9:00 PM', 'isOpen': true},
    {'name': 'Snacks: Samosa & Tea', 'time': '4:30 PM - 5:30 PM', 'isOpen': false},
  ];

  final TextEditingController _menuNameController = TextEditingController();
  final TextEditingController _menuTimeController = TextEditingController();
  bool _isMenuOpen = false;

  // Date variable to store selected date
  DateTime selectedDate = DateTime.now();

  void _addMenuItem() {
    String menuName = _menuNameController.text.trim();
    String menuTime = _menuTimeController.text.trim();

    if (menuName.isNotEmpty && menuTime.isNotEmpty) {
      setState(() {
        menuItems.add({
          'name': menuName,
          'time': menuTime,
          'isOpen': _isMenuOpen,
        });
      });
      _menuNameController.clear();
      _menuTimeController.clear();
      _isMenuOpen = false;
    }
  }

  void _removeMenuItem(int index) {
    setState(() {
      menuItems.removeAt(index);
    });
  }

  // Function to open the date picker
  Future<void> _pickDate() async {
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

  @override
  Widget build(BuildContext context) {
    // Format the selected date
    String formattedDate = DateFormat('dd-MMM-yyyy').format(selectedDate);

    return Scaffold(
      appBar: AppBar(
        title: Text('Mess Menu'),
       // centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section: Today's Menu with Icon and Date Button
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
                    child: TextButton(
                      onPressed: _pickDate,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blue, // Text color
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.calendar_today, size: 18),
                          SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              formattedDate,
                              style: TextStyle(fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ListView.builder(
                itemCount: menuItems.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: ListTile(
                      title: Text(
                        menuItems[index]['name'],
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        overflow: TextOverflow.ellipsis, // Truncate long text
                      ),
                      subtitle: Text(
                        'Timing: ${menuItems[index]['time']}',
                        style: TextStyle(color: Colors.grey[700]),
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _removeMenuItem(index),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 16),
              // Section: Add Menu Item
              Text(
                'Add New Menu Item',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
              SizedBox(height: 5),
              TextField(
                controller: _menuNameController,
                decoration: InputDecoration(
                  hintText: 'Enter menu item...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white30,
                ),
              ),
              SizedBox(height: 5),
              TextField(
                controller: _menuTimeController,
                decoration: InputDecoration(
                  hintText: 'Enter menu timing (e.g., 7:00 AM - 9:00 AM)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white30,
                ),
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Status:',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(width: 0.2),
                  Transform.scale(
                    scale: 0.8, // Reduce the size of the switch
                    child: Switch(
                      value: _isMenuOpen,
                      onChanged: (value) {
                        setState(() {
                          _isMenuOpen = value;
                        });
                      },
                      activeColor: Colors.blue,
                    ),
                  ),
                  Text(
                    _isMenuOpen ? 'Open' : 'Closed',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: _isMenuOpen ? Colors.blue : Colors.red,
                    ),
                  ),
                ],
              ),
              Center(
                child: ElevatedButton(
                  onPressed: _addMenuItem,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    'Add Menu Item',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,  // Set the text color to black
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
