import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HistoryPage extends StatefulWidget {
  final int userId;

  HistoryPage({required this.userId});

  @override
  _HistoryPageState createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List history = [];

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  void loadHistory() async {
    var data = await ApiService.getHistory(widget.userId);

    setState(() {
      history = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stress History")),
      body: history.isEmpty
          ? Center(child: Text("No data available"))
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      "Stress: ${history[index]['predicted_stress_level']}",
                    ),
                    subtitle: Text(
                      "Date: ${history[index]['date']}",
                    ),
                  ),
                );
              },
            ),
    );
  }
}