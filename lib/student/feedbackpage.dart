import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;

import 'StudentDashboard.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({Key? key}) : super(key: key);

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {

  final TextEditingController _nameController =
  TextEditingController();

  final TextEditingController _regNoController =
  TextEditingController();

  final quill.QuillController _controller =
  quill.QuillController.basic();

  void _submitFeedback() {

    final name =
    _nameController.text.trim();

    final regNo =
    _regNoController.text.trim();

    final feedback =
    _controller.document.toPlainText().trim();

    if (name.isEmpty ||
        regNo.isEmpty ||
        feedback.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill out all fields!',
          ),
        ),
      );

      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Submission Successful',
        ),

        content: const Text(
          'Your feedback has been submitted successfully!',
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },

            child: const Text('OK'),
          ),

        ],
      ),
    );

    // clear fields

    _nameController.clear();

    _regNoController.clear();

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('Complaint'),

        backgroundColor: Colors.blue,

        leading: IconButton(

          icon: const Icon(Icons.arrow_back),

          onPressed: () {

            Navigator.pushReplacement(
              context,

              MaterialPageRoute(
                builder: (context) =>
                    StudentDashboard(),
              ),
            );
          },
        ),
      ),

      body: SingleChildScrollView(

        keyboardDismissBehavior:
        ScrollViewKeyboardDismissBehavior.onDrag,

        padding: const EdgeInsets.all(16.0),

        child: Column(

          children: [

            /// NAME

            TextField(

              controller: _nameController,

              decoration: InputDecoration(

                labelText: 'Your Name',

                labelStyle:
                const TextStyle(
                  color: Colors.black,
                ),

                border:
                const OutlineInputBorder(),

                focusedBorder:
                const OutlineInputBorder(

                  borderSide: BorderSide(
                    color: Colors.blue,
                  ),
                ),
              ),

              cursorColor: Colors.blue,
            ),

            const SizedBox(height: 12),

            /// ROOM NO

            TextField(

              controller: _regNoController,

              decoration: InputDecoration(

                labelText: 'Room No',

                labelStyle:
                const TextStyle(
                  color: Colors.black,
                ),

                border:
                const OutlineInputBorder(),

                focusedBorder:
                const OutlineInputBorder(

                  borderSide: BorderSide(
                    color: Colors.blue,
                  ),
                ),
              ),

              cursorColor: Colors.blue,
            ),

            const SizedBox(height: 16),

            /// QUILL TOOLBAR

            quill.QuillSimpleToolbar(

              controller: _controller,

              config:
              const quill.QuillSimpleToolbarConfig(),
            ),

            const SizedBox(height: 16),

            /// QUILL EDITOR

            Container(

              height: 250,

              decoration: BoxDecoration(

                border: Border.all(
                  color: Colors.grey,
                ),

                borderRadius:
                BorderRadius.circular(8),
              ),

              child: Padding(

                padding:
                const EdgeInsets.all(8.0),

                child: quill.QuillEditor.basic(

                  controller: _controller,

                  config:
                  const quill.QuillEditorConfig(),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// SUBMIT BUTTON

            SizedBox(

              width: double.infinity,

              height: 50,

              child: ElevatedButton(

                onPressed: _submitFeedback,

                style:
                ElevatedButton.styleFrom(

                  backgroundColor:
                  Colors.blue,
                ),

                child: const Text(

                  'Submit',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}