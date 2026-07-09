import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intern/auth.dart';
//import 'package:offerzone/authentication/LoginPage.dart';
//import 'package:offerzone/authentication/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'StudentDashboard.dart';


class StudentSignUpPage extends StatefulWidget {
  const StudentSignUpPage({super.key});

  @override
  _StudentSignUpState createState() => _StudentSignUpState();
}

class _StudentSignUpState extends State<StudentSignUpPage> {
  final FirebaseAuthService _auth = FirebaseAuthService();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _conpasswordController = TextEditingController();

  bool isSigningUp = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _conpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Sign-Up'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Form(
  key: _formKey,
  child: Center(
    child: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20.0),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              cursorColor: Colors.blue, // Set the cursor color to blue
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Email',
                labelStyle: TextStyle(color: Colors.black),
                //hintText: 'Enter your email',
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue), // Set focused border color to blue
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty || !value.contains("@")) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              cursorColor: Colors.blue, // Set the cursor color to blue
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Password',
                labelStyle: TextStyle(color: Colors.black),
                //hintText: 'Enter a secure password',
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue), // Set focused border color to blue
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty || value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _conpasswordController,
              obscureText: true,
              cursorColor: Colors.blue, // Set the cursor color to blue
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Confirm Password',
                labelStyle: TextStyle(color: Colors.black),
                //hintText: 'Re-enter your password',
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue), // Set focused border color to blue
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please confirm your password';
                } else if (value != _passwordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
                  onPressed: 
                  (){

                          CollectionReference collref = FirebaseFirestore.instance.collection('users');
                        collref.add(
                          {
                            
                            'email': _emailController.text,

                          }
                        );
                        _signUp();
                  },
                  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue, // Button background color
    foregroundColor: Colors.black, // Text color
  ),
                  // isSigningUp ? null : _signUp,
                  child: isSigningUp
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    "Sign Up",
                    //style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
           
            const SizedBox(height: 20.0),
          ],
        ),
      ),
    ),
  ),
),


    );
  }

  void _signUp() async {

    setState(() {
      isSigningUp = true;
    });

    String email = _emailController.text;
    String password = _passwordController.text;

    User? user = await _auth.signUpWithEmailAndPassword( email, password);


    setState(() {
      isSigningUp = false;
    });

    if (user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User successfully created!")),
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => StudentDashboard()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error occurred during sign up.")),
      );
    }
  }
}
