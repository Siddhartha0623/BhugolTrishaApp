import 'package:flutter/material.dart';

/// Course Browser Screen - placeholder for Phase 4
class CourseBrowserScreen extends StatelessWidget {
  const CourseBrowserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.book, size: 64, color: Color(0xFF1E3A8A)),
            SizedBox(height: 16),
            Text(
              'Course Browser',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Coming in Phase 4', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
