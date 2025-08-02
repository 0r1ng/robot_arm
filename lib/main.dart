import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MaterialApp(home: RobotArmController()));
}

class RobotArmController extends StatelessWidget {
  final String serverUrl = "http://10.0.2.2/robot_arm"; // Emulator IP

  Future<void> getRunPose() async {
    try {
      final res = await http.get(Uri.parse('$serverUrl/get_run_pose.php'));
      print("Run Pose Response: ${res.body}");
    } catch (e) {
      print("Error: $e");
    }
  }

  Future<void> updateStatus() async {
    try {
      final res = await http.post(
        Uri.parse('$serverUrl/update_status.php'),
        body: {"status": "0"},
      );
      print("Update Status Response: ${res.body}");
    } catch (e) {
      print("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Robot Arm Controller")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: getRunPose, child: Text("Get Run Pose")),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: updateStatus,
              child: Text("Set Status = 0"),
            ),
          ],
        ),
      ),
    );
  }
}
