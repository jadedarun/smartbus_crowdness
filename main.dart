import 'package:flutter/material.dart';
import 'screens/bus_list_screen.dart';

void main() {
  runApp(SmartBusApp());
}

class SmartBusApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SmartBus Crowdness",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BusListScreen(),
    );
  }
}
