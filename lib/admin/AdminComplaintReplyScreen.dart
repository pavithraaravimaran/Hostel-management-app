import 'package:flutter/material.dart';

class AdminComplaintReplyScreen extends StatefulWidget {
  @override
  _AdminComplaintReplyScreenState createState() =>
      _AdminComplaintReplyScreenState();
}

class _AdminComplaintReplyScreenState
    extends State<AdminComplaintReplyScreen> {
  final List<Map<String, dynamic>> complaints = [
    {
      'user': 'John Doe',
      'room': 'Room 101',
      'complaint':
      'Water leakage in the kitchen needs immediate attention. The water has been leaking for over a week, and it is causing inconvenience to everyone in the house.',
      'reply': '',
      'accepted': false,
      'rejected': false,
      'reason': '',
      'date': '19-07-2023 10:30:00',
    },
    {
      'user': 'Jane Smith',
      'room': 'Room 202',
      'complaint':
      'The Wi-Fi connection is unstable in the common area, making it hard for students to complete their assignments.',
      'reply': '',
      'accepted': false,
      'rejected': false,
      'reason': '',
      'date': '19-07-2023 12:45:00',
    },
  ];

  void navigateToComplaintDetails(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ComplaintDetailsScreen(
          complaint: complaints[index],
          onAccept: () {
            setState(() {
              complaints[index]['accepted'] = true;
              complaints[index]['rejected'] = false;
            });
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Complaint from ${complaints[index]['user']} has been accepted!',
                ),
                backgroundColor: Colors.blue,
                duration: Duration(seconds: 3),
              ),
            );
          },
          onReject: (String reason) {
            setState(() {
              complaints[index]['rejected'] = true;
              complaints[index]['accepted'] = false;
              complaints[index]['reason'] = reason;
            });
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Complaint from ${complaints[index]['user']} has been rejected: $reason',
                ),
                backgroundColor: Colors.blueAccent,
                duration: Duration(seconds: 3),
              ),
            );
          },
        ),
      ),
    );
  }

  String truncateMessage(String message, int length) {
    if (message.length > length) {
      return '${message.substring(0, length)}...';
    }
    return message;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
          'Complaint Desk',
          style: TextStyle(color: Colors.black),
        ),
        //centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0), // Reduced padding
        child: ListView.builder(
          itemCount: complaints.length,
          itemBuilder: (context, index) {
            final complaint = complaints[index];
            return GestureDetector(
              onTap: () => navigateToComplaintDetails(index),
              child: Card(
                elevation: 5,
                margin: EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue[50]!, Colors.blue[100]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0), // Reduced padding
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blueAccent,
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '${complaint['user']} - ${complaint['room']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          truncateMessage(complaint['complaint'], 50),
                          style: TextStyle(fontSize: 14),
                        ),
                        SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            complaint['date']!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                        if (complaint['accepted'])
                          Text(
                            'Status: Accepted',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        if (complaint['rejected'])
                          Text(
                            'Status: Rejected',
                            style: TextStyle(
                              color: Colors.blue[800]!,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ComplaintDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> complaint;
  final VoidCallback onAccept;
  final Function(String reason) onReject;

  ComplaintDetailsScreen({
    required this.complaint,
    required this.onAccept,
    required this.onReject,
  });

  @override
  _ComplaintDetailsScreenState createState() =>
      _ComplaintDetailsScreenState();
}

class _ComplaintDetailsScreenState extends State<ComplaintDetailsScreen> {
  final TextEditingController rejectReasonController = TextEditingController();

  void showRejectReasonDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Reason for Rejection'),
          content: TextField(
            controller: rejectReasonController,
            decoration: InputDecoration(
              labelText: 'Enter reason',
              labelStyle: TextStyle(color: Colors.black),

              //border: OutlineInputBorder(),
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
            maxLines: 3,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.black)),
            ),
            ElevatedButton(
              onPressed: () {
                widget.onReject(rejectReasonController.text);
                Navigator.pop(context);
              },
              child: Text('Submit', style: TextStyle(color: Colors.black)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
          'Complaint Reply Portal',
          style: TextStyle(color: Colors.black),
        ),
        //centerTitle: true,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'From: ${widget.complaint['user']} - ${widget.complaint['room']}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              widget.complaint['complaint'],
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 24),
            if (!widget.complaint['accepted'] && !widget.complaint['rejected'])
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      widget.onAccept();
                    },
                    child: Text('Accept', style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                  ),
                  SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: showRejectReasonDialog,
                    child: Text('Reject', style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                  ),
                ],
              )
            else
              Center(
                child: Text(
                  widget.complaint['accepted']
                      ? 'Status: Accepted'
                      : 'Status: Rejected\nReason: ${widget.complaint['reason']}',
                  style: TextStyle(
                    color: widget.complaint['accepted']
                        ? Colors.blue
                        : Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
