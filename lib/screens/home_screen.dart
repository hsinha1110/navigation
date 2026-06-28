import 'package:flutter/material.dart';
import 'package:navigation/screens/profile_screen.dart';
import 'package:navigation/screens/settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(
                      name: "Himanshu Sinha",
                      age: 35,
                      email: "himanshusinha011@gmail.com",
                    ),
                  ),
                );
              },
              child: const Text("Go to Profile Screen"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
              child: const Text("Settings Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
