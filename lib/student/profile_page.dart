import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import 'dart:io';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  // Controllers for user details
  final TextEditingController _nameController = TextEditingController(text: 'Amsavarathan K');
  final TextEditingController _regNoController = TextEditingController(text: '16CS003');
  final TextEditingController _roomNoController = TextEditingController(text: 'S-105');
  final TextEditingController _addressController = TextEditingController(text: '123 Street, City, Country');
  final TextEditingController _pincodeController = TextEditingController(text: '600001');
  final TextEditingController _phoneController = TextEditingController(text: '96887 86827');
  final TextEditingController _degreeController = TextEditingController(text: 'B.Tech');
  final TextEditingController _branchController = TextEditingController(text: 'Computer Science');
  final TextEditingController _yearController = TextEditingController(text: '3rd Year');
  final TextEditingController _dobController = TextEditingController(text: '01/01/2000');

  Future<void> _pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  Future<void> _saveProfileToJson() async {
    try {
      // Create a map of profile data
      final profileData = {
        "name": _nameController.text,
        "regNo": _regNoController.text,
        "roomNo": _roomNoController.text,
        "address": _addressController.text,
        "pincode": _pincodeController.text,
        "phone": _phoneController.text,
        "degree": _degreeController.text,
        "branch": _branchController.text,
        "year": _yearController.text,
        "dob": _dobController.text,
        "imagePath": _image?.path ?? "No image selected",
      };

      // Convert to JSON
      final jsonString = jsonEncode(profileData);

      // Get the directory to save the file
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/profile.json';

      // Write the JSON string to the file
      final file = File(filePath);
      await file.writeAsString(jsonString);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile saved to $filePath')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save profile: $e')),
      );
    }
  }

  void _editProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _roomNoController,
                decoration: InputDecoration(labelText: 'Room No'),
              ),
              TextField(
                controller: _degreeController,
                decoration: InputDecoration(labelText: 'Degree'),
              ),
              TextField(
                controller: _branchController,
                decoration: InputDecoration(labelText: 'Branch'),
              ),
              TextField(
                controller: _yearController,
                decoration: InputDecoration(labelText: 'Year of Study'),
              ),
              TextField(
                controller: _dobController,
                decoration: InputDecoration(labelText: 'Date of Birth'),
              ),
              TextField(
                controller: _addressController,
                decoration: InputDecoration(labelText: 'Address'),
              ),
              TextField(
                controller: _pincodeController,
                decoration: InputDecoration(labelText: 'Pincode'),
              ),
              TextField(
                controller: _phoneController,
                decoration: InputDecoration(labelText: 'Phone Number'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {});
              _saveProfileToJson();
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: _editProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: _image != null
                    ? FileImage(_image!) as ImageProvider
                    : AssetImage('assets/default_avatar.png'),
              ),
            ),
            SizedBox(height: 16),
            Text(
              _nameController.text,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              _regNoController.text,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 20),
            // Additional profile details container
          ],
        ),
      ),
    );
  }
}
