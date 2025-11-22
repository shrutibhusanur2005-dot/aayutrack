
      import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class HealthProgressDashboard extends StatelessWidget {
  final int steps;
  final int stepGoal;
  final int heartRate;
  final int hydrationLevel; // percentage
  final int sleepHours;

  const HealthProgressDashboard({
    super.key,
    required this.steps,
    required this.stepGoal,
    required this.heartRate,
    required this.hydrationLevel,
    required this.sleepHours,
  });

  @override
  Widget build(BuildContext context) {
    double progress = steps / stepGoal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Progress Dashboard'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Steps Circular Indicator
            SizedBox(
              width: 240,
              child: Column(
                children: [
                  SizedBox(
                    height: 240,
                    width: 240,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 120,
                          width: 120,
                          child: CircularProgressIndicator(
                            value: progress.clamp(0.0, 1.0),
                            strokeWidth: 15.0,
                            color: Colors.green,
                            backgroundColor: Colors.grey[300],
                          ),
                        ),
                        Text(
                          "${(progress * 100).toStringAsFixed(1)}%",
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 12.0),
                    child: Text(
                      "Steps: $steps / $stepGoal",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Heart Rate Card
            _buildInfoCard(
              title: "Heart Rate",
              value: "$heartRate bpm",
              icon: Icons.favorite,
              color: Colors.redAccent,
            ),

            const SizedBox(height: 20),

            // Hydration Card
            _buildInfoCard(
              title: "Hydration",
              value: "$hydrationLevel%",
              icon: Icons.water_drop,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            // Sleep Card
            _buildInfoCard(
              title: "Sleep",
              value: "$sleepHours hrs",
              icon: Icons.bedtime,
              color: Colors.indigo,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(value),
      ),
    );
  }
}