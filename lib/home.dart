
import 'package:affordit/allowance.dart';
import 'package:flutter/material.dart';
import 'budget.dart';
import 'widget.dart';
import 'Checker.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Budget bud = Budget();
  double _income = 0, _bills = 0, _savings = 0;

  void updateIncome(String text) {
    _income = parseNumber(text);
  }

  void updateBills(String text) {
    _bills = parseNumber(text);
  }

  void updateSavings(String text) {
    _savings = parseNumber(text);
  }

  void calculate() {
    setState(() {
      bud.income = _income;
      bud.bills = _bills;
      bud.monthlySavings = _savings;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AffordIt'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20.0),
            MyTextField(f: updateIncome, hint: 'Monthly income'),
            const SizedBox(height: 20.0),
            MyTextField(f: updateBills, hint: 'Rent and bills'),
            const SizedBox(height: 20.0),
            MyTextField(f: updateSavings, hint: 'Savings per month'),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                calculate();
              },
              child: const Text('Calculate', style: TextStyle(fontSize: 24.0)),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(onPressed:() {
              calculate();
              Navigator.push(context, MaterialPageRoute(builder: (context) => allowance(bud: bud)),);
            },
                child: const Text('Daily allowance', style: TextStyle(fontSize: 24),)),
            const SizedBox(height: 20,),
            ElevatedButton(
                onPressed:() {
                  calculate;
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context) => Checker(budget: bud)),
                  );
                },
             child: const Text('Purchase Check', style: TextStyle(fontSize: 24),),
            ),
            Text('$bud'),
          ],
        ),
      ),
    );
  }
}