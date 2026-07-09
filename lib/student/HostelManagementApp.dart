import 'package:flutter/material.dart';

import 'StudentDashboard.dart';
class HostelManagementApp extends StatelessWidget {
  const HostelManagementApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const FloorSelectionScreen(),
    );
  }
}

class FloorSelectionScreen extends StatefulWidget {
  const FloorSelectionScreen({Key? key}) : super(key: key);

  @override
  State<FloorSelectionScreen> createState() => _FloorSelectionScreenState();
}

class _FloorSelectionScreenState extends State<FloorSelectionScreen> {
  final Map<int, List<Map<String, dynamic>>> floors = {
    1: List.generate(
        20, (i) => {'roomNo': i + 1, 'beds': 4, 'booked': 0, 'isBooked': false}),
    2: List.generate(
        20, (i) => {'roomNo': i + 1, 'beds': 6, 'booked': 0, 'isBooked': false}),
    3: List.generate(
        20, (i) => {'roomNo': i + 1, 'beds': 8, 'booked': 0, 'isBooked': false}),
    4: List.generate(
        20, (i) => {'roomNo': i + 1, 'beds': 10, 'booked': 0, 'isBooked': false}),
  };

  int selectedFloor = 1;

  @override
  Widget build(BuildContext context) {
    final totalBeds = floors[selectedFloor]!
        .fold<int>(0, (sum, room) => sum + (room['beds'] as int));
    final vacantBeds = floors[selectedFloor]!
        .fold<int>(0, (sum, room) => sum + ((room['beds'] as int) - (room['booked'] as int)));

    return Scaffold(
      appBar: AppBar(
        title: Text('Room Booking'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => StudentDashboard()),
            );
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Beds: $totalBeds',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Vacant Beds: $vacantBeds',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.blue, width: 1),
                    ),
                    child: DropdownButton<int>(
                      value: selectedFloor,
                      underline: Container(),
                      isExpanded: true,
                      items: floors.keys
                          .map((floor) => DropdownMenuItem<int>(
                        value: floor,
                        child: Text('Floor $floor'),
                      ))
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedFloor = value!;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RoomOverviewScreen(
              rooms: floors[selectedFloor]!,
              floorNumber: selectedFloor,
              onRoomUpdated: () {
                setState(() {}); // Trigger a rebuild to update UI.
              },
            ),
          ),
        ],
      ),
    );
  }
}

class RoomOverviewScreen extends StatefulWidget {
  final List<Map<String, dynamic>> rooms;
  final int floorNumber;
  final VoidCallback onRoomUpdated;

  const RoomOverviewScreen({
    Key? key,
    required this.rooms,
    required this.floorNumber,
    required this.onRoomUpdated,
  }) : super(key: key);

  @override
  State<RoomOverviewScreen> createState() => _RoomOverviewScreenState();
}

class _RoomOverviewScreenState extends State<RoomOverviewScreen> {
  void _bookRoom(int roomIndex) {
    final room = widget.rooms[roomIndex];
    final availableBeds = room['beds'] - room['booked'];

    if (availableBeds > 0) {
      showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            title: Text('Book Room ${room['roomNo']} on Floor ${widget.floorNumber}'),
            content: Text('Available beds: $availableBeds'),
            actions: [
              TextButton(
                onPressed: () {
                  setState(() {
                    room['booked'] += 1;
                    if (room['booked'] == room['beds']) {
                      room['isBooked'] = true;
                    }
                  });
                  widget.onRoomUpdated(); // Notify parent widget.
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                        'Room ${room['roomNo']} on Floor ${widget.floorNumber} booked successfully!'),
                  ));
                },
                child: const Text('Book'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                },
                child: const Text('Cancel'),
              ),
            ],
          );
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('No available beds in Room ${room['roomNo']}.'),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: widget.rooms.length,
      itemBuilder: (context, index) {
        final room = widget.rooms[index];
        return GestureDetector(
          onTap: room['isBooked'] ? null : () => _bookRoom(index),
          child: RoomCard(
            roomNumber: room['roomNo'] as int,
            bedsAvailable: room['beds'] - room['booked'],
            totalBeds: room['beds'] as int,
            isFullyBooked: room['isBooked'] as bool,
          ),
        );
      },
    );
  }
}

class RoomCard extends StatelessWidget {
  final int roomNumber;
  final int bedsAvailable;
  final int totalBeds;
  final bool isFullyBooked;

  const RoomCard({
    Key? key,
    required this.roomNumber,
    required this.bedsAvailable,
    required this.totalBeds,
    required this.isFullyBooked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isFullyBooked ? Colors.green : Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Room No',
              style: TextStyle(
                fontSize: 16,
                color: isFullyBooked ? Colors.white : Colors.grey[700],
              ),
            ),
            Text(
              '$roomNumber',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isFullyBooked ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            CircleAvatar(
              backgroundColor: isFullyBooked ? Colors.green : Colors.blue,
              radius: 14,
              child: Text(
                '$bedsAvailable',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            Text(
              'Total: $totalBeds',
              style: TextStyle(
                fontSize: 12,
                color: isFullyBooked ? Colors.white : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}