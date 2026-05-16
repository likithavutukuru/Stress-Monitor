import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'history_page.dart';

class QuestionnairePage extends StatefulWidget {
  final int userId;

  QuestionnairePage({required this.userId});

  @override
  _QuestionnairePageState createState() => _QuestionnairePageState();
}

class _QuestionnairePageState extends State<QuestionnairePage> {
  // 🔹 Controllers
  TextEditingController sleepHours = TextEditingController();
  TextEditingController sleepQuality = TextEditingController();
  TextEditingController screenTime = TextEditingController();
  TextEditingController physicalActivity = TextEditingController();
  TextEditingController workHours = TextEditingController();
  TextEditingController heartRate = TextEditingController();

  // 🔹 Result
  String result = "";
  bool isLoading = false;

  // ✅ ADD STATE VARIABLES (IMPORTANT)
  double sleepVal = 0;
  double screenVal = 0;
  int activityVal = 0;
  double workVal = 0;
  int heartVal = 0;

  void predictStress() async {
    // ✅ Validation
    if (sleepHours.text.isEmpty ||
        sleepQuality.text.isEmpty ||
        screenTime.text.isEmpty ||
        physicalActivity.text.isEmpty ||
        workHours.text.isEmpty ||
        heartRate.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill all fields")));
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // ✅ Store values (VERY IMPORTANT)
      sleepVal = double.parse(sleepHours.text);
      screenVal = double.parse(screenTime.text);
      activityVal = int.parse(physicalActivity.text);
      workVal = double.parse(workHours.text);
      heartVal = int.parse(heartRate.text);

      var response = await ApiService.predict(
        widget.userId,
        sleepVal,
        int.parse(sleepQuality.text),
        screenVal,
        activityVal,
        workVal,
        heartVal,
      );

      setState(() {
        result = response["stress_level"] ?? "Error";
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error occurred")));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Daily Questionnaire")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            buildField("Sleep Hours", sleepHours),
            buildField("Sleep Quality (1-5)", sleepQuality),
            buildField("Screen Time (hrs)", screenTime),
            buildField("Physical Activity (1-5)", physicalActivity),
            buildField("Work Hours", workHours),
            buildField("Heart Rate", heartRate),

            SizedBox(height: 20),

            isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: predictStress,
                    child: Text("Predict Stress"),
                  ),

            SizedBox(height: 20),

            // ✅ Stress Result
            Text(
              result.isEmpty ? "" : "Stress Level: $result",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            // ✅ ADVANCED RECOMMENDATION (NEW 🔥)
            Text(
              result.isEmpty
                  ? ""
                  : getAdvancedRecommendation(
                      result,
                      sleepVal,
                      screenVal,
                      activityVal,
                      workVal,
                      heartVal,
                    ),
              style: TextStyle(fontSize: 16, color: Colors.blueGrey),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            // ✅ History Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HistoryPage(userId: widget.userId),
                  ),
                );
              },
              child: Text("View History"),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Input Field Builder
  Widget buildField(String label, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}

// ✅ AI-LIKE RECOMMENDATION FUNCTION
String getAdvancedRecommendation(
  String stress,
  double sleep,
  double screen,
  int activity,
  double work,
  int heartRate,
) {
  if (stress == "Low") {
    return "✅ You're doing great! Maintain your healthy routine.";
  }

  if (stress == "Medium") {
    if (sleep < 6) {
      return "⚠️ Your sleep is low. Try to sleep at least 7–8 hours.";
    } else if (screen > 6) {
      return "⚠️ Reduce screen time to avoid mental fatigue.";
    } else if (activity < 2) {
      return "⚠️ Increase physical activity like walking or exercise.";
    } else {
      return "⚠️ Try relaxation techniques like meditation.";
    }
  }

  if (stress == "High") {
    if (sleep < 5) {
      return "🚨 Very low sleep detected! Prioritize rest immediately.";
    } else if (screen > 7) {
      return "🚨 Excessive screen time! Reduce usage and take breaks.";
    } else if (activity == 0) {
      return "🚨 No physical activity! Start light exercise daily.";
    } else if (work > 10) {
      return "🚨 Overworking detected! Maintain work-life balance.";
    } else if (heartRate > 100) {
      return "🚨 High heart rate! Practice breathing exercises.";
    } else {
      return "🚨 High stress detected. Take breaks and relax.";
    }
  }

  return "";
}
