import 'package:flutter/material.dart';

class StepsTrackerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Activity Tracker"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10),

            // Circular Ring Representation (Placeholder)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    'assets/images/ring.png', // Use an actual image for the ring
                    height: 150,
                    width: 150,
                  ),
                  Icon(Icons.directions_walk, size: 40, color: Colors.black),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Steps, Calories, Distance Info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatColumn("1841", "Steps"),
                _buildStatColumn("0.13", "Calories"),
                _buildStatColumn("0.02", "KM"),
              ],
            ),

            SizedBox(height: 20),

            // Action Buttons (Connect, Blink, Sync Data, Battery)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIconButton(Icons.bluetooth, "Connect"),
                _buildIconButton(Icons.lightbulb_outline, "Blink"),
                _buildIconButton(Icons.sync, "Sync Data"),
                _buildIconButton(Icons.battery_charging_full, "Battery"),
              ],
            ),

            SizedBox(height: 20),

            // List Options (Sleep, Step, History, BMI)
            _buildListItem(context, "Sleep"),
            _buildListItem(context, "Step"),
            _buildListItem(context, "Synchronized History Data"),
            _buildListItem(context, "AIlo BMI"),
          ],
        ),
      ),
    );
  }

  // Widget for Steps, Calories, KM
  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey)),
      ],
    );
  }

  // Widget for Action Buttons
  Widget _buildIconButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 28, color: Colors.black),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }

  // Widget for List Items
  Widget _buildListItem(BuildContext context, String title) {
    return ListTile(
      title: Text(title, style: TextStyle(fontSize: 16)),
      trailing: Icon(Icons.chevron_right),
      onTap: () {
        // Navigate or perform an action
      },
    );
  }
}
