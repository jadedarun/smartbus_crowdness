import 'package:flutter/material.dart';
import '../models/bus_model.dart';
import '../services/api_service.dart';

class BusDetailScreen extends StatefulWidget {
  final Bus bus;
  BusDetailScreen({required this.bus});

  @override
  _BusDetailScreenState createState() => _BusDetailScreenState();
}

class _BusDetailScreenState extends State<BusDetailScreen> {
  final ApiService api = ApiService();
  late int _occupied;

  @override
  void initState() {
    super.initState();
    _occupied = widget.bus.occupied;
  }

  void _updateBus() async {
    try {
      await api.updateBus(widget.bus.id, _occupied);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Updated successfully!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error updating bus: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bus ${widget.bus.id} Details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Capacity: ${widget.bus.capacity}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Occupied: $_occupied", style: TextStyle(fontSize: 18)),
            Slider(
              min: 0,
              max: widget.bus.capacity.toDouble(),
              divisions: widget.bus.capacity,
              value: _occupied.toDouble(),
              label: "$_occupied",
              onChanged: (value) {
                setState(() {
                  _occupied = value.toInt();
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _updateBus,
              child: Text("Update Bus Occupancy"),
            ),
          ],
        ),
      ),
    );
  }
}
