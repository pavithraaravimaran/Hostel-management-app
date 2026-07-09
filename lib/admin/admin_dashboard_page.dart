import 'package:flutter/material.dart';
import 'package:intern/admin/AdminComplaintReplyScreen.dart';
import 'package:intern/admin/AttendanceScreen.dart';
import 'package:intern/admin/HostelManagementApp.dart';
import 'package:intern/login_page.dart';
// import '../index_page.dart';
// import '../login_page.dart';
import '../student/feedbackpage.dart';
import 'AdminAnnouncementScreen.dart';
import 'AdminFeeManagementPage.dart';
import 'MessMenuPage.dart';
//import 'fee_management_year_page.dart';

class AdminDashboardPage extends StatefulWidget {
  @override
  _AdminDashboardPageState createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0; // To keep track of selected tab

  // List of pages corresponding to bottom navigation tabs
  final List<Widget> _pages = [
    AdminDashboardPageContent(), // Dashboard content page
    AttendanceScreen(),    // Attendance control page
    AdminFeeManagementPage(), // Fee tracker page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
        title: Text('Admin Dashboard'),
        backgroundColor: Colors.blue, // AppBar color changed to blue
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Navigate to Notices & Alerts page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminAnnouncementScreen()),
              );
            },
          ),
        ],
      )
          : null, // No AppBar for other pages (Attendance and Fee Tracker)
      drawer: AdminDrawer(),
      body: _pages[_selectedIndex], // Display the selected page from the bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.blue, // Set selected item color to blue
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_alarm),
            label: 'Attendance Control',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Fee Tracker',
          ),
        ],
      ),
    );
  }
}

class AdminDashboardPageContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _greetingSection(),
          SizedBox(height: 20),

          // Example dashboard cards
          _dashboardCard(
            title: 'Hostel Occupancy',
            icon: Icons.home,
            content: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('98 Filled', style: TextStyle(fontSize: 16)),
                    Text('135 Capacity', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                CircularProgressIndicator(
                  value: 0.73,
                  backgroundColor: Colors.grey[200],
                  color: Colors.green,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          _dashboardCard(
            title: 'Payment Status',
            icon: Icons.payment,
            actionText: 'View Details',
            onActionTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminFeeManagementPage()),
              );
            },
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('₹ 7,00,000 Paid', style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text(
                  '₹ 2,00,000 Due',
                  style: TextStyle(fontSize: 16, color: Colors.red),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          _dashboardCard(
            title: 'Resident Details',
            icon: Icons.people,
            content: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _infoTile(label: 'Total', value: '98'),
                _infoTile(label: 'Present', value: '90'),
                _infoTile(label: 'On Leave', value: '8'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Greeting Section
  Widget _greetingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning,',
          style: TextStyle(fontSize: 20, color: Colors.grey),
        ),
        Text(
          'Shubham Joshi',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // Dashboard Card Widget
  Widget _dashboardCard({
    required String title,
    IconData? icon,
    Widget? content,
    String? actionText,
    VoidCallback? onActionTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (icon != null) Icon(icon, color: Colors.blue, size: 30),
                SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                if (actionText != null)
                  GestureDetector(
                    onTap: onActionTap,
                    child: Text(
                      actionText,
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 10),
            if (content != null) content,
          ],
        ),
      ),
    );
  }

  // Info Tile for Statistics
  Widget _infoTile({required String label, required String value}) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

class AdminDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text('Admin Name'),
            accountEmail: Text('admin@example.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.blue),
            ),
            decoration: BoxDecoration(
              color: Colors.blue,  // Set the background color to blue
            ),
          ),
          ListTile(
            leading: Icon(Icons.bed),
            title: Text('Room Details'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HostelManagementApp()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.feedback),
            title: Text('Complaint Desk'),
            onTap: () {
              // Navigate to Complaint Desk Page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdminComplaintReplyScreen()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text('Mess Planner'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MessMenuPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              _showLogoutDialog(context);
            },
          ),
        ],
      ),
    );
  }
}
void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Logout'),
        content: Text('Do you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
            child: Text('Logout', style: TextStyle(color: Colors.black)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
            ),
          ),

        ],
      );
    },
  );
}