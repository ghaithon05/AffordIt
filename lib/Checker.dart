import 'package:flutter/material.dart';
import 'budget.dart';
import 'widget.dart';

class Checker extends StatefulWidget{
  final Budget budget;
  const Checker({required this.budget, super.key});

  @override
  State<Checker> createState() => _CheckerState();
  }
class _CheckerState extends State<Checker>{
  double _price = 0;
  String _result = '';

  void updatePrice(String text){
    _price = parseNumber(text);
  }
  void check(){
    setState(() {
      _result = widget.budget.getVerdict(_price);
    });
  }
  @override

  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Purchase Checker'),
      centerTitle: true,
    ),
    body: Center(
      child: Column(
        children: [
          const SizedBox(height: 20,),
          MyTextField(hint: 'Price', f: updatePrice),
          const SizedBox(height: 20,),
          ElevatedButton(onPressed: check, child: const Text('Check it', style: TextStyle(fontSize: 24),),
          ),
          const SizedBox(height: 30,),
          Text(_result, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),

        ],
      ),
    ),
  );
  }
}
