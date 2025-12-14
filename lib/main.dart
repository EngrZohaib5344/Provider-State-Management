import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state/Provider%20State/provider.dart';
import 'package:provider_state/home.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()),
    );
  }
}
