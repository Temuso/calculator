import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Adder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: NumberAdderScreen(),
    );
  }
}

class NumberAdderScreen extends StatefulWidget {
  @override
  _NumberAdderScreenState createState() => _NumberAdderScreenState();
}

class _NumberAdderScreenState extends State<NumberAdderScreen> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _result = "";

  void _addNumbers() {
    final double? number1 = double.tryParse(_controller1.text);
    final double? number2 = double.tryParse(_controller2.text);

    if (number1 != null && number2 != null) {
      setState(() {
        _result = (number1 + number2).toString();
      });
    } else {
      setState(() {
        _result = "Please enter valid numbers";
      });
    }
  }

  void _clear() {
    final double? number1 = double.tryParse(_controller1.text);
    final double? number2 = double.tryParse(_controller2.text);

    if (number1 != null && number2 != null) {
      setState(() {
        _controller1.clear();
        _controller2.clear();
        _result = " ";
      });
    } else {
      setState(() {
        _result = "Please enter valid numbers";
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Number Adder'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter first number',
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _controller2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter second number',
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addNumbers,
              child: Text('Add'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _clear,
              child: Text('Clear'),
            ),
            SizedBox(height: 16),
            Text(
              'Result: $_result',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
 