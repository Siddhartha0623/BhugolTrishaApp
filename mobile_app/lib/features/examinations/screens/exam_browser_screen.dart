import 'package:flutter/material.dart';

class ExamBrowserScreen extends StatelessWidget {
  const ExamBrowserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tests'),
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.quiz, size: 64, color: Color(0xFF1E3A8A)),
            SizedBox(height: 16),
            Text(
              'Examinations',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Coming in Phase 5', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
