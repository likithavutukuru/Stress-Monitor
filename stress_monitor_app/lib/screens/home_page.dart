import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'profile_page.dart';
import 'questionnaire_page.dart';
import 'history_page.dart';
import '../main.dart';

class HomePage extends StatefulWidget {
  final int userId;

  HomePage({required this.userId});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String latestStress = "Loading...";

  @override
  void initState() {
    super.initState();
    loadLatestStress();
  }

  void loadLatestStress() async {
    var response = await ApiService.getLatestStress(widget.userId);

    setState(() {
      if (response.containsKey("predicted_stress_level")) {
        latestStress = response["predicted_stress_level"];
      } else {
        latestStress = "No data";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stress Monitor")),

      // 🔥 DRAWER MENU
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Stress Monitor",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),

            // Profile
            ListTile(
              title: Text("Profile"),
              leading: Icon(Icons.person),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(userId: widget.userId),
                  ),
                );
              },
            ),

            // Check Stress
            ListTile(
              title: Text("Check Stress"),
              leading: Icon(Icons.monitor_heart),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        QuestionnairePage(userId: widget.userId),
                  ),
                );
              },
            ),

            // History
            ListTile(
              title: Text("History"),
              leading: Icon(Icons.history),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HistoryPage(userId: widget.userId),
                  ),
                );
              },
            ),

            // Logout
            ListTile(
              title: Text("Logout"),
              leading: Icon(Icons.logout),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      // 🔥 DASHBOARD BODY
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),

            Text(
              "Welcome 👋",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 30),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text("Latest Stress Level", style: TextStyle(fontSize: 18)),

                    SizedBox(height: 10),

                    Text(
                      latestStress,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: getStressColor(latestStress),
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      getStressEmoji(latestStress),
                      style: TextStyle(fontSize: 40),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: loadLatestStress,
              icon: Icon(Icons.refresh),
              label: Text("Refresh"),
            ),
          ],
        ),
      ),
    );
  }

  // 🎨 COLOR BASED ON STRESS
  Color getStressColor(String stress) {
    if (stress == "Low") return Colors.green;
    if (stress == "Medium") return Colors.orange;
    if (stress == "High") return Colors.red;
    return Colors.black;
  }

  // 😊 EMOJI BASED ON STRESS
  String getStressEmoji(String stress) {
    if (stress == "Low") return "😊";
    if (stress == "Medium") return "😐";
    if (stress == "High") return "😟";
    return "❓";
  }
}
