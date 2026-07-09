import 'package:flutter/material.dart';
import 'package:intern/student/student_sign_in_page.dart';
import 'admin/admin_sign_in_page.dart';
//import 'admin_sign_in_page.dart';
//import 'student_sign_in_page.dart';
//import 'admin_sign_up_page.dart';
//import 'student_sign_up_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Login'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  AdminSignInPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // Reduced the border radius
                ),
              ),
              child: const Text('Admin', style: TextStyle(color: Colors.black)),
            ),

            const SizedBox(height:2),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudentSignInPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8), // Reduced the border radius
                ),
              ),
              child: const Text('Student', style: TextStyle(color: Colors.black)),
            ),

          ],
        ),
      ),
    );
  }
}
