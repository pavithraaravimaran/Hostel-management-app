import 'package:flutter/material.dart';
// import '../firebase_auth.dart';
// import 'StudentDashboard.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intern/auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intern/student/StudentDashboard.dart';

import 'student_sign_up_page.dart'; // Import for PlatformException

class StudentSignInPage extends StatefulWidget {
  @override
  _StudentSignInPageState createState() => _StudentSignInPageState();
}

class _StudentSignInPageState extends State<StudentSignInPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;
    final FirebaseAuthService _auth = FirebaseAuthService();
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isSigning = false;
  // Simulated user database
  final Map<String, String> _userDatabase = {
    'test@student.com': 'password123',
    'john.doe@example.com': 'securepassword',
  };

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Sign-In'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Form(
        key:_formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Email TextField
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                cursorColor: Colors.blue,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
        
              // Password TextField
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  ),
                ),
                cursorColor: Colors.blue,
                obscureText: _obscureText,
              ),
              SizedBox(height: 16),
        
              // Sign-In Button
              ElevatedButton(
                onPressed: _signIn,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: Text('Sign In', style: TextStyle(color: Colors.black)),
              ),
        
              // Sign-Up Navigation Button
              TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => StudentSignUpPage()),
    );
  },
  style: TextButton.styleFrom(
    backgroundColor: Colors.transparent, // Explicitly ensure the background is transparent
  ),
  child: const Text(
    "Don't have an account? Sign up",
    style: TextStyle(color: Colors.black), // Text color set to black
  ),
),

            ],
          ),
        ),
      ),
    );
  }
  void _signIn() async {

    setState(() {
      _isSigning = true;
    });


    String email = _emailController.text;
    String password = _passwordController.text;

    User? user = await _auth.signInWithEmailAndPassword(email, password);

    setState(() {
      _isSigning = false;
    });

    if (user != null) {
      showToast(message: "Login successfully..!");
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>    StudentDashboard ()
        ),
      );
    } else {
      showToast(message: "some error occured");
    }
  }
  void showToast({required String message}){
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.blue,
      textColor: Colors.white,
      fontSize: 16.0
  );
}
}
