
import 'package:flutter/material.dart';

class AdminAnnouncementScreen extends StatefulWidget {
  @override
  _AdminAnnouncementScreenState createState() =>
      _AdminAnnouncementScreenState();
}

class _AdminAnnouncementScreenState extends State<AdminAnnouncementScreen> {
  final List<Map<String, String>> announcements = [
    {
      'title': 'Mess Timings Update',
      'content':
      'Starting 5 Aug, mess timings will be updated for your convenience. Check the schedule for details.',
      'date': '19-07-2023 23:36:01',
    },
    {
      'title': 'Community Event',
      'content':
      'Join us for games and activities on 7 Aug to connect with your fellow residents. Let’s make it an amazing day!',
      'date': '19-07-2023 23:37:39',
    },
  ];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  void addAnnouncement(String title, String content) {
    setState(() {
      announcements.add({
        'title': title,
        'content': content,
        'date': DateTime.now().toString(),
      });
    });
    titleController.clear();
    contentController.clear();
    Navigator.pop(context);
  }

  void editAnnouncement(int index, String title, String content) {
    setState(() {
      announcements[index] = {
        'title': title,
        'content': content,
        'date': DateTime.now().toString(),
      };
    });
    titleController.clear();
    contentController.clear();
    Navigator.pop(context);
  }

  void deleteAnnouncement(int index) {
    setState(() {
      announcements.removeAt(index);
    });
  }

  void showFormDialog({int? index}) {
    if (index != null) {
      titleController.text = announcements[index]['title']!;
      contentController.text = announcements[index]['content']!;
    } else {
      titleController.clear();
      contentController.clear();
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(index == null ? 'Add Announcement' : 'Edit Announcement'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Title',
                    labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(10),
                    //borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                cursorColor: Colors.blue,
              ),
              SizedBox(height: 10),
              TextField(
                controller: contentController,
                decoration: InputDecoration(
                  labelText: 'Content',
                  labelStyle: TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                    borderRadius: BorderRadius.circular(10),
                    //borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                maxLines: 3,
                cursorColor: Colors.blue, // Set the cursor color to blue
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                foregroundColor: Colors.black, backgroundColor: Colors.blue, // Black text
              ),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Ensure that the content is not empty before submitting
                if (titleController.text.isEmpty || contentController.text.isEmpty) {
                  // Show a validation message or return
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Title and Content cannot be empty')),
                  );
                  return;
                }

                if (index == null) {
                  addAnnouncement(titleController.text, contentController.text);
                } else {
                  editAnnouncement(index, titleController.text, contentController.text);
                }
                Navigator.pop(context); // Close the dialog after submission
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.black, backgroundColor: Colors.blue, // Black text
              ),
              child: Text(index == null ? 'Add' : 'Save'),
            ),
          ],
        );

      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          'Admin Announcements',
          //style: TextStyle(fontWeight: FontWeight.bold),
        ),
        //centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: announcements.length,
          itemBuilder: (context, index) {
            final announcement = announcements[index];
            return Card(
              elevation: 5,
              margin: EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    //colors: [Colors.white, Colors.blue[50]!],
                    colors: [Colors.blue[50]!, Colors.blue[100]!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.blue,
                            child: Icon(
                              Icons.announcement,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              announcement['title']!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.grey),
                            onPressed: () => showFormDialog(index: index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteAnnouncement(index),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        announcement['content']!,
                        style: TextStyle(fontSize: 14),
                      ),
                      SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          announcement['date']!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showFormDialog(),
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}