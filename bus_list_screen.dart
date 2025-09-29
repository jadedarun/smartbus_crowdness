import 'package:flutter/material.dart';
import '../models/bus_model.dart';
import '../services/api_service.dart';
import 'bus_detail_screen.dart';

class BusListScreen extends StatefulWidget {
  @override
  _BusListScreenState createState() => _BusListScreenState();
}

class _BusListScreenState extends State<BusListScreen> {
  final ApiService api = ApiService();
  late Future<List<Bus>> buses;

  @override
  void initState() {
    super.initState();
    buses = api.getAllBuses();
  }

  Color _getColor(String level) {
    switch (level) {
      case "Low":
        return Colors.green;
      case "Medium":
        return Colors.orange;
      case "High":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SmartBus Crowdness")),
      body: FutureBuilder<List<Bus>>(
        future: buses,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No buses found"));
          }

          final busList = snapshot.data!;

          return ListView.builder(
            itemCount: busList.length,
            itemBuilder: (context, index) {
              final bus = busList[index];
              return Card(
                child: ListTile(
                  title: Text("Bus ${bus.id}"),
                  subtitle: Text(
                    "Crowdness: ${bus.crowdness.level} (${bus.crowdness.percentage}%)",
                  ),
                  trailing: Icon(Icons.arrow_forward, color: _getColor(bus.crowdness.level)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BusDetailScreen(bus: bus),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
