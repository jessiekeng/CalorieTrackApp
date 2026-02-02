import 'package:flutter/material.dart';

void main() => runApp(const NutriTrackApp());

class NutriTrackApp extends StatelessWidget {
  const NutriTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green, // Health-focused theme
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final int _dailyGoal = 2000;
  int _consumed = 0;

  void _addCalories(int amount) {
    setState(() {
      _consumed += amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    int remaining = _dailyGoal - _consumed;

    return Scaffold(
      appBar: AppBar(title: const Text('NutriTrack Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildProgressCard(remaining),
            const SizedBox(height: 20),
            const Text("Quick Add",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _quickAddButton("Snack", 150),
                _quickAddButton("Meal", 500),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _consumed = 0, // Reset for the day
        child: const Icon(Icons.refresh),
      ),
    );
  }

  // A custom widget for the progress display
  Widget _buildProgressCard(int remaining) {
    return Card(
      elevation: 4,
      child: Container(
        padding: const EdgeInsets.all(30),
        width: double.infinity,
        child: Column(
          children: [
            Text('$remaining',
                style:
                    const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            const Text('Calories Remaining'),
          ],
        ),
      ),
    );
  }

  Widget _quickAddButton(String label, int cals) {
    return ElevatedButton(
      onPressed: () => _addCalories(cals),
      child: Text('+ $cals ($label)'),
    );
  }
}
