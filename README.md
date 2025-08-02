# 🤖 Robot Arm Controller App

A Flutter app that communicates with a PHP backend and MySQL database to:

- Get the current robot arm position (`get_run_pose.php`)
- Update the robot arm status to 0 (`update_status.php`)

---

## Features

- Flutter app interface with two main actions:
  - 🔹 **Get Run Pose**: Fetches the latest pose from the database
  - 🔹 **Set Status to 0**: Sends a status update to the server
- PHP backend with:
  - `get_run_pose.php`: Returns the latest record from `run_pose` table
  - `update_status.php`: Updates the latest record to status = 0
- MySQL database used for storing and managing robot arm data

---

## Tech Stack

- Flutter (Frontend)
- PHP (Backend)
- MySQL (Database)
- XAMPP (Local server environment)

---

## App Preview

- Two buttons:
  - **Get Run Pose**
  - **Set Status to 0**
- Displays current pose and status on the screen
- Logs all responses in the debug console

---

## Basic Workflow

1. The app sends an HTTP `GET` request to `get_run_pose.php`
2. Response (JSON) includes:
   ```json
   {
     "id": 1,
     "pose": "Initial Pose",
     "status": 1
   }
   The app can send an HTTP POST (or GET) to update_status.php
   ```

Server updates the last status to 0

## Folder Structure

```bash
robot_arm_app/
├── lib/
│   └── main.dart
├── android/
├── pubspec.yaml
└── (PHP folder in XAMPP):
    └── htdocs/robot_arm/
        ├── get_run_pose.php
        └── update_status.php
```

### Notes

Emulator uses http://10.0.2.2 instead of localhost

Real device requires your PC's IP (e.g., http://192.168.x.x)

MySQL table: run_pose (id, pose, status, updated_at)

### Author

Fahad Ahmed Alzaylaee
Summer Training @ Smart Methods
August 2025
