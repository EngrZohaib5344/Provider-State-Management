import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state/Provider%20State/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final CounterProvider cProvider = Provider.of<CounterProvider>(
      context,
      listen: false,
    );
    print('Za kna Peera..');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provide-State'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (context, value, child) => Text(
            '${value.countValue}',
            style: TextStyle(fontSize: 30.5, color: Colors.deepPurple),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          cProvider.incrementCounterValue();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
