import 'package:flutter/material.dart';
import 'Budget.dart';

class allowance extends StatelessWidget{
  final Budget bud;
  const allowance({required this.bud, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Allowance'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30,),
            Text(bud.getDailyAllowance().toStringAsFixed(2),
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            const Text('Safe to Spend per day',
            style: TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            Text(bud.getWeeklyAllowance().toStringAsFixed(2),
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const Text('Safe to Spend per week', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 30.0),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back', style: TextStyle(fontSize: 24.0)),
            ),
          ],
        ),
      ),
    );
  }

}